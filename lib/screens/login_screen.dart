import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vehicles_app/components/common.dart';
import 'package:vehicles_app/components/loader_component.dart';
import 'package:vehicles_app/helpers/validators.dart';
import 'package:vehicles_app/providers/auth_provider.dart';
import 'package:vehicles_app/providers/form_provider.dart';

/// On success the session changes and MyApp shows the home screen.
class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  static const _formId = 'login';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(formControllerProvider(_formId));
    final form = ref.read(formControllerProvider(_formId).notifier);
    final showPassword = data.get('showPassword', false);
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(10));
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 40),
                Image.asset(logoAsset, width: 300, fit: BoxFit.fill),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: TextFormField(
                    autofocus: true,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: 'Ingresa tu email',
                      labelText: 'Email',
                      errorText: data.errors['email'],
                      prefixIcon: const Icon(Icons.alternate_email),
                      suffixIcon: const Icon(Icons.email),
                      border: border,
                    ),
                    onChanged: (value) => form.set('email', value),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: TextFormField(
                    obscureText: !showPassword,
                    decoration: InputDecoration(
                      hintText: 'Ingresa tu contraseña',
                      labelText: 'Contraseña',
                      errorText: data.errors['password'],
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(
                          showPassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () =>
                            form.set('showPassword', !showPassword),
                      ),
                      border: border,
                    ),
                    onChanged: (value) => form.set('password', value),
                  ),
                ),
                CheckboxListTile(
                  title: const Text('Recordarme'),
                  value: data.get('remember', true),
                  onChanged: (value) => form.set('remember', value ?? false),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: SizedBox(
                    width: double.infinity,
                    child: ActionButton(
                      'Iniciar Sesión',
                      onPressed: () => _login(context, ref),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (data.busy) const LoaderComponent(),
        ],
      ),
    );
  }

  Future<void> _login(BuildContext context, WidgetRef ref) async {
    final form = ref.read(formControllerProvider(_formId).notifier);
    final data = ref.read(formControllerProvider(_formId));
    final email = data.get('email', '').trim();
    final password = data.get('password', '');
    form.set('showPassword', false);
    if (!form.validate({
      'email': Validators.email(email),
      'password': Validators.password(password),
    })) {
      return;
    }
    await runAction(
      context,
      form,
      () => ref
          .read(authProvider.notifier)
          .login(email, password, data.get('remember', true)),
    );
  }
}
