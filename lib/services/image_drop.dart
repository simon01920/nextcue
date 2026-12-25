import 'dart:typed_data';

import 'image_drop_stub.dart' if (dart.library.js_interop) 'image_drop_web.dart'
    as impl;

/// In the browser, calls [onImage] with the bytes of a picture the user drops
/// on the page or pastes (Ctrl+V). Some browsers (embedded ones especially)
/// can't open a file picker, so this is the way in there. Returns a function
/// that stops listening. Does nothing on phones.
void Function() listenForImages(void Function(Uint8List bytes) onImage) =>
    impl.listenForImages(onImage);
