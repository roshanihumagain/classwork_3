
// import 'package:material_ui/material_ui.dart';

// class SimpleInterestPage extends StatefulWidget {
//   const SimpleInterestPage({super.key});

//   @override
//   State<SimpleInterestPage> createState() =>
//       _SimpleInterestPageState();
// }

// class _SimpleInterestPageState extends State<SimpleInterestPage> {
//   final TextEditingController principalController =
//       TextEditingController();

//   final TextEditingController rateController =
//       TextEditingController();

//   final TextEditingController timeController =
//       TextEditingController();

//   double interest = 0;

//   void calculateInterest() {
//     double? p = double.tryParse(principalController.text);
//     double? r = double.tryParse(rateController.text);
//     double? t = double.tryParse(timeController.text);

//     if (p == null || r == null || t == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please enter all values'),
//         ),
//       );
//       return;
//     }

//     setState(() {
//       interest = (p * r * t) / 100;
//     });
//   }

//   @override
//   void dispose() {
//     principalController.dispose();
//     rateController.dispose();
//     timeController.dispose();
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
//               controller: principalController,
//               keyboardType: TextInputType.number,
//               decoration: const InputDecoration(
//                 labelText: 'Principal Amount',
//                 border: OutlineInputBorder(),
//               ),
//             ),

//             const SizedBox(height: 15),

//             TextField(
//               controller: rateController,
//               keyboardType: TextInputType.number,
//               decoration: const InputDecoration(
//                 labelText: 'Rate (%)',
//                 border: OutlineInputBorder(),
//               ),
//             ),

//             const SizedBox(height: 15),

//             TextField(
//               controller: timeController,
//               keyboardType: TextInputType.number,
//               decoration: const InputDecoration(
//                 labelText: 'Time (Years)',
//                 border: OutlineInputBorder(),
//               ),
//             ),

//             const SizedBox(height: 20),

//             ElevatedButton(
//               onPressed: calculateInterest,
//               child: const Text('Calculate Interest'),
//             ),

//             const SizedBox(height: 20),

//             Text(
//               'Simple Interest: ${interest.toStringAsFixed(2)}',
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
