import 'package:flutter/material.dart';
import 'package:task_nti1/features/Auth/views/View_tasks.dart';

void main() {
  runApp(Todo());
}

class Todo extends StatelessWidget {
  const Todo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:ViewTasks(),
);
}
}