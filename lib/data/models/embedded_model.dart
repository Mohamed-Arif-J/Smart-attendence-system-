// embedded_model.dart
import 'dart:typed_data';

/// Dummy placeholder for mobile_face_net.tflite bytes
/// Replace with real model bytes later if needed
const List<int> embeddedMobileFaceNet = [
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
  // ...you can add more bytes if you have them
];

Uint8List getEmbeddedModel() => Uint8List.fromList(embeddedMobileFaceNet);
