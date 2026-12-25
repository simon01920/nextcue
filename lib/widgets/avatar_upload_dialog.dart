import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../services/image_drop.dart';
import '../services/profile_api.dart';
import '../theme/tokens.dart';

/// The notice shown with a refused picture.
const avatarRefusedNotice =
    'The automatic check isn’t perfect: it would rather refuse a fine '
    'picture than let an inappropriate one through. If you think it got this '
    'wrong, a person can take a look.';

/// Web: choosing a profile picture. One place to drop, paste (Ctrl+V) or
/// choose a file, which then shows the picture, that it's being checked,
/// and why it was refused, with the option to ask for a manual review.
/// [upload] compresses and uploads; it throws [ProfileException] with a
/// message to show. Returns true once uploaded.
Future<bool> showAvatarUploadDialog(BuildContext context,
        {required Future<void> Function(Uint8List bytes) upload,
        required Future<void> Function(String token) appeal}) async =>
    await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _AvatarUploadDialog(upload: upload, appeal: appeal),
    ) ??
    false;

class _AvatarUploadDialog extends StatefulWidget {
  const _AvatarUploadDialog({required this.upload, required this.appeal});
  final Future<void> Function(Uint8List bytes) upload;
  final Future<void> Function(String token) appeal;
  @override
  State<_AvatarUploadDialog> createState() => _AvatarUploadDialogState();
}

class _AvatarUploadDialogState extends State<_AvatarUploadDialog> {
  late final void Function() _stop;
  Uint8List? _picture; // shown while it's checked, and next to an error
  bool _working = false;
  String? _error;
  String? _appealToken; // the refused picture can be sent for review
  bool _appealed = false;

  @override
  void initState() {
    super.initState();
    _stop = listenForImages(_take);
  }

  @override
  void dispose() {
    _stop();
    super.dispose();
  }

  Future<void> _take(Uint8List bytes) async {
    if (_working || !mounted) return;
    setState(() {
      _picture = bytes;
      _working = true;
      _error = null;
      _appealToken = null;
      _appealed = false;
    });
    try {
      await widget.upload(bytes);
      if (mounted) Navigator.pop(context, true);
    } on ProfileException catch (e) {
      if (mounted) {
        setState(() {
          _error = e.message;
          _appealToken = e.appealToken;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _error = 'Something went wrong. Try again.');
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  Future<void> _askForReview() async {
    final token = _appealToken;
    if (token == null) return;
    setState(() => _working = true);
    try {
      await widget.appeal(token);
      if (mounted) setState(() => _appealed = true);
    } on ProfileException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  Future<void> _choose() async {
    try {
      final f = await ImagePicker()
          .pickImage(source: ImageSource.gallery, requestFullMetadata: false);
      if (f != null) await _take(await f.readAsBytes());
    } catch (_) {
      setState(() => _error = 'This browser can’t open a file picker. '
          'Drag a picture here or paste one with Ctrl+V.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final picture = _picture;
    return AlertDialog(
      title: const Text('Profile photo'),
      content: SizedBox(
        width: 360,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(
                  color: _error != null ? AppColors.error : AppColors.borderSubtle,
                  width: 2),
            ),
            child: picture == null
                ? Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(Icons.add_photo_alternate_outlined,
                        size: 40, color: AppColors.textMuted),
                    const SizedBox(height: AppSpacing.sm),
                    Text('Drop a picture here\nor paste it with Ctrl+V',
                        textAlign: TextAlign.center, style: AppTextStyles.subtitle),
                  ])
                : Stack(alignment: Alignment.center, children: [
                    ClipOval(
                      child: Image.memory(picture,
                          width: 150, height: 150, fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Icon(Icons.broken_image,
                              size: 48, color: AppColors.textMuted)),
                    ),
                    if (_working)
                      const SizedBox(
                          width: 166,
                          height: 166,
                          child: CircularProgressIndicator(strokeWidth: 4)),
                  ]),
          ),
          const SizedBox(height: AppSpacing.md),
          Semantics(
            liveRegion: true,
            child: Text(
              _working
                  ? 'Uploading and checking your picture… (the first one can take a few seconds)'
                  : _appealed
                      ? 'Sent for review. If it’s approved, it becomes your '
                          'profile picture; you’ll see the outcome under Profile photo.'
                      : _error ??
                          'Pictures are checked automatically. Nudity, gore '
                              'and extremist symbols aren’t allowed.',
              textAlign: TextAlign.center,
              style: AppTextStyles.subtitle.copyWith(
                  color: _error != null && !_appealed && !_working
                      ? AppColors.error
                      : null),
            ),
          ),
          if (_appealToken != null && !_appealed && !_working) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(avatarRefusedNotice,
                textAlign: TextAlign.center,
                style: AppTextStyles.subtitle.copyWith(fontSize: 12)),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton.icon(
              onPressed: _askForReview,
              icon: const Icon(Icons.how_to_reg_outlined, size: 18),
              label: const Text('ASK FOR A MANUAL REVIEW'),
            ),
          ],
        ]),
      ),
      actions: [
        TextButton(
            onPressed: _working ? null : () => Navigator.pop(context, false),
            child: Text(_appealed ? 'CLOSE' : 'CANCEL')),
        TextButton(
            onPressed: _working ? null : _choose,
            child: Text(_error != null ? 'CHOOSE ANOTHER' : 'CHOOSE A FILE')),
      ],
    );
  }
}
