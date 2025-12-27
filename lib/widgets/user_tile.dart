import 'package:flutter/material.dart';

class UserTile extends StatelessWidget {
  final String name;
  final String subtitle;
  final String time;
  final int unread;

  const UserTile({
    super.key,
    required this.name,
    required this.subtitle,
    required this.time,
    this.unread = 0,
  });

  @override
  Widget build(BuildContext context) {
    final initial = name[0];

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.green,
        child: Text(initial, style: const TextStyle(color: Colors.white)),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(time, style: const TextStyle(fontSize: 12)),
          if (unread > 0)
            Container(
              margin: const EdgeInsets.only(top: 4),
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
              child: Text(
                unread.toString(),
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            )
        ],
      ),
    );
  }
}
