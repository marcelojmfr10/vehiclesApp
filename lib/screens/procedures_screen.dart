import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:vehicles_app/components/list_scaffold.dart';
import 'package:vehicles_app/models/procedure.dart';
import 'package:vehicles_app/providers/data_providers.dart';
import 'package:vehicles_app/screens/procedure_screen.dart';

class ProceduresScreen extends StatelessWidget {
  const ProceduresScreen({super.key});

  @override
  Widget build(BuildContext context) => ListScaffold<Procedure>(
    title: 'Procedimientos',
    noun: 'procedimientos',
    filterHint: 'Escriba las primeras letras del procedimiento',
    watch: (ref) => ref.watch(proceduresProvider),
    refresh: (ref) => ref.invalidate(proceduresProvider),
    nameOf: (e) => e.description,
    itemBuilder: (_, e) => NameCard(
      name: e.description,
      detail: NumberFormat.currency(symbol: '\$').format(e.price),
      screen: () => ProcedureScreen(procedure: e),
    ),
    addScreen: () =>
        ProcedureScreen(procedure: Procedure(id: 0, description: '', price: 0)),
  );
}
