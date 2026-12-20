import 'package:flutter/material.dart';

/// Dialog whose buttons return their key; null when dismissed.
Future<String?> choose(
  BuildContext context, {
  required String title,
  required String message,
  required Map<String, String> actions,
}) => showDialog<String>(
  context: context,
  builder: (context) => AlertDialog(
    title: Text(title),
    content: Text(message),
    actions: [
      for (final MapEntry(:key, :value) in actions.entries)
        TextButton(
          onPressed: () => Navigator.pop(context, key),
          child: Text(value),
        ),
    ],
  ),
);

Future<void> showError(BuildContext context, String message) => choose(
  context,
  title: 'Error',
  message: message,
  actions: const {'ok': 'Aceptar'},
);

Future<bool> confirm(BuildContext context, String message) async =>
    await choose(
      context,
      title: 'Confirmación',
      message: message,
      actions: const {'no': 'No', 'yes': 'Sí'},
    ) ==
    'yes';
