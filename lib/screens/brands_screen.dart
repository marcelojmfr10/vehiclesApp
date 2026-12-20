import 'package:flutter/material.dart';
import 'package:vehicles_app/components/list_scaffold.dart';
import 'package:vehicles_app/models/brand.dart';
import 'package:vehicles_app/providers/data_providers.dart';
import 'package:vehicles_app/screens/brand_screen.dart';

class BrandsScreen extends StatelessWidget {
  const BrandsScreen({super.key});

  @override
  Widget build(BuildContext context) => ListScaffold<Brand>(
    title: 'Marcas',
    noun: 'marcas',
    filterHint: 'Escriba las primeras letras',
    watch: (ref) => ref.watch(brandsProvider),
    refresh: (ref) => ref.invalidate(brandsProvider),
    nameOf: (e) => e.description,
    itemBuilder: (_, e) => NameCard(
      name: e.description,
      screen: () => BrandScreen(brand: e),
    ),
    addScreen: () => BrandScreen(brand: Brand(id: 0, description: '')),
  );
}
