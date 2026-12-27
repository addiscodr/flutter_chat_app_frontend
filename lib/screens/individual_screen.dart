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
        titleSpacing: 0,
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
                  width: 36,
                  height: 36,
                  // ignore: deprecated_member_use
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        title: InkWell(
          onTap: () {},
          child: Container(
            margin: EdgeInsets.all(7),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.chatModel!.name,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  'last seen today at 12:05',
                  style: TextStyle(fontSize: 13),
                ),
              ],
            ),
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.videocam)),
          IconButton(onPressed: () {}, icon: Icon(Icons.call)),
          PopupMenuButton<String>(
            onSelected: (value) {},
            itemBuilder: (BuildContext context) {
              return [
                PopupMenuItem(
                  value: 'View Contact',
                  child: Text('View Contact'),
                ),
                PopupMenuItem(
                  value: 'Media, Links, and Docs',
                  child: Text('Media, Links, and Docs'),
                ),
                PopupMenuItem(value: 'EPSE Web', child: Text('EPSE Web')),
                PopupMenuItem(value: 'Search', child: Text('Search')),
                PopupMenuItem(
                  value: 'Mute Notification',
                  child: Text('Mute Notification'),
                ),
                PopupMenuItem(
                  value: 'Wallpaper',
                  child: Text('Wallpaper'),
                ),
              ];
            },
          ),
        ],
      ),
    );
  }
}
