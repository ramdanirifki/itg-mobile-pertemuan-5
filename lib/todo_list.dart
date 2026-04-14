import 'package:flutter/material.dart';

class TodoList extends StatelessWidget {
  final IconData icon;
  final String title;
  final String reward;

  const TodoList({
    super.key,
    required this.icon,
    required this.title,
    required this.reward,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.withAlpha(14),
          borderRadius: BorderRadius.circular(12),
          border: .all(color: Colors.black.withAlpha(20)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.purpleAccent.withAlpha(12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.purpleAccent),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(title, style: TextStyle(fontWeight: .bold)),
                    SizedBox(height: 2),
                    Text("Reward: $reward"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
