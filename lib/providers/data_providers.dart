import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vehicles_app/models/brand.dart';
import 'package:vehicles_app/models/document_type.dart';
import 'package:vehicles_app/models/history.dart';
import 'package:vehicles_app/models/procedure.dart';
import 'package:vehicles_app/models/user.dart';
import 'package:vehicles_app/models/vehicle.dart';
import 'package:vehicles_app/models/vehicle_type.dart';
import 'package:vehicles_app/providers/api_provider.dart';
import 'package:vehicles_app/providers/auth_provider.dart';

part 'data_providers.g.dart';

@riverpod
Future<List<Brand>> brands(Ref ref) => ref
    .watch(apiHelperProvider)
    .getList('/api/Brands', Brand.fromJson, ref.watch(sessionTokenProvider));

@riverpod
Future<List<Procedure>> procedures(Ref ref) => ref
    .watch(apiHelperProvider)
    .getList(
      '/api/Procedures',
      Procedure.fromJson,
      ref.watch(sessionTokenProvider),
    );

@riverpod
Future<List<DocumentType>> documentTypes(Ref ref) => ref
    .watch(apiHelperProvider)
    .getList(
      '/api/DocumentTypes',
      DocumentType.fromJson,
      ref.watch(sessionTokenProvider),
    );

@riverpod
Future<List<VehicleType>> vehicleTypes(Ref ref) => ref
    .watch(apiHelperProvider)
    .getList(
      '/api/VehicleTypes',
      VehicleType.fromJson,
      ref.watch(sessionTokenProvider),
    );

@riverpod
Future<List<User>> users(Ref ref) => ref
    .watch(apiHelperProvider)
    .getList('/api/Users', User.fromJson, ref.watch(sessionTokenProvider));

@riverpod
Future<User> user(Ref ref, String id) => ref
    .watch(apiHelperProvider)
    .getOne('/api/Users/$id', User.fromJson, ref.watch(sessionTokenProvider));

@riverpod
Future<Vehicle> vehicle(Ref ref, int id) => ref
    .watch(apiHelperProvider)
    .getOne(
      '/api/Vehicles/$id',
      Vehicle.fromJson,
      ref.watch(sessionTokenProvider),
    );

@riverpod
Future<History> history(Ref ref, int id) => ref
    .watch(apiHelperProvider)
    .getOne(
      '/api/Histories/$id',
      History.fromJson,
      ref.watch(sessionTokenProvider),
    );

/// Filter text of a list screen.
@riverpod
class Search extends _$Search {
  @override
  String build(String scope) => '';

  void set(String value) => state = value;
}
