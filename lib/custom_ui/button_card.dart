

import 'package:flutter/material.dart';


class ButtonCard extends StatelessWidget {
  final String name;
  final IconData? icon;
  const ButtonCard({super.key, this.name = '', this.icon});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: const Color(0xFF128C7E),
        radius: 23,
        child: Icon(icon, size: 26, color: Colors.white),
      ),
      title: Text(
        name,
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
      ),
    );
  }
}
