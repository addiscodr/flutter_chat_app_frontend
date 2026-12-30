import 'package:flutter/material.dart';
import 'package:flutter_chat_app_frontend/models/chat_model.dart';
import 'package:flutter_svg/svg.dart';

class AvatarCard extends StatelessWidget {
  final ChatModel contact;
  final VoidCallback onRemove;

  const AvatarCard({super.key, required this.contact, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 6),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Stack(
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
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: onRemove,
                  child: const CircleAvatar(
                    radius: 11,
                    backgroundColor: Colors.grey,
                    child: Icon(Icons.clear, color: Colors.white, size: 13),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            contact.name,
            style: const TextStyle(fontSize: 12),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
