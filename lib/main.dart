import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:student_information_task/firebase_options.dart';
import 'package:student_information_task/student_info.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudentInfo(),
    );
  }
}

