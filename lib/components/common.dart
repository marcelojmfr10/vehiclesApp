import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vehicles_app/components/dialogs.dart';
import 'package:vehicles_app/components/loader_component.dart';
import 'package:vehicles_app/providers/form_provider.dart';
import 'package:vehicles_app/screens/take_picture_screen.dart';

export 'package:vehicles_app/components/dialogs.dart';

const primaryColor = Color(0xFF120E43);
const secondaryColor = Color(0xFFE03B8B);
const dangerColor = Color(0xFFB4161B);
const logoAsset = 'assets/vehicles_logo.jpg';

/// Runs a write through the form (busy overlay); shows the error if it fails.
Future<bool> runAction(
  BuildContext context,
  FormController form,
  Future<void> Function() action,
) async {
  final error = await form.run(action);
  if (error == null) return true;
  if (error.isNotEmpty && context.mounted) await showError(context, error);
  return false;
}

class ActionButton extends StatelessWidget {
  const ActionButton(
    this.label, {
    super.key,
    required this.onPressed,
    this.color = primaryColor,
    this.icon,
  });

  final String label;
  final VoidCallback onPressed;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final style = ElevatedButton.styleFrom(
      backgroundColor: color,
      foregroundColor: Colors.white,
    );
    return icon == null
        ? ElevatedButton(onPressed: onPressed, style: style, child: Text(label))
        : ElevatedButton.icon(
            onPressed: onPressed,
            style: style,
            icon: Icon(icon),
            label: Text(label),
          );
  }
}

class SaveDeleteButtons extends StatelessWidget {
  const SaveDeleteButtons({super.key, required this.onSave, this.onDelete});

  final VoidCallback onSave;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          Expanded(child: ActionButton('Guardar', onPressed: onSave)),
          if (onDelete != null) ...[
            const SizedBox(width: 20),
            Expanded(
              child: ActionButton(
                'Borrar',
                color: dangerColor,
                onPressed: onDelete!,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Text field bound to one value of a [FormController].
class FormTextField extends ConsumerWidget {
  const FormTextField({
    super.key,
    required this.formId,
    required this.field,
    required this.label,
    required this.hint,
    required this.icon,
    this.initial = '',
    this.keyboardType,
    this.lines = 1,
    this.enabled = true,
    this.autofocus = false,
  });

  final String formId;
  final String field;
  final String label;
  final String hint;
  final IconData icon;
  final String initial;
  final TextInputType? keyboardType;
  final int lines;
  final bool enabled;
  final bool autofocus;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final error = ref.watch(
      formControllerProvider(formId).select((f) => f.errors[field]),
    );
    return Padding(
      padding: const EdgeInsets.all(10),
      child: TextFormField(
        initialValue: initial,
        autofocus: autofocus,
        enabled: enabled,
        keyboardType: keyboardType,
        minLines: lines,
        maxLines: lines,
        decoration: InputDecoration(
          hintText: hint,
          labelText: label,
          errorText: error,
          suffixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        onChanged: (value) =>
            ref.read(formControllerProvider(formId).notifier).set(field, value),
      ),
    );
  }
}

/// Dropdown of catalog items; 0 means nothing selected.
class FormDropdown<T> extends ConsumerWidget {
  const FormDropdown({
    super.key,
    required this.formId,
    required this.field,
    required this.items,
    required this.idOf,
    required this.nameOf,
    required this.initial,
    required this.label,
    required this.placeholder,
    required this.loading,
  });

  final String formId;
  final String field;
  final AsyncValue<List<T>> items;
  final int Function(T) idOf;
  final String Function(T) nameOf;
  final int initial;
  final String label;
  final String placeholder;
  final String loading;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final form = ref.watch(formControllerProvider(formId));
    final list = items.value;
    if (list == null) {
      return Padding(
        padding: const EdgeInsets.all(10),
        child: Text(items.hasError ? '${items.error}' : loading),
      );
    }
    final selected = form.get<int>(field, initial);
    return Padding(
      padding: const EdgeInsets.all(10),
      child: DropdownButtonFormField<int>(
        initialValue: list.any((e) => idOf(e) == selected) ? selected : 0,
        isExpanded: true,
        items: [
          DropdownMenuItem(value: 0, child: Text(placeholder)),
          for (final item in list)
            DropdownMenuItem(value: idOf(item), child: Text(nameOf(item))),
        ],
        onChanged: (value) => ref
            .read(formControllerProvider(formId).notifier)
            .set(field, value ?? 0),
        decoration: InputDecoration(
          labelText: label,
          errorText: form.errors[field],
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}

/// Scrollable edit screen with busy overlay; cannot be left while saving.
class FormScaffold extends ConsumerWidget {
  const FormScaffold({
    super.key,
    required this.formId,
    required this.title,
    required this.children,
  });

  final String formId;
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final busy = ref.watch(
      formControllerProvider(formId).select((f) => f.busy),
    );
    return PopScope(
      canPop: !busy,
      child: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: Stack(
          children: [
            SingleChildScrollView(child: Column(children: children)),
            if (busy) ...[
              const ModalBarrier(dismissible: false, color: Colors.black12),
              const LoaderComponent(),
            ],
          ],
        ),
      ),
    );
  }
}

/// Loader, error with retry, or data.
class AsyncView<T> extends StatelessWidget {
  const AsyncView({
    super.key,
    required this.value,
    required this.onRetry,
    required this.builder,
  });

  final AsyncValue<T> value;
  final VoidCallback onRetry;
  final Widget Function(T) builder;

  @override
  Widget build(BuildContext context) {
    return value.when(
      skipLoadingOnReload: true,
      data: builder,
      loading: () => const LoaderComponent(),
      error: (error, _) => Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('$error', textAlign: TextAlign.center),
              const SizedBox(height: 10),
              ActionButton('Reintentar', onPressed: onRetry),
            ],
          ),
        ),
      ),
    );
  }
}

class EmptyMessage extends StatelessWidget {
  const EmptyMessage(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),
  );
}

class NetImage extends StatelessWidget {
  const NetImage(this.url, {super.key, required this.size, this.radius = 0});

  final String url;
  final double size;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: CachedNetworkImage(
        imageUrl: url,
        width: size,
        height: size,
        fit: BoxFit.cover,
        placeholder: (_, _) => Image.asset(
          logoAsset,
          width: size,
          height: size,
          fit: BoxFit.cover,
        ),
        errorWidget: (_, _, _) => const Icon(Icons.error),
      ),
    );
  }
}

/// Round button laid over a picture.
class RoundIcon extends StatelessWidget {
  const RoundIcon(this.icon, {super.key, required this.onTap, this.size = 40});

  final IconData icon;
  final VoidCallback onTap;
  final double size;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: ClipOval(
      child: Container(
        color: Colors.green[50],
        width: size,
        height: size,
        child: Icon(icon, size: size * 0.7, color: Colors.blue),
      ),
    ),
  );
}

class InfoRow extends StatelessWidget {
  const InfoRow(this.label, this.value, {super.key});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 5),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$label: ', style: const TextStyle(fontWeight: FontWeight.bold)),
        Expanded(child: Text(value, style: const TextStyle(fontSize: 14))),
      ],
    ),
  );
}

Future<XFile?> takePhoto(BuildContext context) => Navigator.push<XFile>(
  context,
  MaterialPageRoute(builder: (_) => const TakePictureScreen()),
);

Future<XFile?> pickPhoto() =>
    ImagePicker().pickImage(source: ImageSource.gallery);

/// Current picture with camera and gallery buttons; stores an XFile in the form.
class PhotoField extends ConsumerWidget {
  const PhotoField({super.key, required this.formId, this.url});

  static const field = 'photo';

  final String formId;
  final String? url;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photo = ref.watch(
      formControllerProvider(formId).select((f) => f.values[field] as XFile?),
    );
    final form = ref.read(formControllerProvider(formId).notifier);

    void use(XFile? image) {
      if (image != null && context.mounted) form.set(field, image);
    }

    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: SizedBox(
        width: 180,
        height: 170,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            if (photo != null)
              ClipOval(
                child: Image.file(
                  File(photo.path),
                  width: 160,
                  height: 160,
                  fit: BoxFit.cover,
                ),
              )
            else if (url != null)
              NetImage(url!, size: 160, radius: 80)
            else
              Image.asset(
                'assets/noimage.png',
                width: 160,
                height: 160,
                fit: BoxFit.cover,
              ),
            Positioned(
              bottom: 0,
              right: 0,
              child: RoundIcon(
                Icons.photo_camera,
                size: 60,
                onTap: () async => use(await takePhoto(context)),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              child: RoundIcon(
                Icons.image,
                size: 60,
                onTap: () async => use(await pickPhoto()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
