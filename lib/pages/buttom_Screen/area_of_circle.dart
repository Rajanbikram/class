import 'dart:math';

import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatelessWidget {
  new({super.key});

  final _radiusController = TextEditingController();
  final _result = ValueNotifier<String>('');

  void _calculate() {
    final radius = double.tryParse(_radiusController.text);
    _result.value = radius == null || radius < 0
          ? 'Enter a valid radius'
          : 'Area: ${(pi * radius * radius).toStringAsFixed(2)}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Area of Circle'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _radiusController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: 'Radius',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: _calculate, child: const Text('Calculate')),
          const SizedBox(height: 16),
          ValueListenableBuilder<String>(
            valueListenable: _result,
            builder: (context, result, _) =>
                Text(result, style: const TextStyle(fontSize: 20)),
          ),
        ],
      ),
    );
  }
}