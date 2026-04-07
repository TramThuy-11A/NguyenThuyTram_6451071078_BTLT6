import 'package:flutter/material.dart';
import '../utils/app_routes.dart';
import '../widgets/custom_text_field.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  void _navigateToProfile() {
    // Kiểm tra xem Form có hợp lệ không (TextField không trống)
    if (_formKey.currentState!.validate()) {
      Navigator.pushNamed(
        context,
        AppRoutes.profile,
        arguments: _nameController.text, // Truyền tên đi làm argument
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nhập thông tin")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomTextField(
                controller: _nameController,
                label: "Nhập tên người dùng",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Vui lòng không để trống tên!";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _navigateToProfile,
                child: const Text("Go to Profile"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}