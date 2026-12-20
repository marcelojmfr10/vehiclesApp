import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vehicles_app/providers/auth_provider.dart';
import 'package:vehicles_app/screens/home_screen.dart';
import 'package:vehicles_app/screens/login_screen.dart';
import 'package:vehicles_app/screens/wait_screen.dart';

void main() => runApp(
  // No automatic retries: errors are shown with a "Reintentar" button.
  ProviderScope(retry: (_, _) => null, child: const MyApp()),
);

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Vehicles App',
      theme: ThemeData(useMaterial3: false, primarySwatch: Colors.blue),
      home: auth.isLoading && !auth.hasValue
          ? const WaitScreen()
          : auth.value == null
          ? const LoginScreen()
          : const HomeScreen(),
    );
  }
}
