// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'form_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FormController)
final formControllerProvider = FormControllerFamily._();

final class FormControllerProvider
    extends $NotifierProvider<FormController, FormData> {
  FormControllerProvider._({
    required FormControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'formControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$formControllerHash();

  @override
  String toString() {
    return r'formControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  FormController create() => FormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FormData value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FormData>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is FormControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$formControllerHash() => r'3950018911f06a27143ebce39b61d11c16ccca75';

final class FormControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          FormController,
          FormData,
          FormData,
          FormData,
          String
        > {
  FormControllerFamily._()
    : super(
        retry: null,
        name: r'formControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FormControllerProvider call(String formId) =>
      FormControllerProvider._(argument: formId, from: this);

  @override
  String toString() => r'formControllerProvider';
}

abstract class _$FormController extends $Notifier<FormData> {
  late final _$args = ref.$arg as String;
  String get formId => _$args;

  FormData build(String formId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<FormData, FormData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FormData, FormData>,
              FormData,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
