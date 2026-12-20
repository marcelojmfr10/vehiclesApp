import 'package:flutter/material.dart';
import 'package:vehicles_app/components/loader_component.dart';

class WaitScreen extends StatelessWidget {
  const WaitScreen({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(body: LoaderComponent());
}
