import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

void Function() listenForImages(void Function(Uint8List bytes) onImage) {
  Future<void> take(web.DataTransfer? data) async {
    final files = data?.files;
    if (files == null) return;
    for (var i = 0; i < files.length; i++) {
      final f = files.item(i);
      if (f != null && f.type.startsWith('image/')) {
        onImage((await f.arrayBuffer().toDart).toDart.asUint8List());
        return;
      }
    }
  }

  // dragover must be cancelled or the browser opens the dropped file itself.
  final over = ((web.DragEvent e) => e.preventDefault()).toJS;
  final drop = ((web.DragEvent e) {
    e.preventDefault();
    take(e.dataTransfer);
  }).toJS;
  final paste = ((web.ClipboardEvent e) {
    take(e.clipboardData);
  }).toJS;
  web.window
    ..addEventListener('dragover', over)
    ..addEventListener('drop', drop)
    ..addEventListener('paste', paste);
  return () => web.window
    ..removeEventListener('dragover', over)
    ..removeEventListener('drop', drop)
    ..removeEventListener('paste', paste);
}
