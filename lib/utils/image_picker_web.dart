import 'dart:async';
import 'dart:html' as html;

Future<String?> pickImageFromDevice() async {
  final completer = Completer<String?>();
  final uploadInput = html.FileUploadInputElement()..accept = 'image/*';

  StreamSubscription? focusSub;

  void cleanup() {
    focusSub?.cancel();
  }

  uploadInput.onChange.listen((e) {
    cleanup();
    final files = uploadInput.files;
    if (files != null && files.isNotEmpty) {
      final file = files[0];
      final reader = html.FileReader();
      reader.readAsDataUrl(file);
      reader.onLoadEnd.listen((e) {
        if (!completer.isCompleted) {
          completer.complete(reader.result as String?);
        }
      });
      reader.onError.listen((e) {
        if (!completer.isCompleted) {
          completer.complete(null);
        }
      });
    } else {
      if (!completer.isCompleted) {
        completer.complete(null);
      }
    }
  });

  // Handle user cancelling file dialog (window gains focus with no files selected)
  focusSub = html.window.onFocus.listen((_) {
    Future.delayed(const Duration(milliseconds: 500), () {
      cleanup();
      if (!completer.isCompleted) {
        if (uploadInput.files == null || uploadInput.files!.isEmpty) {
          completer.complete(null);
        }
      }
    });
  });

  uploadInput.click();
  return completer.future;
}

