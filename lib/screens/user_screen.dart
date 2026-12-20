import 'dart:convert';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vehicles_app/components/common.dart';
import 'package:vehicles_app/helpers/validators.dart';
import 'package:vehicles_app/models/document_type.dart';
import 'package:vehicles_app/models/user.dart';
import 'package:vehicles_app/providers/api_provider.dart';
import 'package:vehicles_app/providers/auth_provider.dart';
import 'package:vehicles_app/providers/data_providers.dart';
import 'package:vehicles_app/providers/form_provider.dart';

/// Creates a user (empty id), edits one, or edits the own profile.
/// Pops true when the user was deleted.
class UserScreen extends ConsumerWidget {
  const UserScreen({super.key, required this.user});

  final User user;

  String get _formId => 'user:${user.id}';
  bool get _isNew => user.id.isEmpty;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSelf = ref.watch(authProvider).value?.user.id == user.id;
    return FormScaffold(
      formId: _formId,
      title: _isNew ? 'Nuevo usuario' : user.fullName,
      children: [
        PhotoField(formId: _formId, url: _isNew ? null : user.imageFullPath),
        _field(
          'firstName',
          'Nombres',
          'Ingresa nombres',
          Icons.person,
          user.firstName,
        ),
        _field(
          'lastName',
          'Apellidos',
          'Ingresa apellidos',
          Icons.person,
          user.lastName,
        ),
        FormDropdown<DocumentType>(
          formId: _formId,
          field: 'documentTypeId',
          items: ref.watch(documentTypesProvider),
          idOf: (e) => e.id,
          nameOf: (e) => e.description,
          initial: user.documentType.id,
          label: 'Tipo documento',
          placeholder: 'Seleccione un tipo de documento...',
          loading: 'Cargando tipos de documentos...',
        ),
        _field(
          'document',
          'Documento',
          'Ingresa el documento',
          Icons.assignment_ind,
          user.document,
        ),
        _field(
          'email',
          'Email',
          'Ingresa el email',
          Icons.email,
          user.email,
          keyboardType: TextInputType.emailAddress,
          enabled: _isNew,
        ),
        _field(
          'address',
          'Dirección',
          'Ingresa la dirección',
          Icons.home,
          user.address,
          keyboardType: TextInputType.streetAddress,
        ),
        _field(
          'phoneNumber',
          'Teléfono',
          'Ingresa el teléfono',
          Icons.phone,
          user.phoneNumber,
          keyboardType: TextInputType.phone,
        ),
        SaveDeleteButtons(
          onSave: () => _save(context, ref),
          onDelete: _isNew || isSelf ? null : () => _delete(context, ref),
        ),
      ],
    );
  }

  Widget _field(
    String field,
    String label,
    String hint,
    IconData icon,
    String initial, {
    TextInputType? keyboardType,
    bool enabled = true,
  }) => FormTextField(
    formId: _formId,
    field: field,
    label: label,
    hint: hint,
    icon: icon,
    initial: initial,
    keyboardType: keyboardType,
    enabled: enabled,
  );

  Future<void> _save(BuildContext context, WidgetRef ref) async {
    final form = ref.read(formControllerProvider(_formId).notifier);
    final data = ref.read(formControllerProvider(_formId));
    final firstName = data.get('firstName', user.firstName);
    final lastName = data.get('lastName', user.lastName);
    final documentTypeId = data.get('documentTypeId', user.documentType.id);
    final document = data.get('document', user.document);
    final email = data.get('email', user.email);
    final address = data.get('address', user.address);
    final phoneNumber = data.get('phoneNumber', user.phoneNumber);

    if (!form.validate({
      'firstName': Validators.required(
        firstName,
        'Debes ingresar al menos un nombre.',
      ),
      'lastName': Validators.required(
        lastName,
        'Debes ingresar al menos un apellido.',
      ),
      'documentTypeId': documentTypeId == 0
          ? 'Debes seleccionar el tipo de documento.'
          : null,
      'document': Validators.required(
        document,
        'Debes ingresar el número de documento.',
      ),
      'email': Validators.email(email),
      'address': Validators.required(address, 'Debes ingresar una dirección.'),
      'phoneNumber': Validators.required(
        phoneNumber,
        'Debes ingresar un teléfono.',
      ),
    })) {
      return;
    }

    final photo = data.values[PhotoField.field] as XFile?;
    final ok = await runAction(context, form, () async {
      final request = <String, dynamic>{
        if (!_isNew) 'id': user.id,
        'firstName': firstName,
        'lastName': lastName,
        'documentTypeId': documentTypeId,
        'document': document,
        'email': email,
        'userName': email,
        'address': address,
        'phoneNumber': phoneNumber,
        // byte[] on the backend: null when there is no new photo.
        'image': photo == null ? null : base64Encode(await photo.readAsBytes()),
      };
      final api = ref.read(apiHelperProvider);
      final token = ref.read(sessionTokenProvider);
      if (_isNew) {
        await api.post('/api/Users', request, token);
      } else {
        await api.put('/api/Users', user.id, request, token);
        ref.invalidate(userProvider(user.id));
        if (token.user.id == user.id) {
          await ref.read(authProvider.notifier).refreshUser();
        }
      }
      ref.invalidate(usersProvider);
    });
    if (ok && context.mounted) Navigator.pop(context);
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    if (!await confirm(
          context,
          '¿Estás seguro de querer borrar el registro?',
        ) ||
        !context.mounted) {
      return;
    }
    final ok = await runAction(
      context,
      ref.read(formControllerProvider(_formId).notifier),
      () async {
        await ref
            .read(apiHelperProvider)
            .delete('/api/Users', user.id, ref.read(sessionTokenProvider));
        ref.invalidate(usersProvider);
      },
    );
    if (ok && context.mounted) Navigator.pop(context, true);
  }
}
