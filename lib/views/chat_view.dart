import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:minichatapp/widgets/user_tile_home.dart';
import '../controllers/chat_controller.dart';
import '../widgets/message_bubble.dart';

class ChatView extends StatelessWidget {
  final c = Get.put(ChatController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(),
        title: UserTileHome(name: 'Alice Johnson', time: 'Online'),
      ),
      body: Obx(() => ListView.builder(
        padding: const EdgeInsets.only(bottom: 20),
        itemCount: c.messages.length,
        itemBuilder: (_, i) {
          final msg = c.messages[i];
          return MessageBubble(
            text: msg['body'],
            isMe: i.isEven,
          );
        },
      )),
    );
  }
}
