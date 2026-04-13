import 'package:flutter/material.dart';
import 'pick_color_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Màu mặc định ban đầu là màu xám
  Color selectedColor = Colors.grey;

  // Hàm để mở màn hình chọn màu và đợi kết quả trả về
  Future<void> _pickColor(BuildContext context) async {
    // Lệnh await sẽ dừng tại đây cho đến khi PickColorScreen đóng lại
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PickColorScreen()),
    );

    // Nếu kết quả trả về là một màu (không phải null), cập nhật giao diện
    if (result != null && result is Color) {
      setState(() {
        selectedColor = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Screen")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Hiển thị Box màu hiện tại
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: selectedColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.black12),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => _pickColor(context),
              child: const Text("Pick Color"),
            ),
          ],
        ),
      ),
    );
  }
}