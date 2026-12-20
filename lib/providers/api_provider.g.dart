// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(apiHelper)
final apiHelperProvider = ApiHelperProvider._();

final class ApiHelperProvider
    extends $FunctionalProvider<ApiHelper, ApiHelper, ApiHelper>
    with $Provider<ApiHelper> {
  ApiHelperProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'apiHelperProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$apiHelperHash();

  @$internal
  @override
  $ProviderElement<ApiHelper> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ApiHelper create(Ref ref) {
    return apiHelper(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ApiHelper value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ApiHelper>(value),
    );
  }
}

String _$apiHelperHash() => r'1b46347d664196bd3f3593ac6531eb9e15c2872b';
