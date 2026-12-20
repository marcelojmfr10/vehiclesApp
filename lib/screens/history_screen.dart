import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vehicles_app/components/common.dart';
import 'package:vehicles_app/helpers/validators.dart';
import 'package:vehicles_app/models/history.dart';
import 'package:vehicles_app/providers/api_provider.dart';
import 'package:vehicles_app/providers/auth_provider.dart';
import 'package:vehicles_app/providers/data_providers.dart';
import 'package:vehicles_app/providers/form_provider.dart';

/// Pops true when the history was deleted.
class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({
    super.key,
    required this.userId,
    required this.vehicleId,
    required this.history,
  });

  final String userId;
  final int vehicleId;
  final History history;

  String get _formId => 'history:${history.id}';
  bool get _isNew => history.id == 0;
  String get _mileage => _isNew ? '' : '${history.mileage}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FormScaffold(
      formId: _formId,
      title: _isNew ? 'Nueva historia' : 'Editar historia',
      children: [
        FormTextField(
          formId: _formId,
          field: 'remarks',
          label: 'Comentario',
          hint: 'Ingresa un comentario',
          icon: Icons.description,
          initial: history.remarks ?? '',
          keyboardType: TextInputType.multiline,
          lines: 4,
          autofocus: true,
        ),
        FormTextField(
          formId: _formId,
          field: 'mileage',
          label: 'Kilometraje',
          hint: 'Ingrese el kilometraje',
          icon: Icons.directions_car,
          initial: _mileage,
          keyboardType: TextInputType.number,
        ),
        SaveDeleteButtons(
          onSave: () => _save(context, ref),
          onDelete: _isNew ? null : () => _delete(context, ref),
        ),
      ],
    );
  }

  void _refreshParents(WidgetRef ref) {
    ref.invalidate(vehicleProvider(vehicleId));
    ref.invalidate(userProvider(userId));
  }

  Future<void> _save(BuildContext context, WidgetRef ref) async {
    final form = ref.read(formControllerProvider(_formId).notifier);
    final data = ref.read(formControllerProvider(_formId));
    final remarks = data.get('remarks', history.remarks ?? '');
    final mileage = data.get('mileage', _mileage);
    if (!form.validate({
      'remarks': Validators.required(remarks, 'Debes ingresar un comentario.'),
      'mileage': Validators.mileage(mileage),
    })) {
      return;
    }
    final ok = await runAction(context, form, () async {
      final request = <String, dynamic>{
        if (!_isNew) 'id': history.id,
        'vehicleId': vehicleId,
        'mileage': int.parse(mileage.trim()),
        'remarks': remarks,
      };
      final api = ref.read(apiHelperProvider);
      final token = ref.read(sessionTokenProvider);
      if (_isNew) {
        await api.post('/api/Histories', request, token);
      } else {
        await api.put('/api/Histories', history.id, request, token);
        ref.invalidate(historyProvider(history.id));
      }
      _refreshParents(ref);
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
            .delete(
              '/api/Histories',
              history.id,
              ref.read(sessionTokenProvider),
            );
        _refreshParents(ref);
      },
    );
    if (ok && context.mounted) Navigator.pop(context, true);
  }
}
