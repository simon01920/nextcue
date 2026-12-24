import 'dart:async';
import 'dart:js_interop';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:web/web.dart' as web;

import 'avatar_codec.dart';

Future<EncodedAvatar> encodeAvatar(Uint8List original) async {
  final blob = web.Blob([original.toJS].toJS);
  final bitmap = await web.window.createImageBitmap(blob).toDart;
  final side = math.min(bitmap.width, bitmap.height);
  final size = math.min(side, avatarUploadPx);
  final canvas = web.OffscreenCanvas(size, size);
  final ctx = canvas.getContext('2d') as web.OffscreenCanvasRenderingContext2D;
  ctx.imageSmoothingQuality = 'high';
  // Center square, scaled down.
  ctx.drawImage(bitmap, (bitmap.width - side) / 2, (bitmap.height - side) / 2,
      side, side, 0, 0, size, size);
  bitmap.close();
  Future<web.Blob> encode(String type, double q) => canvas
      .convertToBlob(web.ImageEncodeOptions(type: type, quality: q))
      .toDart;
  var out = await encode('image/webp', 0.75);
  if (out.type != 'image/webp') out = await encode('image/jpeg', 0.8);
  final bytes = (await out.arrayBuffer().toDart).toDart.asUint8List();
  return EncodedAvatar(bytes, out.type);
}
