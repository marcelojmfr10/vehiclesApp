import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vehicles_app/components/common.dart';
import 'package:vehicles_app/providers/auth_provider.dart';
import 'package:vehicles_app/screens/brands_screen.dart';
import 'package:vehicles_app/screens/document_types_screen.dart';
import 'package:vehicles_app/screens/procedures_screen.dart';
import 'package:vehicles_app/screens/user_info_screen.dart';
import 'package:vehicles_app/screens/user_screen.dart';
import 'package:vehicles_app/screens/users_screen.dart';
import 'package:vehicles_app/screens/vehicle_types_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value?.user;
    if (user == null) return const Scaffold();
    final isMechanic = ref.watch(isMechanicProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Vehicles')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              NetImage(user.imageFullPath, size: 300, radius: 150),
              const SizedBox(height: 30),
              Text(
                'Bienvenid@ ${user.fullName}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(child: Image.asset(logoAsset)),
            if (isMechanic) ...[
              _item(
                context,
                Icons.two_wheeler,
                'Marcas',
                () => const BrandsScreen(),
              ),
              _item(
                context,
                Icons.precision_manufacturing,
                'Procedimientos',
                () => const ProceduresScreen(),
              ),
              _item(
                context,
                Icons.badge,
                'Tipos de Documento',
                () => const DocumentTypesScreen(),
              ),
              _item(
                context,
                Icons.toys,
                'Tipos de Vehículos',
                () => const VehicleTypesScreen(),
              ),
              _item(
                context,
                Icons.people,
                'Usuarios',
                () => const UsersScreen(),
              ),
            ] else
              _item(
                context,
                Icons.two_wheeler,
                'Mis Vehículos',
                () => UserInfoScreen(userId: user.id),
              ),
            const Divider(color: Colors.black, height: 2),
            _item(
              context,
              Icons.face,
              'Editar Perfil',
              () => UserScreen(user: user),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Cerrar Sesión'),
              onTap: () => ref.read(authProvider.notifier).logout(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(
    BuildContext context,
    IconData icon,
    String title,
    Widget Function() screen,
  ) => ListTile(
    leading: Icon(icon),
    title: Text(title),
    onTap: () =>
        Navigator.push(context, MaterialPageRoute(builder: (_) => screen())),
  );
}
