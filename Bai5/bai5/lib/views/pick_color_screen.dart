import 'package:flutter/material.dart';

class PickColorScreen extends StatelessWidget {
  const PickColorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Danh sách các màu gợi ý
    final List<Map<String, dynamic>> colors = [
      {'name': 'Red', 'color': Colors.red},
      {'name': 'Blue', 'color': Colors.blue},
      {'name': 'Green', 'color': Colors.green},
      {'name': 'Amber', 'color': Colors.amber},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Pick a Color")),
      body: ListView.builder(
        itemCount: colors.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(backgroundColor: colors[index]['color']),
            title: Text(colors[index]['name']),
            onTap: () {
              // TRẢ DỮ LIỆU VỀ: Đóng màn hình và gửi kèm màu đã chọn
              Navigator.pop(context, colors[index]['color']);
            },
          );
        },
      ),
    );
  }
}