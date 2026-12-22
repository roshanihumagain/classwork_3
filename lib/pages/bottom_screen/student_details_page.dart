
// import 'package:material_ui/material_ui.dart';

// class StudentsDetailsPage extends StatefulWidget {
//   const StudentsDetailsPage({super.key});

//   @override
//   State<StudentsDetailsPage> createState() =>
//       _StudentsDetailsPageState();
// }

// class _StudentsDetailsPageState
//     extends State<StudentsDetailsPage> {

//   final TextEditingController firstNameController =
//       TextEditingController();

//   final TextEditingController lastNameController =
//       TextEditingController();

//   String gender = 'Male';
//   String department = 'IT';

//   String studentDetails = '';

//   void displayDetails() {
//     if (firstNameController.text.isEmpty ||
//         lastNameController.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please enter student name'),
//         ),
//       );
//       return;
//     }

//     setState(() {
//       studentDetails =
//           'First Name: ${firstNameController.text}\n'
//           'Last Name: ${lastNameController.text}\n'
//           'Gender: $gender\n'
//           'Department: $department';
//     });
//   }

//   @override
//   void dispose() {
//     firstNameController.dispose();
//     lastNameController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox.expand(
//       child: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             TextField(
//               controller: firstNameController,
//               decoration: const InputDecoration(
//                 labelText: 'First Name',
//                 border: OutlineInputBorder(),
//               ),
//             ),

//             const SizedBox(height: 15),

//             TextField(
//               controller: lastNameController,
//               decoration: const InputDecoration(
//                 labelText: 'Last Name',
//                 border: OutlineInputBorder(),
//               ),
//             ),

//             const SizedBox(height: 15),

//             const Text(
//               'Gender',
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),

//             RadioListTile<String>(
//               title: const Text('Male'),
//               value: 'Male',
//               groupValue: gender,
//               onChanged: (value) {
//                 setState(() {
//                   gender = value!;
//                 });
//               },
//             ),

//             RadioListTile<String>(
//               title: const Text('Female'),
//               value: 'Female',
//               groupValue: gender,
//               onChanged: (value) {
//                 setState(() {
//                   gender = value!;
//                 });
//               },
//             ),

//             const SizedBox(height: 10),

//             DropdownButtonFormField<String>(
//               value: department,
//               decoration: const InputDecoration(
//                 labelText: 'Department',
//                 border: OutlineInputBorder(),
//               ),
//               items: ['IT', 'Sales', 'Finance'].map((value) {
//                 return DropdownMenuItem<String>(
//                   value: value,
//                   child: Text(value),
//                 );
//               }).toList(),
//               onChanged: (value) {
//                 setState(() {
//                   department = value!;
//                 });
//               },
//             ),

//             const SizedBox(height: 20),

//             Center(
//               child: ElevatedButton(
//                 onPressed: displayDetails,
//                 child: const Text('Display Details'),
//               ),
//             ),

//             const SizedBox(height: 20),

//             if (studentDetails.isNotEmpty)
//               Card(
//                 child: Padding(
//                   padding: const EdgeInsets.all(16),
//                   child: Text(
//                     studentDetails,
//                     style: const TextStyle(
//                       fontSize: 17,
//                       height: 1.8,
//                     ),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
