// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'camera_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Initialized rear camera, released when the screen closes.

@ProviderFor(camera)
final cameraProvider = CameraProvider._();

/// Initialized rear camera, released when the screen closes.

final class CameraProvider
    extends
        $FunctionalProvider<
          AsyncValue<CameraController>,
          CameraController,
          FutureOr<CameraController>
        >
    with $FutureModifier<CameraController>, $FutureProvider<CameraController> {
  /// Initialized rear camera, released when the screen closes.
  CameraProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cameraProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cameraHash();

  @$internal
  @override
  $FutureProviderElement<CameraController> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CameraController> create(Ref ref) {
    return camera(ref);
  }
}

String _$cameraHash() => r'578d1c24bf6133fada69ee2b60a6f7a06834b34f';
