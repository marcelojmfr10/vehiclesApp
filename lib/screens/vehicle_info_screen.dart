import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:vehicles_app/components/common.dart';
import 'package:vehicles_app/components/vehicle_summary.dart';
import 'package:vehicles_app/models/history.dart';
import 'package:vehicles_app/models/vehicle.dart';
import 'package:vehicles_app/providers/auth_provider.dart';
import 'package:vehicles_app/providers/data_providers.dart';
import 'package:vehicles_app/screens/history_info_screen.dart';
import 'package:vehicles_app/screens/history_screen.dart';
import 'package:vehicles_app/screens/vehicle_screen.dart';

class VehicleInfoScreen extends ConsumerWidget {
  const VehicleInfoScreen({
    super.key,
    required this.userId,
    required this.vehicle,
  });

  final String userId;
  final Vehicle vehicle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(vehicleProvider(vehicle.id));
    return Scaffold(
      appBar: AppBar(title: Text(vehicleTitle(current.value ?? vehicle))),
      body: AsyncView<Vehicle>(
        value: current,
        onRetry: () => ref.invalidate(vehicleProvider(vehicle.id)),
        builder: (vehicle) => Column(
          children: [
            VehicleSummary(vehicle, onEdit: () => _edit(context, vehicle)),
            Expanded(
              child: vehicle.histories.isEmpty
                  ? const EmptyMessage(
                      'El vehículo no tiene historias registradas',
                    )
                  : RefreshIndicator(
                      onRefresh: () async =>
                          ref.invalidate(vehicleProvider(vehicle.id)),
                      child: ListView(
                        children: [
                          for (final history in vehicle.histories)
                            _card(context, history),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: !ref.watch(isMechanicProvider)
          ? null
          : FloatingActionButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => HistoryScreen(
                    userId: userId,
                    vehicleId: vehicle.id,
                    history: _emptyHistory(),
                  ),
                ),
              ),
              child: const Icon(Icons.add),
            ),
    );
  }

  Future<void> _edit(BuildContext context, Vehicle vehicle) async {
    final deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => VehicleScreen(userId: userId, vehicle: vehicle),
      ),
    );
    if (deleted == true && context.mounted) Navigator.pop(context);
  }

  Widget _card(BuildContext context, History e) {
    final money = NumberFormat.currency(symbol: '\$');
    return Card(
      child: ListTile(
        title: Text(
          DateFormat('yyyy-MM-dd').format(DateTime.parse(e.dateLocal)),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${e.mileage} Kms. ${e.remarks ?? 'N/A'}\n'
          'Mano de obra: ${money.format(e.totalLabor)}\n'
          'Repuestos: ${money.format(e.totalSpareParts)}\n'
          'Total: ${money.format(e.total)}',
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => _goHistory(context, e.id),
      ),
    );
  }

  Future<void> _goHistory(BuildContext context, int historyId) async {
    // true when the vehicle was deleted from inside the history.
    final deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => HistoryInfoScreen(
          userId: userId,
          vehicleId: vehicle.id,
          historyId: historyId,
        ),
      ),
    );
    if (deleted == true && context.mounted) Navigator.pop(context);
  }

  History _emptyHistory() => History(
    id: 0,
    date: '',
    dateLocal: '',
    mileage: 0,
    remarks: '',
    details: [],
    detailsCount: 0,
    totalLabor: 0,
    totalSpareParts: 0,
    total: 0,
  );
}
