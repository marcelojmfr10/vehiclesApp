import 'package:email_validator/email_validator.dart';

/// Each validator returns the error message, or null when the value is valid.
class Validators {
  static String? required(String value, String message) =>
      value.trim().isEmpty ? message : null;

  static double? parseMoney(String value) =>
      double.tryParse(value.trim().replaceAll(',', '.'));

  static String? money(String value) {
    final number = parseMoney(value);
    if (number == null) return 'Debes ingresar un valor numérico.';
    return number < 0 ? 'El valor no puede ser negativo.' : null;
  }

  static String? price(String value) {
    final number = parseMoney(value);
    return number == null || number <= 0
        ? 'Debes ingresar un precio mayor a 0.'
        : null;
  }

  static String? mileage(String value) {
    final number = int.tryParse(value.trim());
    return number == null || number <= 0
        ? 'Debes ingresar un kilometraje entero mayor a 0.'
        : null;
  }

  static String? model(String value) {
    final number = int.tryParse(value.trim());
    return number == null || number < 1900 || number > 3000
        ? 'El modelo debe ser un número entre 1900 y 3000.'
        : null;
  }

  static String? plaque(String value) =>
      RegExp('[a-zA-Z]{3}[0-9]{2}[a-zA-Z0-9]').hasMatch(value)
      ? null
      : 'El formato de la placa es incorrecto.';

  static String? email(String value) {
    if (value.isEmpty) return 'Debes ingresar un email.';
    return EmailValidator.validate(value)
        ? null
        : 'Debes ingresar un email válido.';
  }

  static String? password(String value) {
    if (value.isEmpty) return 'Debes ingresar tu contraseña.';
    return value.length < 6
        ? 'Debes ingresar una contraseña de al menos 6 carácteres.'
        : null;
  }
}
