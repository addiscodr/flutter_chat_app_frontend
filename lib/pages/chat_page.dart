import 'package:flutter/material.dart';
import 'package:flutter_chat_app_frontend/custom_ui/custom_card.dart';
import 'package:flutter_chat_app_frontend/models/chat_model.dart';
import 'package:flutter_chat_app_frontend/screens/select_contact_screen.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  List<ChatModel> chats = [
    ChatModel(
      name: "Addiscodr",
      icon: "person.svg",
      currentMessage: "Hey everyone!",
      isGroup: false,
      time: "04:00",
    ),
    ChatModel(
      name: "Dev Stack",
      icon: "person.svg",
      currentMessage: "Hi Dev Stack",
      isGroup: false,
      time: "04:03",
    ),
    ChatModel(
      name: "Dev Server Chat",
      icon: "group.svg",
      currentMessage: "Hi everyone on this group!",
      isGroup: true,
      time: "06:10",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SelectContactScreen()),
          );
        },
        shape: CircleBorder(),
        backgroundColor: const Color(0xFF128C7E),
        foregroundColor: Colors.white,
        child: const Icon(Icons.chat),
      ),
      body: ListView.builder(
        itemCount: chats.length,
        itemBuilder: (context, index) => CustomCard(chatModel: chats[index]),
      ),
    );
  }
}
