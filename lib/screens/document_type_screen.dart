import 'package:flutter/material.dart';
import 'package:vehicles_app/components/catalog_form.dart';
import 'package:vehicles_app/helpers/validators.dart';
import 'package:vehicles_app/models/document_type.dart';
import 'package:vehicles_app/providers/data_providers.dart';

class DocumentTypeScreen extends StatelessWidget {
  const DocumentTypeScreen({super.key, required this.documentType});

  final DocumentType documentType;

  @override
  Widget build(BuildContext context) => CatalogForm(
    path: '/api/DocumentTypes',
    id: documentType.id,
    title: documentType.id == 0
        ? 'Nuevo tipo de documento'
        : documentType.description,
    onChanged: (ref) => ref.invalidate(documentTypesProvider),
    fields: [
      CatalogField(
        name: 'description',
        label: 'Descripción',
        hint: 'Ingresa una descripción',
        icon: Icons.description,
        initial: documentType.description,
        validator: (v) =>
            Validators.required(v, 'Debes ingresar una descripción.'),
      ),
    ],
  );
}
