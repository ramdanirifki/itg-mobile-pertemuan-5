import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  final String name;
  final String role;
  final int level;
  
  const HeaderWidget({
    super.key,
    required this.name,
    required this.role,
    required this.level,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, Colors.grey, Colors.blueGrey],
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundImage: NetworkImage(
                  "https://picsum.photos/seed/picsum/200/300",
                ),
              ),
              Positioned(
                right: 9,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.blueGrey,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Container(
                    child: Text(
                      "Level $level",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: .bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  name,
                  style: TextStyle(fontWeight: .bold, fontSize: 20, color: const Color.fromARGB(221, 46, 46, 46)),
                ),
                Text(role, style: TextStyle(fontSize: 12, color: const Color.fromARGB(221, 73, 73, 73),)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
