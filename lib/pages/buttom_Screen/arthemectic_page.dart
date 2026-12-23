import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatelessWidget {
  new({super.key});

  final _firstController = TextEditingController();
  final _secondController = TextEditingController();
  final _result = ValueNotifier<String>('');

  void _calculate(String operator) {
    final a = double.tryParse(_firstController.text);
    final b = double.tryParse(_secondController.text);
    if (a == null || b == null) {
      _result.value = 'Enter two valid numbers';
    } else if (operator == '/' && b == 0) {
      _result.value = 'Cannot divide by zero';
    } else {
      final value = switch (operator) {
        '+' => a + b,
        '-' => a - b,
        '*' => a * b,
        _ => a / b,
      };
      _result.value = 'Result: ${value.toStringAsFixed(2)}';
    }
  }

  Widget _numberField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(
          decimal: true,
          signed: true,
        ),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arithmetic'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _numberField(_firstController, 'First number'),
          _numberField(_secondController, 'Second number'),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (final operator in ['+', '-', '*', '/'])
                ElevatedButton(
                  onPressed: () => _calculate(operator),
                  child: Text(operator),
                ),
            ],
          ),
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