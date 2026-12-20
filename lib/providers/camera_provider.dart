import 'package:camera/camera.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'camera_provider.g.dart';

/// Initialized rear camera, released when the screen closes.
@riverpod
Future<CameraController> camera(Ref ref) async {
  final cameras = await availableCameras();
  if (cameras.isEmpty) throw StateError('El dispositivo no tiene cámara.');
  final controller = CameraController(
    cameras.first,
    ResolutionPreset.low,
    enableAudio: false,
  );
  ref.onDispose(controller.dispose);
  await controller.initialize();
  return controller;
}
