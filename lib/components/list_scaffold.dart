import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vehicles_app/components/common.dart';
import 'package:vehicles_app/providers/data_providers.dart';

/// Filterable, refreshable list with an add button.
class ListScaffold<T> extends ConsumerWidget {
  const ListScaffold({
    super.key,
    required this.title,
    required this.noun,
    required this.filterHint,
    required this.watch,
    required this.refresh,
    required this.nameOf,
    required this.itemBuilder,
    required this.addScreen,
  });

  final String title;

  /// Plural, used in messages: "marcas".
  final String noun;
  final String filterHint;
  final AsyncValue<List<T>> Function(WidgetRef) watch;
  final void Function(WidgetRef) refresh;
  final String Function(T) nameOf;
  final Widget Function(BuildContext, T) itemBuilder;
  final Widget Function() addScreen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = watch(ref);
    final search = ref.watch(searchProvider(title));
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          search.isEmpty
              ? IconButton(
                  onPressed: () => _showFilter(context, ref),
                  icon: const Icon(Icons.filter_alt),
                )
              : IconButton(
                  onPressed: () =>
                      ref.read(searchProvider(title).notifier).set(''),
                  icon: const Icon(Icons.filter_none),
                ),
        ],
      ),
      body: AsyncView<List<T>>(
        value: items,
        onRetry: () => refresh(ref),
        builder: (all) {
          final visible = all
              .where(
                (e) => nameOf(e).toLowerCase().contains(search.toLowerCase()),
              )
              .toList();
          if (visible.isEmpty) {
            return EmptyMessage(
              search.isEmpty
                  ? 'No hay $noun para mostrar.'
                  : 'No hay $noun con ese criterio de búsqueda.',
            );
          }
          return RefreshIndicator(
            onRefresh: () async => refresh(ref),
            child: ListView(
              children: [
                for (final item in visible) itemBuilder(context, item),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => addScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _showFilter(BuildContext context, WidgetRef ref) async {
    var text = '';
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Filtrar $title'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(filterHint),
            const SizedBox(height: 10),
            TextField(
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Buscar',
                suffixIcon: Icon(Icons.search),
              ),
              onChanged: (value) => text = value,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, text),
            child: const Text('Filtrar'),
          ),
        ],
      ),
    );
    if (result != null && context.mounted) {
      ref.read(searchProvider(title).notifier).set(result);
    }
  }
}

class NameCard extends StatelessWidget {
  const NameCard({
    super.key,
    required this.name,
    this.detail,
    required this.screen,
  });

  final String name;
  final String? detail;
  final Widget Function() screen;

  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      title: Text(name, style: const TextStyle(fontSize: 20)),
      subtitle: detail == null ? null : Text(detail!),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => screen())),
    ),
  );
}
