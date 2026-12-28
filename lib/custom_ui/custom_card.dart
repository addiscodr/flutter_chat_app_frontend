import 'package:flutter/material.dart';
import 'package:flutter_chat_app_frontend/models/chat_model.dart';
import 'package:flutter_chat_app_frontend/screens/individual_screen.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomCard extends StatelessWidget {
  final ChatModel? chatModel;
  const CustomCard({super.key, this.chatModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => IndividualScreen(chatModel: chatModel),
          ),
        );
      },
      child: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF128C7E),
              radius: 30,
              child: SvgPicture.asset(
                chatModel!.isGroup
                    ? "assets/images/group.svg"
                    : "assets/images/person.svg",
                width: 37,
                height: 37,                 
                // ignore: deprecated_member_use
                color: Colors.white,
              ),
            ),
            title: Text(
              chatModel!.name,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            subtitle: Row(
              children: [
                Icon(Icons.done),
                const SizedBox(width: 3),
                Text(chatModel!.currentMessage, style: TextStyle(fontSize: 13)),
              ],
            ),
            trailing: Text(chatModel!.time),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20, left: 80),
            child: Divider(thickness: 1),
          ),
        ],
      ),
    );
  }
}
