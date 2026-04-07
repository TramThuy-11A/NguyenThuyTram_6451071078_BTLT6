import 'package:flutter/material.dart';
import '../utils/app_routes.dart';
import '../widgets/custom_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Trang Chủ")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Chào mừng đến với App Công ty"),
            const SizedBox(height: 20),
            CustomButton(
              text: "Go to About",
              onPressed: () {
                
                Navigator.pushNamed(context, AppRoutes.about);
              },
            ),
          ],
        ),
      ),
    );
  }
}