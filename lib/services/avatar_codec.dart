import 'dart:typed_data';

import 'avatar_codec_io.dart' if (dart.library.js_interop) 'avatar_codec_web.dart'
    as impl;

/// A profile picture ready to upload: small, square-ish and compressed.
class EncodedAvatar {
  const EncodedAvatar(this.bytes, this.contentType);
  final Uint8List bytes;
  final String contentType;
}

/// Side of the uploaded picture. The avatar shows at most ~64 pt (192 px on
/// a 3x screen) and can't be zoomed; the server keeps a 256 px copy.
const int avatarUploadPx = 384;

/// Center-crops [original] to a square, scales it to [avatarUploadPx] and
/// encodes it as WebP (quality ~0.75: sharp at avatar size, ~20-40 KB).
/// Browsers that can't encode WebP (older Safari) get JPEG; the server
/// re-encodes to WebP either way.
Future<EncodedAvatar> encodeAvatar(Uint8List original) =>
    impl.encodeAvatar(original);
