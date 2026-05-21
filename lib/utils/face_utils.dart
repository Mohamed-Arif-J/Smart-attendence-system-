import 'dart:io';
import 'dart:typed_data';
import 'package:image/image.dart' as img;

class FaceUtils {
  // Generate hash from file
  static String imageHash(File file) {
    final bytes = file.readAsBytesSync();
    return hashFromBytes(bytes);
  }

  // Generate hash from raw bytes
  static String hashFromBytes(Uint8List bytes) {
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return "";

    final resized = img.copyResize(decoded, width: 8, height: 8);
    final gray = img.grayscale(resized);

    int sum = 0;
    for (int y = 0; y < gray.height; y++) {
      for (int x = 0; x < gray.width; x++) {
        final pixel = gray.getPixel(x, y); // pixel is int
        final lum = img.getLuminance(pixel); // returns int
        sum += lum.toInt();
      }
    }

    int avg = sum ~/ (gray.width * gray.height);

    StringBuffer hash = StringBuffer();
    for (int y = 0; y < gray.height; y++) {
      for (int x = 0; x < gray.width; x++) {
        final pixel = gray.getPixel(x, y);
        final lum = img.getLuminance(pixel);
        hash.write(lum >= avg ? '1' : '0');
      }
    }

    return hash.toString();
  }

  // Compare two hashes
  static double compareHash(String a, String b) {
    if (a.isEmpty || b.isEmpty || a.length != b.length) return 0.0;

    int matches = 0;
    for (int i = 0; i < a.length; i++) {
      if (a[i] == b[i]) matches++;
    }

    return matches / a.length;
  }
}

