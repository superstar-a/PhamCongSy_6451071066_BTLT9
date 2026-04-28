import 'package:flutter/material.dart';
import '../controllers/task_controller.dart';

class AddTaskDialog extends StatelessWidget {
  final TaskController controller;

  const AddTaskDialog({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final textController = TextEditingController();

    return AlertDialog(
      title: const Text('Thêm công việc mới'),
      content: TextField(
        controller: textController,
        autofocus: true,
        decoration: const InputDecoration(hintText: 'Nhập tiêu đề công việc'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Hủy'),
        ),
        ElevatedButton(
          onPressed: () async {
            final title = textController.text.trim();
            if (title.isNotEmpty) {
              await controller.addTask(title);
              Navigator.pop(context);
            }
          },
          child: const Text('Lưu'),
        ),
      ],
    );
  }
}
