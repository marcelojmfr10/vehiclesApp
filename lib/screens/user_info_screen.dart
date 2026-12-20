import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vehicles_app/components/common.dart';
import 'package:vehicles_app/models/brand.dart';
import 'package:vehicles_app/models/user.dart';
import 'package:vehicles_app/models/vehicle.dart';
import 'package:vehicles_app/models/vehicle_type.dart';
import 'package:vehicles_app/providers/auth_provider.dart';
import 'package:vehicles_app/providers/data_providers.dart';
import 'package:vehicles_app/screens/user_screen.dart';
import 'package:vehicles_app/screens/vehicle_info_screen.dart';
import 'package:vehicles_app/screens/vehicle_screen.dart';

/// A user and their vehicles. Customers reach it as "Mis Vehículos".
class UserInfoScreen extends ConsumerWidget {
  const UserInfoScreen({super.key, required this.userId});

  final String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider(userId));
    final isMechanic = ref.watch(isMechanicProvider);
    return Scaffold(
      appBar: AppBar(title: Text(user.value?.fullName ?? '')),
      body: AsyncView<User>(
        value: user,
        onRetry: () => ref.invalidate(userProvider(userId)),
        builder: (user) => Column(
          children: [
            _info(context, user, isMechanic),
            Expanded(
              child: user.vehicles.isEmpty
                  ? const EmptyMessage(
                      'El usuario no tiene vehículos registrados',
                    )
                  : RefreshIndicator(
                      onRefresh: () async =>
                          ref.invalidate(userProvider(userId)),
                      child: ListView(
                        children: [
                          for (final vehicle in user.vehicles)
                            _card(context, vehicle),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                VehicleScreen(userId: userId, vehicle: _emptyVehicle()),
          ),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _info(BuildContext context, User user, bool isMechanic) => Padding(
    padding: const EdgeInsets.all(15),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            NetImage(user.imageFullPath, size: 100, radius: 50),
            if (isMechanic)
              Positioned(
                bottom: 0,
                right: 0,
                child: RoundIcon(Icons.edit, onTap: () => _edit(context, user)),
              ),
          ],
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            children: [
              InfoRow('Email', user.email),
              InfoRow('Tipo documento', user.documentType.description),
              InfoRow('Documento', user.document),
              InfoRow('Dirección', user.address),
              InfoRow('Teléfono', user.phoneNumber),
              InfoRow('# Vehículos', '${user.vehiclesCount}'),
            ],
          ),
        ),
      ],
    ),
  );

  Future<void> _edit(BuildContext context, User user) async {
    final deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => UserScreen(user: user)),
    );
    if (deleted == true && context.mounted) Navigator.pop(context);
  }

  Widget _card(BuildContext context, Vehicle e) => Card(
    child: ListTile(
      contentPadding: const EdgeInsets.all(10),
      leading: NetImage(e.imageFullPath, size: 56),
      title: Text(
        e.plaque,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        '${e.vehicleType.description} ${e.brand.description}\n'
        '${e.line} ${e.color}',
      ),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => VehicleInfoScreen(userId: userId, vehicle: e),
        ),
      ),
    ),
  );

  Vehicle _emptyVehicle() => Vehicle(
    id: 0,
    vehicleType: VehicleType(id: 0, description: ''),
    brand: Brand(id: 0, description: ''),
    model: DateTime.now().year,
    plaque: '',
    line: '',
    color: '',
    remarks: '',
    vehiclePhotos: [],
    vehiclePhotosCount: 0,
    imageFullPath: '',
    histories: [],
    historiesCount: 0,
  );
}
