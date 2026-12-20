import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vehicles_app/components/common.dart';
import 'package:vehicles_app/providers/camera_provider.dart';
import 'package:vehicles_app/screens/display_picture_screen.dart';

/// Pops the accepted picture as an XFile.
class TakePictureScreen extends ConsumerWidget {
  const TakePictureScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final camera = ref.watch(cameraProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Tomar Foto')),
      body: AsyncView<CameraController>(
        value: camera,
        onRetry: () => ref.invalidate(cameraProvider),
        builder: CameraPreview.new,
      ),
      floatingActionButton: camera.value == null
          ? null
          : FloatingActionButton(
              onPressed: () => _shoot(context, camera.value!),
              child: const Icon(Icons.camera_alt),
            ),
    );
  }

  Future<void> _shoot(BuildContext context, CameraController camera) async {
    try {
      // Ignore taps while the previous shot is still being written.
      if (camera.value.isTakingPicture) return;
      final image = await camera.takePicture();
      if (!context.mounted) return;
      final accepted = await Navigator.push<bool>(
        context,
        MaterialPageRoute(builder: (_) => DisplayPictureScreen(image: image)),
      );
      if (accepted == true && context.mounted) Navigator.pop(context, image);
    } on CameraException catch (e) {
      if (context.mounted) await showError(context, e.description ?? e.code);
    }
  }
}
