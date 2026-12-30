import 'package:flutter/material.dart';
import 'package:flutter_chat_app_frontend/custom_ui/avatar_card.dart';
import 'package:flutter_chat_app_frontend/custom_ui/contact_card.dart';
import 'package:flutter_chat_app_frontend/models/chat_model.dart';

class CreateGroupScreen extends StatefulWidget {
  const CreateGroupScreen({super.key});

  @override
  State<CreateGroupScreen> createState() => _CreateGroupScreenState();
}

class _CreateGroupScreenState extends State<CreateGroupScreen> {
  final List<ChatModel> contacts = [
    ChatModel(name: 'addiscodr', status: 'A mobile developer'),
    ChatModel(name: 'Dev Stack', status: 'A fullstack developer'),
    ChatModel(name: 'Net Ninja', status: 'Tech Tutor on YT'),
  ];

  final List<ChatModel> groups = [];

  void toggleContact(ChatModel contact) {
    setState(() {
      if (contact.select) {
        groups.remove(contact);
        contact.select = false;
      } else {
        groups.add(contact);
        contact.select = true;
      }
    });
  }

  void removeContact(ChatModel contact) {
    setState(() {
      groups.remove(contact);
      contact.select = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'New Group',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            Text('Add participants', style: TextStyle(fontSize: 13)),
          ],
        ),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search))],
      ),
      body: Column(
        children: [
          if (groups.isNotEmpty) ...[
            SizedBox(
              height: 75,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: groups.length,
                itemBuilder: (context, index) {
                  final contact = groups[index];

                  return AvatarCard(
                    contact: contact,
                    onRemove: () => removeContact(contact),
                  );
                },
              ),
            ),
            const Divider(height: 1, thickness: 1),
          ],

          Expanded(
            child: ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                final contact = contacts[index];

                return InkWell(
                  onTap: () => toggleContact(contact),
                  child: ContactCard(contact: contact),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
