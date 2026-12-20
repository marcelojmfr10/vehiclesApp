import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vehicles_app/helpers/api_helper.dart';

part 'form_provider.g.dart';

/// Edited values (only what the user changed), errors and saving flag.
class FormData {
  const FormData({
    this.values = const {},
    this.errors = const {},
    this.busy = false,
  });

  final Map<String, Object?> values;
  final Map<String, String?> errors;
  final bool busy;

  FormData copyWith({
    Map<String, Object?>? values,
    Map<String, String?>? errors,
    bool? busy,
  }) => FormData(
    values: values ?? this.values,
    errors: errors ?? this.errors,
    busy: busy ?? this.busy,
  );

  /// The edited value of [field], or [initial] when untouched.
  T get<T>(String field, T initial) =>
      values.containsKey(field) ? values[field] as T : initial;
}

@riverpod
class FormController extends _$FormController {
  @override
  FormData build(String formId) => const FormData();

  void set(String field, Object? value) =>
      state = state.copyWith(values: {...state.values, field: value});

  bool validate(Map<String, String?> errors) {
    state = state.copyWith(errors: errors);
    return errors.values.every((error) => error == null);
  }

  /// Runs [action] once at a time. Returns null on success, the error message, or '' if already running.
  Future<String?> run(Future<void> Function() action) async {
    if (state.busy) return '';
    final link = ref.keepAlive();
    state = state.copyWith(busy: true);
    try {
      await action();
      return null;
    } on ApiException catch (e) {
      return e.message;
    } catch (e) {
      return 'Ocurrió un error inesperado: $e';
    } finally {
      state = state.copyWith(busy: false);
      link.close();
    }
  }
}
