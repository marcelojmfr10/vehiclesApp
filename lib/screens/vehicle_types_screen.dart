import 'package:flutter/material.dart';
import 'package:vehicles_app/components/list_scaffold.dart';
import 'package:vehicles_app/models/vehicle_type.dart';
import 'package:vehicles_app/providers/data_providers.dart';
import 'package:vehicles_app/screens/vehicle_type_screen.dart';

class VehicleTypesScreen extends StatelessWidget {
  const VehicleTypesScreen({super.key});

  @override
  Widget build(BuildContext context) => ListScaffold<VehicleType>(
    title: 'Tipos de Vehículos',
    noun: 'tipos de vehículo',
    filterHint: 'Escriba las primeras letras',
    watch: (ref) => ref.watch(vehicleTypesProvider),
    refresh: (ref) => ref.invalidate(vehicleTypesProvider),
    nameOf: (e) => e.description,
    itemBuilder: (_, e) => NameCard(
      name: e.description,
      screen: () => VehicleTypeScreen(vehicleType: e),
    ),
    addScreen: () =>
        VehicleTypeScreen(vehicleType: VehicleType(id: 0, description: '')),
  );
}
