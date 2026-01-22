import 'package:flutter/material.dart';

class AddPage extends StatelessWidget {
  final bool isDark;
  final controller = TextEditingController();

  AddPage({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Новая задача')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: 'Введите свою задчу',
                filled: true,
                
                fillColor: isDark ? const Color.fromARGB(26, 43, 36, 36) : Colors.grey[200],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 248, 10, 216)),
                onPressed: () => Navigator.pop(context, controller.text),
                child: const Text('Сохранить', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}