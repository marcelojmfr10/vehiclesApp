import 'package:flutter/material.dart';
import 'package:vehicles_app/components/common.dart';
import 'package:vehicles_app/models/vehicle.dart';

String vehicleTitle(Vehicle v) =>
    '${v.brand.description} ${v.line} ${v.plaque}';

class VehicleSummary extends StatelessWidget {
  const VehicleSummary(this.vehicle, {super.key, required this.onEdit});

  final Vehicle vehicle;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(15),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            NetImage(vehicle.imageFullPath, size: 100, radius: 5),
            Positioned(
              bottom: 0,
              right: 0,
              child: RoundIcon(Icons.edit, onTap: onEdit),
            ),
          ],
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            children: [
              InfoRow('Tipo de vehículo', vehicle.vehicleType.description),
              InfoRow('Marca', vehicle.brand.description),
              InfoRow('Modelo', '${vehicle.model}'),
              InfoRow('Placa', vehicle.plaque),
              InfoRow('Línea', vehicle.line),
              InfoRow('Color', vehicle.color),
              InfoRow('Comentarios', vehicle.remarks ?? 'N/A'),
              InfoRow('# Historias', '${vehicle.historiesCount}'),
            ],
          ),
        ),
      ],
    ),
  );
}
