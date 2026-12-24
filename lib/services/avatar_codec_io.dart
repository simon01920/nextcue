import 'dart:typed_data';

import 'package:flutter_image_compress/flutter_image_compress.dart';

import 'avatar_codec.dart';

Future<EncodedAvatar> encodeAvatar(Uint8List original) async {
  // The native codec scales so the short side is >= min; the server crops
  // to a square.
  final out = await FlutterImageCompress.compressWithList(
    original,
    minWidth: avatarUploadPx,
    minHeight: avatarUploadPx,
    quality: 75,
    format: CompressFormat.webp,
  );
  return EncodedAvatar(out, 'image/webp');
}
