import 'package:material_ui/material_ui.dart';

class StudentDetailsPage extends StatelessWidget {
  new({super.key});

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _addressController = TextEditingController();
  final _students =
      ValueNotifier<List<({String name, int age, String address})>>([]);

  void _addStudent() {
    if (!_formKey.currentState!.validate()) return;
    _students.value = [
      ..._students.value,
      (
        name: _nameController.text.trim(),
        age: int.parse(_ageController.text),
        address: _addressController.text.trim(),
      ),
    ];
    _nameController.clear();
    _ageController.clear();
    _addressController.clear();
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    bool isNumber = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) return 'Enter $label';
          if (isNumber && int.tryParse(value) == null) {
            return 'Enter a whole number';
          }
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Details'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Form(
            key: _formKey,
            child: Column(
              children: [
                _field(_nameController, 'Name'),
                _field(_ageController, 'Age', isNumber: true),
                const TextField(decoration: InputDecoration(labelText: 'Test')),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: _addStudent,
            child: const Text('Add student'),
          ),
          ValueListenableBuilder(
            valueListenable: _students,
            builder: (context, students, _) => Column(
              children: [
                for (final (index, student) in students.indexed)
                  Card(
                    child: ListTile(
                      title: Text(student.name),
                      subtitle: Text('Age: ${student.age}, ${student.address}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          _students.value = [...students]..removeAt(index);
                        },
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
