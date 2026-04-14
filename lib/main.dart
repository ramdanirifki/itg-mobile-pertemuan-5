import 'package:flutter/material.dart';
import 'package:pertemuan_3/chip_widget.dart';
import 'package:pertemuan_3/header_widget.dart';
import 'package:pertemuan_3/todo_list.dart';

void main() {
  runApp(MaterialApp(home: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Adventure Guild",
          style: TextStyle(
            color: const Color.fromARGB(221, 22, 22, 22),
            fontWeight: .bold,
          ),
        ),
        backgroundColor: Colors.grey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            HeaderWidget(name: "Qwerty", role: "Penjajah", level: 0),
            SizedBox(height: 8),
            Row(
              spacing: 8,
              children: [
                ChipWidget(
                  icon: Icons.favorite,
                  color: Colors.red,
                  label: "HP: ",
                  value: "90",
                  borderColor: Colors.red,
                  backgroundColor: Colors.red.withAlpha(30),
                ),
                ChipWidget(
                  icon: Icons.auto_awesome,
                  color: Colors.blue,
                  label: "MP: ",
                  value: "120",
                  borderColor: Colors.blue,
                  backgroundColor: Colors.blue.withAlpha(30),
                ),
                ChipWidget(
                  icon: Icons.paid,
                  color: Colors.green,
                  label: "Gold: ",
                  value: "140",
                  borderColor: Colors.green,
                  backgroundColor: Colors.green.withAlpha(30),
                ),
              ],
            ),
            SizedBox(height: 8),
            Row(),
            SizedBox(height: 8),
            Text(
              "Today's Quests",
              style: TextStyle(
                fontWeight: .bold,
                fontSize: 20,
                color: const Color.fromARGB(221, 46, 46, 46),
              ),
            ),
            SizedBox(height: 8),
            TodoList(icon: Icons.task_alt, title: "Kalahkan 3 Bahlil", reward: "20+ MBG",),
            SizedBox(height: 8),
            TodoList(icon: Icons.radio_button_unchecked, title: "Ngepet di Kuburan Jam 12 Malam", reward: "1x Teleport ke Alam Gaib",),
            SizedBox(height: 8),
            TodoList(icon: Icons.radio_button_unchecked, title: "Ngajarin Kucing Ngoding", reward: "VS Code Premium",),
          ],
        ),
      ),
    );
  }
}
