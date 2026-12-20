// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Current session; null when nobody is logged in.

@ProviderFor(Auth)
final authProvider = AuthProvider._();

/// Current session; null when nobody is logged in.
final class AuthProvider extends $AsyncNotifierProvider<Auth, Token?> {
  /// Current session; null when nobody is logged in.
  AuthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authHash();

  @$internal
  @override
  Auth create() => Auth();
}

String _$authHash() => r'4db1c39db3a8d35f989088084e98d2b4db17b6b8';

/// Current session; null when nobody is logged in.

abstract class _$Auth extends $AsyncNotifier<Token?> {
  FutureOr<Token?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Token?>, Token?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Token?>, Token?>,
              AsyncValue<Token?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(sessionToken)
final sessionTokenProvider = SessionTokenProvider._();

final class SessionTokenProvider
    extends $FunctionalProvider<Token, Token, Token>
    with $Provider<Token> {
  SessionTokenProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionTokenProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionTokenHash();

  @$internal
  @override
  $ProviderElement<Token> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Token create(Ref ref) {
    return sessionToken(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Token value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Token>(value),
    );
  }
}

String _$sessionTokenHash() => r'26e0e624f626f435fc0de08dc88098a971ff147a';

/// Mechanics (userType 0) manage the workshop; customers only their vehicles.

@ProviderFor(isMechanic)
final isMechanicProvider = IsMechanicProvider._();

/// Mechanics (userType 0) manage the workshop; customers only their vehicles.

final class IsMechanicProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Mechanics (userType 0) manage the workshop; customers only their vehicles.
  IsMechanicProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isMechanicProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isMechanicHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isMechanic(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isMechanicHash() => r'ef463548897a3d06937d279ce13e381f39c4e7c5';
