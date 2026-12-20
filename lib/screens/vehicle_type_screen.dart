import 'package:flutter/material.dart';
import 'package:vehicles_app/components/catalog_form.dart';
import 'package:vehicles_app/helpers/validators.dart';
import 'package:vehicles_app/models/vehicle_type.dart';
import 'package:vehicles_app/providers/data_providers.dart';

class VehicleTypeScreen extends StatelessWidget {
  const VehicleTypeScreen({super.key, required this.vehicleType});

  final VehicleType vehicleType;

  @override
  Widget build(BuildContext context) => CatalogForm(
    path: '/api/VehicleTypes',
    id: vehicleType.id,
    title: vehicleType.id == 0
        ? 'Nuevo tipo de vehículo'
        : vehicleType.description,
    onChanged: (ref) => ref.invalidate(vehicleTypesProvider),
    fields: [
      CatalogField(
        name: 'description',
        label: 'Descripción',
        hint: 'Ingresa una descripción',
        icon: Icons.description,
        initial: vehicleType.description,
        validator: (v) =>
            Validators.required(v, 'Debes ingresar una descripción.'),
      ),
    ],
  );
}
