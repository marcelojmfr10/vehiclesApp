import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:vehicles_app/components/common.dart';
import 'package:vehicles_app/components/vehicle_summary.dart';
import 'package:vehicles_app/models/detail.dart';
import 'package:vehicles_app/models/history.dart';
import 'package:vehicles_app/models/procedure.dart';
import 'package:vehicles_app/models/vehicle.dart';
import 'package:vehicles_app/providers/auth_provider.dart';
import 'package:vehicles_app/providers/data_providers.dart';
import 'package:vehicles_app/screens/detail_screen.dart';
import 'package:vehicles_app/screens/history_screen.dart';
import 'package:vehicles_app/screens/vehicle_screen.dart';

/// Pops true when the vehicle was deleted from here.
class HistoryInfoScreen extends ConsumerWidget {
  const HistoryInfoScreen({
    super.key,
    required this.userId,
    required this.vehicleId,
    required this.historyId,
  });

  final String userId;
  final int vehicleId;
  final int historyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehicle = ref.watch(vehicleProvider(vehicleId));
    final history = ref.watch(historyProvider(historyId));
    final isMechanic = ref.watch(isMechanicProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(vehicle.value == null ? '' : vehicleTitle(vehicle.value!)),
      ),
      body: AsyncView<Vehicle>(
        value: vehicle,
        onRetry: () => ref.invalidate(vehicleProvider(vehicleId)),
        builder: (vehicle) => AsyncView<History>(
          value: history,
          onRetry: () => ref.invalidate(historyProvider(historyId)),
          builder: (history) => ListView(
            children: [
              VehicleSummary(
                vehicle,
                onEdit: () => _editVehicle(context, vehicle),
              ),
              _historyInfo(context, history, isMechanic),
              if (history.details.isEmpty)
                const EmptyMessage('La historia no tiene detalles registrados'),
              for (final detail in history.details)
                _card(context, detail, isMechanic),
            ],
          ),
        ),
      ),
      floatingActionButton: !isMechanic
          ? null
          : FloatingActionButton(
              onPressed: () => _goDetail(context, _emptyDetail()),
              child: const Icon(Icons.add),
            ),
    );
  }

  Widget _historyInfo(BuildContext context, History history, bool isMechanic) {
    final money = NumberFormat.currency(symbol: '\$');
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        children: [
          const Divider(color: Colors.black),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  children: [
                    InfoRow('Descripción', history.remarks ?? 'N/A'),
                    InfoRow('Kilometraje', '${history.mileage}'),
                    InfoRow(
                      'Valor Repuestos',
                      money.format(history.totalSpareParts),
                    ),
                    InfoRow(
                      'Valor Mano de Obra',
                      money.format(history.totalLabor),
                    ),
                    InfoRow('Valor Total', money.format(history.total)),
                  ],
                ),
              ),
              if (isMechanic)
                RoundIcon(
                  Icons.edit,
                  key: const Key('editHistory'),
                  onTap: () => _editHistory(context, history),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, Detail e, bool isMechanic) {
    final money = NumberFormat.currency(symbol: '\$');
    return Card(
      child: ListTile(
        title: Text(
          e.procedure.description,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${e.remarks ?? 'N/A'}\n'
          'Mano de obra: ${money.format(e.laborPrice)}\n'
          'Repuestos: ${money.format(e.sparePartsPrice)}\n'
          'Total: ${money.format(e.totalPrice)}',
        ),
        trailing: isMechanic ? const Icon(Icons.arrow_forward_ios) : null,
        onTap: isMechanic ? () => _goDetail(context, e) : null,
      ),
    );
  }

  void _goDetail(BuildContext context, Detail detail) => Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => DetailScreen(
        userId: userId,
        vehicleId: vehicleId,
        historyId: historyId,
        detail: detail,
      ),
    ),
  );

  Future<void> _editHistory(BuildContext context, History history) async {
    final deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => HistoryScreen(
          userId: userId,
          vehicleId: vehicleId,
          history: history,
        ),
      ),
    );
    if (deleted == true && context.mounted) Navigator.pop(context);
  }

  Future<void> _editVehicle(BuildContext context, Vehicle vehicle) async {
    final deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => VehicleScreen(userId: userId, vehicle: vehicle),
      ),
    );
    // The history went away with its vehicle: tell the vehicle screen too.
    if (deleted == true && context.mounted) Navigator.pop(context, true);
  }

  Detail _emptyDetail() => Detail(
    id: 0,
    procedure: Procedure(id: 0, description: '', price: 0),
    laborPrice: 0,
    sparePartsPrice: 0,
    totalPrice: 0,
    remarks: '',
  );
}
