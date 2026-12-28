import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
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
  bool showEmojiPicker = false;
  final TextEditingController _controller = TextEditingController();
  final FocusNode focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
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
                PopupMenuItem(
                  value: 'EPSE Web Portal',
                  child: Text('EPSE Web Portal'),
                ),
                PopupMenuItem(value: 'Search', child: Text('Search')),
                PopupMenuItem(
                  value: 'Mute Notification',
                  child: Text('Mute Notification'),
                ),
                PopupMenuItem(value: 'Wallpaper', child: Text('Wallpaper')),
              ];
            },
          ),
        ],
      ),
      body: Container(
        height: MediaQuery.sizeOf(context).height,
        width: MediaQuery.sizeOf(context).width,
        child: Stack(
          children: [
            ListView(),
            Align(
              alignment: Alignment.bottomCenter,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Card(
                          margin: const EdgeInsets.only(
                            left: 5,
                            right: 5,
                            bottom: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: TextFormField(
                            controller: _controller,
                            focusNode: focusNode,
                            textAlignVertical: TextAlignVertical.center,
                            keyboardType: TextInputType.multiline,
                            maxLines: 5,
                            minLines: 1,
                            decoration: InputDecoration(
                              border: InputBorder.none,

                              prefixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    showEmojiPicker = !showEmojiPicker;
                                  });

                                  if (showEmojiPicker) {
                                    focusNode.unfocus();
                                  } else {
                                    focusNode.requestFocus();
                                  }
                                },
                                icon: Icon(
                                  showEmojiPicker
                                      ? Icons.keyboard
                                      : Icons.emoji_emotions,
                                ),
                              ),

                              hintText: 'Type in a message...',

                              suffixIcon: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      showModalBottomSheet(
                                        backgroundColor: Colors.transparent,
                                        context: context,
                                        builder: (builder) => bottomSheet(),
                                      );
                                    },
                                    icon: const Icon(Icons.attach_file),
                                  ),
                                  IconButton(
                                    onPressed: () {},
                                    icon: const Icon(Icons.camera_alt),
                                  ),
                                ],
                              ),

                              contentPadding: const EdgeInsets.all(5),
                            ),
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.only(
                          bottom: 8,
                          right: 3,
                          left: 2,
                        ),
                        child: CircleAvatar(
                          backgroundColor: const Color(0xFF128C7E),
                          radius: 25,
                          child: IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.mic, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),

                  if (showEmojiPicker) emojiSelect(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget bottomSheet() {
    return Container(
      height: 278,
      width: MediaQuery.sizeOf(context).width,
      child: Card(
        margin: EdgeInsets.all(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  createIcon(
                    Icons.insert_drive_file,
                    Colors.indigo,
                    'Document',
                  ),
                  const SizedBox(width: 40),
                  createIcon(Icons.camera_alt, Colors.pink, 'Camera'),
                  const SizedBox(width: 40),
                  createIcon(Icons.insert_photo, Colors.purple, 'Gallery'),
                ],
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  createIcon(
                    Icons.headset,
                    Colors.orange,
                    'Audio',
                  ),
                  const SizedBox(width: 40),
                  createIcon(Icons.location_pin, Colors.teal, 'Location'),
                  const SizedBox(width: 40),
                  createIcon(Icons.person, Colors.blue, 'Contact'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget createIcon(IconData iconData, Color color, String text) {
    return InkWell(
      onTap: () {
        
      },
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: color,
            radius: 30,
            child: Icon(iconData, size: 29, color: Colors.white),
          ),
          const SizedBox(height: 5),
          Text(text, style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget emojiSelect() {
    return SizedBox(
      height: 250,
      child: EmojiPicker(
        onEmojiSelected: (category, emoji) {
          setState(() {
            _controller.text += emoji.emoji;
            _controller.selection = TextSelection.fromPosition(
              TextPosition(offset: _controller.text.length),
            );
          });
        },

        config: const Config(
          height: 250,
          checkPlatformCompatibility: true,
          emojiViewConfig: EmojiViewConfig(columns: 7, emojiSizeMax: 32),
          categoryViewConfig: CategoryViewConfig(
            indicatorColor: Color(0xFF128C7E),
            iconColorSelected: Color(0xFF128C7E),
          ),
          bottomActionBarConfig: BottomActionBarConfig(enabled: true),
          searchViewConfig: SearchViewConfig(),
        ),
      ),
    );
  }
}
