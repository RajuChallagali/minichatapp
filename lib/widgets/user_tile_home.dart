import 'package:flutter/material.dart';

class UserTileHome extends StatelessWidget {
  final String name;
  final String time;

  const UserTileHome({
    super.key,
    required this.name,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    final initial = name[0];

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.deepPurple,
        child: Text(initial, style: const TextStyle(color: Colors.white)),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(time),
      
    );
  }
}
