// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(brands)
final brandsProvider = BrandsProvider._();

final class BrandsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Brand>>,
          List<Brand>,
          FutureOr<List<Brand>>
        >
    with $FutureModifier<List<Brand>>, $FutureProvider<List<Brand>> {
  BrandsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'brandsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$brandsHash();

  @$internal
  @override
  $FutureProviderElement<List<Brand>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Brand>> create(Ref ref) {
    return brands(ref);
  }
}

String _$brandsHash() => r'a2b43dff1e1162fb583aef8219d411b7c2ccccda';

@ProviderFor(procedures)
final proceduresProvider = ProceduresProvider._();

final class ProceduresProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Procedure>>,
          List<Procedure>,
          FutureOr<List<Procedure>>
        >
    with $FutureModifier<List<Procedure>>, $FutureProvider<List<Procedure>> {
  ProceduresProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'proceduresProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$proceduresHash();

  @$internal
  @override
  $FutureProviderElement<List<Procedure>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Procedure>> create(Ref ref) {
    return procedures(ref);
  }
}

String _$proceduresHash() => r'32030171b375ede6fffc000a43b56fa1e4eb9c05';

@ProviderFor(documentTypes)
final documentTypesProvider = DocumentTypesProvider._();

final class DocumentTypesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DocumentType>>,
          List<DocumentType>,
          FutureOr<List<DocumentType>>
        >
    with
        $FutureModifier<List<DocumentType>>,
        $FutureProvider<List<DocumentType>> {
  DocumentTypesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'documentTypesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$documentTypesHash();

  @$internal
  @override
  $FutureProviderElement<List<DocumentType>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<DocumentType>> create(Ref ref) {
    return documentTypes(ref);
  }
}

String _$documentTypesHash() => r'19b8b349e96454dc349abbd729c1f7531913ca33';

@ProviderFor(vehicleTypes)
final vehicleTypesProvider = VehicleTypesProvider._();

final class VehicleTypesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<VehicleType>>,
          List<VehicleType>,
          FutureOr<List<VehicleType>>
        >
    with
        $FutureModifier<List<VehicleType>>,
        $FutureProvider<List<VehicleType>> {
  VehicleTypesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'vehicleTypesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$vehicleTypesHash();

  @$internal
  @override
  $FutureProviderElement<List<VehicleType>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<VehicleType>> create(Ref ref) {
    return vehicleTypes(ref);
  }
}

String _$vehicleTypesHash() => r'80f0f02fec9c5866e2953b6070492c1bd6925ef2';

@ProviderFor(users)
final usersProvider = UsersProvider._();

final class UsersProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<User>>,
          List<User>,
          FutureOr<List<User>>
        >
    with $FutureModifier<List<User>>, $FutureProvider<List<User>> {
  UsersProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'usersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$usersHash();

  @$internal
  @override
  $FutureProviderElement<List<User>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<User>> create(Ref ref) {
    return users(ref);
  }
}

String _$usersHash() => r'b839a3ca53b548bd21086f4114a2875ba2c8824f';

@ProviderFor(user)
final userProvider = UserFamily._();

final class UserProvider
    extends $FunctionalProvider<AsyncValue<User>, User, FutureOr<User>>
    with $FutureModifier<User>, $FutureProvider<User> {
  UserProvider._({
    required UserFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'userProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$userHash();

  @override
  String toString() {
    return r'userProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<User> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<User> create(Ref ref) {
    final argument = this.argument as String;
    return user(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is UserProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userHash() => r'0ad66ba0afdebc52f3d6936b138b65ccc357d803';

final class UserFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<User>, String> {
  UserFamily._()
    : super(
        retry: null,
        name: r'userProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  UserProvider call(String id) => UserProvider._(argument: id, from: this);

  @override
  String toString() => r'userProvider';
}

@ProviderFor(vehicle)
final vehicleProvider = VehicleFamily._();

final class VehicleProvider
    extends $FunctionalProvider<AsyncValue<Vehicle>, Vehicle, FutureOr<Vehicle>>
    with $FutureModifier<Vehicle>, $FutureProvider<Vehicle> {
  VehicleProvider._({
    required VehicleFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'vehicleProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$vehicleHash();

  @override
  String toString() {
    return r'vehicleProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Vehicle> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Vehicle> create(Ref ref) {
    final argument = this.argument as int;
    return vehicle(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is VehicleProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$vehicleHash() => r'a5488504e75d05272bcb1729702dc50af8268f9b';

final class VehicleFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Vehicle>, int> {
  VehicleFamily._()
    : super(
        retry: null,
        name: r'vehicleProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  VehicleProvider call(int id) => VehicleProvider._(argument: id, from: this);

  @override
  String toString() => r'vehicleProvider';
}

@ProviderFor(history)
final historyProvider = HistoryFamily._();

final class HistoryProvider
    extends $FunctionalProvider<AsyncValue<History>, History, FutureOr<History>>
    with $FutureModifier<History>, $FutureProvider<History> {
  HistoryProvider._({
    required HistoryFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'historyProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$historyHash();

  @override
  String toString() {
    return r'historyProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<History> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<History> create(Ref ref) {
    final argument = this.argument as int;
    return history(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is HistoryProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$historyHash() => r'27975ea4039ab39b036c82afb4bd37f0b39b8af6';

final class HistoryFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<History>, int> {
  HistoryFamily._()
    : super(
        retry: null,
        name: r'historyProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  HistoryProvider call(int id) => HistoryProvider._(argument: id, from: this);

  @override
  String toString() => r'historyProvider';
}

/// Filter text of a list screen.

@ProviderFor(Search)
final searchProvider = SearchFamily._();

/// Filter text of a list screen.
final class SearchProvider extends $NotifierProvider<Search, String> {
  /// Filter text of a list screen.
  SearchProvider._({
    required SearchFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'searchProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$searchHash();

  @override
  String toString() {
    return r'searchProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  Search create() => Search();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is SearchProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$searchHash() => r'c34af4fff3d0ed86a23359e3a6a2e4f8a876478b';

/// Filter text of a list screen.

final class SearchFamily extends $Family
    with $ClassFamilyOverride<Search, String, String, String, String> {
  SearchFamily._()
    : super(
        retry: null,
        name: r'searchProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Filter text of a list screen.

  SearchProvider call(String scope) =>
      SearchProvider._(argument: scope, from: this);

  @override
  String toString() => r'searchProvider';
}

/// Filter text of a list screen.

abstract class _$Search extends $Notifier<String> {
  late final _$args = ref.$arg as String;
  String get scope => _$args;

  String build(String scope);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
