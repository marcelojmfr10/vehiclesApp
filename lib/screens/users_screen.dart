import 'package:flutter/material.dart';
import 'package:vehicles_app/components/common.dart';
import 'package:vehicles_app/components/list_scaffold.dart';
import 'package:vehicles_app/models/document_type.dart';
import 'package:vehicles_app/models/user.dart';
import 'package:vehicles_app/providers/data_providers.dart';
import 'package:vehicles_app/screens/user_info_screen.dart';
import 'package:vehicles_app/screens/user_screen.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) => ListScaffold<User>(
    title: 'Usuarios',
    noun: 'usuarios',
    filterHint:
        'Escriba las primeras letras del nombre o apellidos del usuario',
    watch: (ref) => ref.watch(usersProvider),
    refresh: (ref) => ref.invalidate(usersProvider),
    nameOf: (e) => e.fullName,
    itemBuilder: (context, e) => Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: NetImage(e.imageFullPath, size: 56, radius: 28),
        title: Text(
          e.fullName,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        subtitle: Text('${e.email}\n${e.phoneNumber}'),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => UserInfoScreen(userId: e.id)),
        ),
      ),
    ),
    addScreen: () => UserScreen(user: _emptyUser()),
  );

  User _emptyUser() => User(
    firstName: '',
    lastName: '',
    documentType: DocumentType(id: 0, description: ''),
    document: '',
    address: '',
    imageId: '',
    imageFullPath: '',
    userType: 1,
    fullName: '',
    vehicles: [],
    vehiclesCount: 0,
    id: '',
    userName: '',
    email: '',
    phoneNumber: '',
  );
}
