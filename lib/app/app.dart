import 'package:flutter/material.dart';

/// Root widget of the Foco app.
///
/// T02 keeps this minimal on purpose: theme, router and the data layer are
/// wired in later tasks (T03–T06). The identity/tokens land in T05.
class FocoApp extends StatelessWidget {
  const FocoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Foco',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: _seed),
      home: const _Scaffold(),
    );
  }
}

const Color _seed = Color(0xFFB4451E);

class _Scaffold extends StatelessWidget {
  const _Scaffold();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Foco')),
      body: const Center(child: Text('Foco')),
    );
  }
}
