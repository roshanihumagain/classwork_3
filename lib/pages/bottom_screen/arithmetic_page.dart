
// import 'package:material_ui/material_ui.dart';

// class ArithmeticPage extends StatefulWidget {
//   const ArithmeticPage({super.key});

//   @override
//   State<ArithmeticPage> createState() =>
//       _ArithmeticPageState();
// }

// class _ArithmeticPageState extends State<ArithmeticPage> {
//   final TextEditingController firstController =
//       TextEditingController();

//   final TextEditingController secondController =
//       TextEditingController();

//   String operation = 'Addition';
//   String result = '';

//   void calculate() {
//     double? num1 = double.tryParse(firstController.text);
//     double? num2 = double.tryParse(secondController.text);

//     if (num1 == null || num2 == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please enter both numbers'),
//         ),
//       );
//       return;
//     }

//     if (operation == 'Division' && num2 == 0) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Cannot divide by zero'),
//         ),
//       );
//       return;
//     }

//     double answer = 0;

//     switch (operation) {
//       case 'Addition':
//         answer = num1 + num2;
//         break;

//       case 'Subtraction':
//         answer = num1 - num2;
//         break;

//       case 'Multiplication':
//         answer = num1 * num2;
//         break;

//       case 'Division':
//         answer = num1 / num2;
//         break;
//     }

//     setState(() {
//       result = answer.toString();
//     });
//   }

//   @override
//   void dispose() {
//     firstController.dispose();
//     secondController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox.expand(
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             TextField(
//               controller: firstController,
//               keyboardType: TextInputType.number,
//               decoration: const InputDecoration(
//                 labelText: 'First Number',
//                 border: OutlineInputBorder(),
//               ),
//             ),

//             const SizedBox(height: 15),

//             TextField(
//               controller: secondController,
//               keyboardType: TextInputType.number,
//               decoration: const InputDecoration(
//                 labelText: 'Second Number',
//                 border: OutlineInputBorder(),
//               ),
//             ),

//             const SizedBox(height: 15),

//             DropdownButtonFormField<String>(
//               value: operation,
//               decoration: const InputDecoration(
//                 labelText: 'Select Operation',
//                 border: OutlineInputBorder(),
//               ),
//               items: [
//                 'Addition',
//                 'Subtraction',
//                 'Multiplication',
//                 'Division',
//               ].map((String value) {
//                 return DropdownMenuItem<String>(
//                   value: value,
//                   child: Text(value),
//                 );
//               }).toList(),
//               onChanged: (value) {
//                 setState(() {
//                   operation = value!;
//                 });
//               },
//             ),

//             const SizedBox(height: 20),

//             ElevatedButton(
//               onPressed: calculate,
//               child: const Text('Calculate'),
//             ),

//             const SizedBox(height: 20),

//             Text(
//               'Result: $result',
//               style: const TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
