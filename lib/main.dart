import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

import 'package:untitled/components/login.dart';
import 'package:untitled/provider/staffProvider.dart';
import 'addData.dart';
import 'components/admin/home.dart';
import 'components/parent/home.dart';
import 'components/staff/home.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
      MyApp()

  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

      return MaterialApp(
        home:LoginPage(),
      );


  }
}
