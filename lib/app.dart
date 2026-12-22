import 'package:classwork_3/pages/bottom_screen/dashboard_page.dart';
import 'package:material_ui/material_ui.dart';
 

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Classwork 3',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const DashboardPage(),
    );
  }
}
