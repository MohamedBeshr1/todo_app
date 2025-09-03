

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:task_nti1/features/Auth/views/home_view.dart';
import 'package:task_nti1/firebase_options.dart';

void main()  async{
  WidgetsFlutterBinding.ensureInitialized();
   await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(Todo());
}

class Todo extends StatelessWidget {
  const Todo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeView(),
    );
  }}