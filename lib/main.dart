import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:my_flutter_project/auth/auth.dart';
import 'package:my_flutter_project/auth/login_or_register.dart';
import 'package:my_flutter_project/pages/home_page.dart';
import 'package:my_flutter_project/pages/login_page.dart';
import 'package:my_flutter_project/pages/profile_page.dart';
import 'package:my_flutter_project/pages/register_page.dart';
import 'package:my_flutter_project/pages/subject_creation_page.dart';
import 'package:my_flutter_project/pages/subject_details.dart';
import 'package:my_flutter_project/pages/subjects_page.dart';
import 'package:my_flutter_project/pages/users_page.dart';
import 'package:my_flutter_project/theme/dark_mode.dart';
import 'package:my_flutter_project/theme/light_mode.dart';

import 'firebase_options.dart';

void main() async{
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
      theme:lightMode,
      darkTheme: darkMode,
      home: AuthPage(),
      routes: {
        '/login_register_page':(context)=>const LoginOrRegister(),
        '/home_page':(context)=> HomePage(),
        '/profile_page':(context)=> ProfilePage(),
        '/users_page':(context)=>const UsersPage(),
        '/subject_creation_page':(context)=>SubjectCreationPage(),
        '/subject_details':(context)=>SubjectDetails(),
      },
    );
  }
}
