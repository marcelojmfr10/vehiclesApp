import 'package:flutter/material.dart';
import 'package:vehicles_app/components/catalog_form.dart';
import 'package:vehicles_app/helpers/validators.dart';
import 'package:vehicles_app/models/brand.dart';
import 'package:vehicles_app/providers/data_providers.dart';

class BrandScreen extends StatelessWidget {
  const BrandScreen({super.key, required this.brand});

  final Brand brand;

  @override
  Widget build(BuildContext context) => CatalogForm(
    path: '/api/Brands',
    id: brand.id,
    title: brand.id == 0 ? 'Nueva marca' : brand.description,
    onChanged: (ref) => ref.invalidate(brandsProvider),
    fields: [
      CatalogField(
        name: 'description',
        label: 'Descripción',
        hint: 'Ingresa una descripción',
        icon: Icons.description,
        initial: brand.description,
        validator: (v) =>
            Validators.required(v, 'Debes ingresar una descripción.'),
      ),
    ],
  );
}
