import 'package:flutter/material.dart';

class FormScreen extends StatelessWidget {
  const FormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Registration Form')),
      body: const Center(
        child: Text('User registration form goes here.'),
      ),
    );
  }
}
