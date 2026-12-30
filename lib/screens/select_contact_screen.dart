import 'package:flutter/material.dart';
import 'package:flutter_chat_app_frontend/custom_ui/button_card.dart';
import 'package:flutter_chat_app_frontend/custom_ui/contact_card.dart';
import 'package:flutter_chat_app_frontend/models/chat_model.dart';
import 'package:flutter_chat_app_frontend/screens/create_group_screen.dart';


class SelectContactScreen extends StatefulWidget {
  const SelectContactScreen({super.key});

  @override
  State<SelectContactScreen> createState() => _SelectContactScreenState();
}

class _SelectContactScreenState extends State<SelectContactScreen> {
  List<ChatModel> contacts = [
    ChatModel(name: 'addiscodr', status: 'A mobile developer'),
    ChatModel(name: 'Dev Stack', status: 'A fullstack developer'),
    ChatModel(name: 'Net Ninja', status: 'Tech Tutor on YT'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back_ios_new, size: 24),
        ),
        title: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select contact',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            Text('256 contacts', style: TextStyle(fontSize: 13)),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search), iconSize: 26),
          PopupMenuButton<String>(
            onSelected: (value) {},
            itemBuilder: (BuildContext context) {
              return [
                PopupMenuItem(
                  value: 'Invite a friend',
                  child: Text('Invite a friend'),
                ),
                PopupMenuItem(value: 'Contacts', child: Text('Contacts')),
                PopupMenuItem(value: 'Refresh', child: Text('Refresh')),
                PopupMenuItem(value: 'Help', child: Text('Help')),
              ];
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: contacts.length + 2,
        itemBuilder: (context, index) {
          if (index == 0) {
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CreateGroupScreen()),
                );
              },
              child: ButtonCard(icon: Icons.group, name: 'New group'),
            );
          } else if (index == 1) {
            return ButtonCard(icon: Icons.person_add_alt, name: 'New contact');
          }

          return ContactCard(contact: contacts[index - 2]);
        },
      ),
    );
  }
}
