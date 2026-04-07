import 'package:flutter/material.dart';
import 'settings_screen.dart'; // Phải import trực tiếp file muốn chuyển đến
import '../widgets/nav_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Trang chủ")),
      body: Center(
        child: NavButton(
          label: "Go to Settings",
          onPressed: () {
            // Điều hướng không dùng tên (Anonymous Route)
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SettingsScreen()),
            );
          },
        ),
      ),
    );
  }
}