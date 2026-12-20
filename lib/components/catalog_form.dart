import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vehicles_app/components/common.dart';
import 'package:vehicles_app/providers/api_provider.dart';
import 'package:vehicles_app/providers/auth_provider.dart';
import 'package:vehicles_app/providers/form_provider.dart';

/// One field of a catalog record.
class CatalogField {
  const CatalogField({
    required this.name,
    required this.label,
    required this.hint,
    required this.icon,
    required this.initial,
    required this.validator,
    this.toJson,
    this.keyboardType,
  });

  final String name;
  final String label;
  final String hint;
  final IconData icon;
  final String initial;
  final String? Function(String) validator;
  final Object? Function(String)? toJson;
  final TextInputType? keyboardType;
}

/// Create/edit/delete screen shared by the simple catalogs.
class CatalogForm extends ConsumerWidget {
  const CatalogForm({
    super.key,
    required this.path,
    required this.id,
    required this.title,
    required this.fields,
    required this.onChanged,
  });

  final String path;

  /// 0 for a new record.
  final int id;
  final String title;
  final List<CatalogField> fields;

  /// Invalidates the list after a write.
  final void Function(WidgetRef) onChanged;

  String get _formId => '$path:$id';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FormScaffold(
      formId: _formId,
      title: title,
      children: [
        for (final (index, field) in fields.indexed)
          FormTextField(
            formId: _formId,
            field: field.name,
            label: field.label,
            hint: field.hint,
            icon: field.icon,
            initial: field.initial,
            keyboardType: field.keyboardType,
            autofocus: index == 0,
          ),
        SaveDeleteButtons(
          onSave: () => _save(context, ref),
          onDelete: id == 0 ? null : () => _delete(context, ref),
        ),
      ],
    );
  }

  Future<void> _save(BuildContext context, WidgetRef ref) async {
    final form = ref.read(formControllerProvider(_formId).notifier);
    final data = ref.read(formControllerProvider(_formId));
    final values = {
      for (final f in fields) f.name: data.get<String>(f.name, f.initial),
    };
    if (!form.validate({
      for (final f in fields) f.name: f.validator(values[f.name]!),
    })) {
      return;
    }
    final request = <String, dynamic>{
      if (id != 0) 'id': id,
      for (final f in fields)
        f.name: f.toJson?.call(values[f.name]!) ?? values[f.name],
    };
    final ok = await runAction(context, form, () async {
      final api = ref.read(apiHelperProvider);
      final token = ref.read(sessionTokenProvider);
      id == 0
          ? await api.post(path, request, token)
          : await api.put(path, id, request, token);
      onChanged(ref);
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
            .delete(path, id, ref.read(sessionTokenProvider));
        onChanged(ref);
      },
    );
    if (ok && context.mounted) Navigator.pop(context);
  }
}
