import 'package:flutter/material.dart';
import 'package:flutter_chat_app_frontend/models/chat_model.dart';
import 'package:flutter_svg/svg.dart';

class IndividualScreen extends StatefulWidget {
  final ChatModel? chatModel;
  const IndividualScreen({super.key, this.chatModel});

  @override
  State<IndividualScreen> createState() => _IndividualScreenState();
}

class _IndividualScreenState extends State<IndividualScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 70,
        leading: InkWell(
          onTap: () => Navigator.pop(context),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.arrow_back_ios_new, size: 24),
              const SizedBox(width: 3),
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.blueGrey,
                child: SvgPicture.asset(
                  widget.chatModel!.isGroup
                      ? "assets/images/group.svg"
                      : "assets/images/person.svg",
                  width: 37,
                  height: 37,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
