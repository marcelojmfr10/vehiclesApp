import 'package:flutter/material.dart';
import 'package:vehicles_app/components/catalog_form.dart';
import 'package:vehicles_app/helpers/validators.dart';
import 'package:vehicles_app/models/procedure.dart';
import 'package:vehicles_app/providers/data_providers.dart';

class ProcedureScreen extends StatelessWidget {
  const ProcedureScreen({super.key, required this.procedure});

  final Procedure procedure;

  @override
  Widget build(BuildContext context) => CatalogForm(
    path: '/api/Procedures',
    id: procedure.id,
    title: procedure.id == 0 ? 'Nuevo procedimiento' : procedure.description,
    onChanged: (ref) => ref.invalidate(proceduresProvider),
    fields: [
      CatalogField(
        name: 'description',
        label: 'Descripción',
        hint: 'Ingresa una descripción',
        icon: Icons.description,
        initial: procedure.description,
        validator: (v) =>
            Validators.required(v, 'Debes ingresar una descripción.'),
      ),
      CatalogField(
        name: 'price',
        label: 'Precio',
        hint: 'Ingrese un precio',
        icon: Icons.attach_money,
        initial: procedure.id == 0 ? '' : procedure.price.toString(),
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        validator: Validators.price,
        toJson: Validators.parseMoney,
      ),
    ],
  );
}
