import 'package:bibar/screens/welcome_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Bibar",
      home: WelcomeScreen(),
    ),
  );
}
