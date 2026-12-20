import 'package:flutter/material.dart';
import 'package:vehicles_app/components/list_scaffold.dart';
import 'package:vehicles_app/models/document_type.dart';
import 'package:vehicles_app/providers/data_providers.dart';
import 'package:vehicles_app/screens/document_type_screen.dart';

class DocumentTypesScreen extends StatelessWidget {
  const DocumentTypesScreen({super.key});

  @override
  Widget build(BuildContext context) => ListScaffold<DocumentType>(
    title: 'Tipos de Documento',
    noun: 'tipos de documento',
    filterHint: 'Escriba las primeras letras',
    watch: (ref) => ref.watch(documentTypesProvider),
    refresh: (ref) => ref.invalidate(documentTypesProvider),
    nameOf: (e) => e.description,
    itemBuilder: (_, e) => NameCard(
      name: e.description,
      screen: () => DocumentTypeScreen(documentType: e),
    ),
    addScreen: () =>
        DocumentTypeScreen(documentType: DocumentType(id: 0, description: '')),
  );
}
