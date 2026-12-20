// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'carousel_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(carouselController)
final carouselControllerProvider = CarouselControllerFamily._();

final class CarouselControllerProvider
    extends
        $FunctionalProvider<
          CarouselSliderController,
          CarouselSliderController,
          CarouselSliderController
        >
    with $Provider<CarouselSliderController> {
  CarouselControllerProvider._({
    required CarouselControllerFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'carouselControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$carouselControllerHash();

  @override
  String toString() {
    return r'carouselControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<CarouselSliderController> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CarouselSliderController create(Ref ref) {
    final argument = this.argument as int;
    return carouselController(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CarouselSliderController value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CarouselSliderController>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CarouselControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$carouselControllerHash() =>
    r'279af5b75ee3e6e395b323ebe4e627b411a34927';

final class CarouselControllerFamily extends $Family
    with $FunctionalFamilyOverride<CarouselSliderController, int> {
  CarouselControllerFamily._()
    : super(
        retry: null,
        name: r'carouselControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CarouselControllerProvider call(int vehicleId) =>
      CarouselControllerProvider._(argument: vehicleId, from: this);

  @override
  String toString() => r'carouselControllerProvider';
}

@ProviderFor(CarouselIndex)
final carouselIndexProvider = CarouselIndexFamily._();

final class CarouselIndexProvider
    extends $NotifierProvider<CarouselIndex, int> {
  CarouselIndexProvider._({
    required CarouselIndexFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'carouselIndexProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$carouselIndexHash();

  @override
  String toString() {
    return r'carouselIndexProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CarouselIndex create() => CarouselIndex();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CarouselIndexProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$carouselIndexHash() => r'c8e831a9e4eecbf127094748cb6b8afb4b7f1ed1';

final class CarouselIndexFamily extends $Family
    with $ClassFamilyOverride<CarouselIndex, int, int, int, int> {
  CarouselIndexFamily._()
    : super(
        retry: null,
        name: r'carouselIndexProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CarouselIndexProvider call(int vehicleId) =>
      CarouselIndexProvider._(argument: vehicleId, from: this);

  @override
  String toString() => r'carouselIndexProvider';
}

abstract class _$CarouselIndex extends $Notifier<int> {
  late final _$args = ref.$arg as int;
  int get vehicleId => _$args;

  int build(int vehicleId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
