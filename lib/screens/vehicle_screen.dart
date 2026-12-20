import 'dart:convert';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vehicles_app/components/common.dart';
import 'package:vehicles_app/components/photo_carousel.dart';
import 'package:vehicles_app/components/vehicle_summary.dart';
import 'package:vehicles_app/helpers/validators.dart';
import 'package:vehicles_app/models/brand.dart';
import 'package:vehicles_app/models/vehicle.dart';
import 'package:vehicles_app/models/vehicle_type.dart';
import 'package:vehicles_app/providers/api_provider.dart';
import 'package:vehicles_app/providers/auth_provider.dart';
import 'package:vehicles_app/providers/data_providers.dart';
import 'package:vehicles_app/providers/form_provider.dart';

/// Pops true when the vehicle was deleted.
class VehicleScreen extends ConsumerWidget {
  const VehicleScreen({super.key, required this.userId, required this.vehicle});

  final String userId;
  final Vehicle vehicle;

  String get _formId => 'vehicle:${vehicle.id}';
  bool get _isNew => vehicle.id == 0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Photos change while this screen is open, so follow the server copy.
    final photos = _isNew
        ? vehicle.vehiclePhotos
        : ref.watch(vehicleProvider(vehicle.id)).value?.vehiclePhotos ??
              vehicle.vehiclePhotos;
    return FormScaffold(
      formId: _formId,
      title: _isNew ? 'Nuevo vehículo' : vehicleTitle(vehicle),
      children: [
        if (_isNew)
          PhotoField(formId: _formId)
        else ...[
          PhotoCarousel(vehicleId: vehicle.id, photos: photos),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                Expanded(
                  child: ActionButton(
                    'Adicionar Foto',
                    icon: Icons.add_a_photo,
                    onPressed: () => _addPhoto(context, ref),
                  ),
                ),
                if (photos.isNotEmpty) ...[
                  const SizedBox(width: 20),
                  Expanded(
                    child: ActionButton(
                      'Eliminar Foto',
                      icon: Icons.delete,
                      color: dangerColor,
                      onPressed: () =>
                          _deletePhoto(context, ref, photos.last.id),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
        FormDropdown<VehicleType>(
          formId: _formId,
          field: 'vehicleTypeId',
          items: ref.watch(vehicleTypesProvider),
          idOf: (e) => e.id,
          nameOf: (e) => e.description,
          initial: vehicle.vehicleType.id,
          label: 'Tipo vehículo',
          placeholder: 'Seleccione un tipo de vehículo...',
          loading: 'Cargando tipos de vehículos...',
        ),
        FormDropdown<Brand>(
          formId: _formId,
          field: 'brandId',
          items: ref.watch(brandsProvider),
          idOf: (e) => e.id,
          nameOf: (e) => e.description,
          initial: vehicle.brand.id,
          label: 'Marca',
          placeholder: 'Seleccione una marca...',
          loading: 'Cargando marcas de vehículos...',
        ),
        _field(
          'line',
          'Línea',
          'Ingresa línea',
          Icons.directions_car_filled,
          vehicle.line,
        ),
        _field('color', 'Color', 'Ingresa color', Icons.palette, vehicle.color),
        _field(
          'model',
          'Modelo',
          'Ingresa modelo',
          Icons.event,
          '${vehicle.model}',
          keyboardType: TextInputType.number,
        ),
        _field(
          'plaque',
          'Placa',
          'Ingresa placa',
          Icons.directions_car,
          vehicle.plaque,
        ),
        _field(
          'remarks',
          'Comentarios',
          'Ingresa comentarios',
          Icons.notes,
          vehicle.remarks ?? '',
        ),
        SaveDeleteButtons(
          onSave: () => _save(context, ref),
          onDelete: _isNew ? null : () => _delete(context, ref),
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
  }) => FormTextField(
    formId: _formId,
    field: field,
    label: label,
    hint: hint,
    icon: icon,
    initial: initial,
    keyboardType: keyboardType,
  );

  void _refreshOwner(WidgetRef ref) {
    ref.invalidate(userProvider(userId));
    ref.invalidate(usersProvider);
  }

  Future<void> _save(BuildContext context, WidgetRef ref) async {
    final form = ref.read(formControllerProvider(_formId).notifier);
    final data = ref.read(formControllerProvider(_formId));
    final vehicleTypeId = data.get('vehicleTypeId', vehicle.vehicleType.id);
    final brandId = data.get('brandId', vehicle.brand.id);
    final line = data.get('line', vehicle.line);
    final color = data.get('color', vehicle.color);
    final model = data.get('model', '${vehicle.model}');
    final plaque = data.get('plaque', vehicle.plaque);
    final remarks = data.get('remarks', vehicle.remarks ?? '');

    if (!form.validate({
      'vehicleTypeId': vehicleTypeId == 0
          ? 'Debes seleccionar un tipo de vehículo.'
          : null,
      'brandId': brandId == 0 ? 'Debes seleccionar una marca.' : null,
      'line': Validators.required(line, 'Debes ingresar una línea.'),
      'color': Validators.required(color, 'Debes ingresar un color.'),
      'model': Validators.model(model),
      'plaque': Validators.plaque(plaque),
    })) {
      return;
    }

    final photo = data.values[PhotoField.field] as XFile?;
    final ok = await runAction(context, form, () async {
      final request = <String, dynamic>{
        if (!_isNew) 'id': vehicle.id,
        'vehicleTypeId': vehicleTypeId,
        'brandId': brandId,
        'model': int.parse(model.trim()),
        'plaque': plaque.toUpperCase(),
        'line': line,
        'color': color,
        'userId': userId,
        'remarks': remarks,
        if (_isNew)
          'image': photo == null
              ? null
              : base64Encode(await photo.readAsBytes()),
      };
      final api = ref.read(apiHelperProvider);
      final token = ref.read(sessionTokenProvider);
      if (_isNew) {
        await api.post('/api/Vehicles', request, token);
      } else {
        await api.put('/api/Vehicles', vehicle.id, request, token);
        ref.invalidate(vehicleProvider(vehicle.id));
      }
      _refreshOwner(ref);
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
              '/api/Vehicles',
              vehicle.id,
              ref.read(sessionTokenProvider),
            );
        _refreshOwner(ref);
      },
    );
    if (ok && context.mounted) Navigator.pop(context, true);
  }

  Future<void> _addPhoto(BuildContext context, WidgetRef ref) async {
    final source = await choose(
      context,
      title: 'Confirmación',
      message: '¿De dónde deseas obtener la imagen?',
      actions: const {
        'cancel': 'Cancelar',
        'camera': 'Cámara',
        'gallery': 'Imágenes',
      },
    );
    if (!context.mounted || source == null || source == 'cancel') return;
    final photo = source == 'camera'
        ? await takePhoto(context)
        : await pickPhoto();
    if (photo == null || !context.mounted) return;

    await runAction(
      context,
      ref.read(formControllerProvider(_formId).notifier),
      () async {
        await ref.read(apiHelperProvider).post('/api/VehiclePhotoes', {
          'vehicleId': vehicle.id,
          'image': base64Encode(await photo.readAsBytes()),
        }, ref.read(sessionTokenProvider));
        ref.invalidate(vehicleProvider(vehicle.id));
        _refreshOwner(ref);
      },
    );
  }

  Future<void> _deletePhoto(
    BuildContext context,
    WidgetRef ref,
    int photoId,
  ) async {
    if (!await confirm(
          context,
          '¿Estás seguro de querer borrar la última foto tomada?',
        ) ||
        !context.mounted) {
      return;
    }
    await runAction(
      context,
      ref.read(formControllerProvider(_formId).notifier),
      () async {
        await ref
            .read(apiHelperProvider)
            .delete(
              '/api/VehiclePhotoes',
              photoId,
              ref.read(sessionTokenProvider),
            );
        ref.invalidate(vehicleProvider(vehicle.id));
        _refreshOwner(ref);
      },
    );
  }
}
