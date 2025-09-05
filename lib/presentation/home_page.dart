import 'package:flutter/material.dart';
import '../models/user_model.dart';

class HomePage extends StatelessWidget {
  final User user;

  const HomePage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Welcome ${user.username}")),
      body: Center(
        child: Text(
          "Hello, ${user.name}!\nYour email: ${user.email}",
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
