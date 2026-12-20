import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vehicles_app/components/common.dart';
import 'package:vehicles_app/helpers/validators.dart';
import 'package:vehicles_app/models/detail.dart';
import 'package:vehicles_app/models/procedure.dart';
import 'package:vehicles_app/providers/api_provider.dart';
import 'package:vehicles_app/providers/auth_provider.dart';
import 'package:vehicles_app/providers/data_providers.dart';
import 'package:vehicles_app/providers/form_provider.dart';

class DetailScreen extends ConsumerWidget {
  const DetailScreen({
    super.key,
    required this.userId,
    required this.vehicleId,
    required this.historyId,
    required this.detail,
  });

  final String userId;
  final int vehicleId;
  final int historyId;
  final Detail detail;

  String get _formId => 'detail:${detail.id}';
  bool get _isNew => detail.id == 0;
  String get _laborPrice => _isNew ? '' : '${detail.laborPrice}';
  String get _sparePartsPrice => _isNew ? '' : '${detail.sparePartsPrice}';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FormScaffold(
      formId: _formId,
      title: _isNew ? 'Nuevo procedimiento' : detail.procedure.description,
      children: [
        FormDropdown<Procedure>(
          formId: _formId,
          field: 'procedureId',
          items: ref.watch(proceduresProvider),
          idOf: (e) => e.id,
          nameOf: (e) => e.description,
          initial: detail.procedure.id,
          label: 'Procedimiento',
          placeholder: 'Seleccione un procedimiento...',
          loading: 'Cargando procedimientos...',
        ),
        FormTextField(
          formId: _formId,
          field: 'remarks',
          label: 'Comentario',
          hint: 'Ingresa un comentario',
          icon: Icons.description,
          initial: detail.remarks ?? '',
          keyboardType: TextInputType.multiline,
          lines: 4,
        ),
        _price(
          'laborPrice',
          'Valor mano de obra',
          'Ingrese valor de la mano de obra',
          Icons.build,
          _laborPrice,
        ),
        _price(
          'sparePartsPrice',
          'Valor repuestos',
          'Ingrese valor de los repuestos',
          Icons.attach_money,
          _sparePartsPrice,
        ),
        SaveDeleteButtons(
          onSave: () => _save(context, ref),
          onDelete: _isNew ? null : () => _delete(context, ref),
        ),
      ],
    );
  }

  Widget _price(
    String field,
    String label,
    String hint,
    IconData icon,
    String initial,
  ) => FormTextField(
    formId: _formId,
    field: field,
    label: label,
    hint: hint,
    icon: icon,
    initial: initial,
    keyboardType: const TextInputType.numberWithOptions(decimal: true),
  );

  void _refreshParents(WidgetRef ref) {
    ref.invalidate(historyProvider(historyId));
    ref.invalidate(vehicleProvider(vehicleId));
    ref.invalidate(userProvider(userId));
  }

  Future<void> _save(BuildContext context, WidgetRef ref) async {
    final form = ref.read(formControllerProvider(_formId).notifier);
    final data = ref.read(formControllerProvider(_formId));
    final procedureId = data.get('procedureId', detail.procedure.id);
    final remarks = data.get('remarks', detail.remarks ?? '');
    final laborPrice = data.get('laborPrice', _laborPrice);
    final sparePartsPrice = data.get('sparePartsPrice', _sparePartsPrice);
    if (!form.validate({
      'procedureId': procedureId == 0
          ? 'Debes seleccionar un procedimiento.'
          : null,
      'laborPrice': Validators.money(laborPrice),
      'sparePartsPrice': Validators.money(sparePartsPrice),
    })) {
      return;
    }
    final ok = await runAction(context, form, () async {
      final request = <String, dynamic>{
        if (!_isNew) 'id': detail.id,
        'historyId': historyId,
        'procedureId': procedureId,
        'laborPrice': Validators.parseMoney(laborPrice),
        'sparePartsPrice': Validators.parseMoney(sparePartsPrice),
        'remarks': remarks,
      };
      final api = ref.read(apiHelperProvider);
      final token = ref.read(sessionTokenProvider);
      _isNew
          ? await api.post('/api/Details', request, token)
          : await api.put('/api/Details', detail.id, request, token);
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
            .delete('/api/Details', detail.id, ref.read(sessionTokenProvider));
        _refreshParents(ref);
      },
    );
    if (ok && context.mounted) Navigator.pop(context);
  }
}
