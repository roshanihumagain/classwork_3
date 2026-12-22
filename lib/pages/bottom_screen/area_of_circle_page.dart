import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatefulWidget {
  const AreaOfCirclePage({super.key});

  @override
  State<AreaOfCirclePage> createState() =>
      _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final TextEditingController radiusController =
      TextEditingController();

  double area = 0;
  String errorMessage = '';

  void calculateArea() {
    double? radius = double.tryParse(radiusController.text);

    if (radius == null || radius <= 0) {
      setState(() {
        errorMessage = 'Please enter a valid positive radius.';
        area = 0;
      });
      return;
    }

    setState(() {
      errorMessage = '';
      area = 3.14159 * radius * radius;
    });
  }

  @override
  void dispose() {
    radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: radiusController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter Radius',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: calculateArea,
              child: const Text('Calculate Area'),
            ),
            const SizedBox(height: 15),
            if (errorMessage.isNotEmpty)
              Text(
                errorMessage,
                style: const TextStyle(color: Colors.red),
              ),
            const SizedBox(height: 10),
            Text(
              'Area: ${area.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 22),
            ),
          ],
        ),
      ),
    );
  }
}
