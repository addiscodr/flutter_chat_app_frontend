import 'package:flutter/material.dart';
import 'package:flutter_chat_app_frontend/models/chat_model.dart';
import 'package:flutter_svg/svg.dart';

class ContactCard extends StatelessWidget {
  final ChatModel contact;

  const ContactCard({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SizedBox(
        height: 53,
        width: 50,
        child: Stack(
          children: [
            CircleAvatar(
              backgroundColor: const Color.fromARGB(255, 131, 177, 171),
              radius: 23,
              child: SvgPicture.asset(
                'assets/images/person.svg',
                colorFilter: const ColorFilter.mode(
                  Colors.white,
                  BlendMode.srcIn,
                ),
                height: 30,
                width: 30,
              ),
            ),
            if (contact.select)
              const Positioned(
                bottom: 4,
                right: 5,
                child: CircleAvatar(
                  radius: 11,
                  backgroundColor: Colors.teal,
                  child: Icon(Icons.check, color: Colors.white, size: 18),
                ),
              ),
          ],
        ),
      ),
      title: Text(
        contact.name,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(contact.status, style: const TextStyle(fontSize: 13)),
    );
  }
}
