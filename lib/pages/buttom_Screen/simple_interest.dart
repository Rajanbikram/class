import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatelessWidget {
  new({super.key});

  final _principalController = TextEditingController();
  final _rateController = TextEditingController();
  final _timeController = TextEditingController();
  final _result = ValueNotifier<String>('');

  void _calculate() {
    final p = double.tryParse(_principalController.text);
    final r = double.tryParse(_rateController.text);
    final t = double.tryParse(_timeController.text);
    if (p == null || r == null || t == null) {
      _result.value = 'Enter valid values in all fields';
    } else {
      final interest = p * r * t / 100;
      _result.value =
          'Interest: ${interest.toStringAsFixed(2)}\n'
          'Total amount: ${(p + interest).toStringAsFixed(2)}';
    }
  }

  Widget _numberField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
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
      appBar: AppBar(title: const Text('Simple Interest'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _numberField(_principalController, 'Principal'),
          _numberField(_rateController, 'Rate (% per year)'),
          _numberField(_timeController, 'Time (years)'),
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