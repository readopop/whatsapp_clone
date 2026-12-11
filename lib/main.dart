import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Color(0xFF0B1115),
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: Color(0xFF0B1115),
    systemNavigationBarIconBrightness: Brightness.light,
  ));
  runApp(const WhatsAppChatReplica());
}

class WhatsAppChatReplica extends StatelessWidget {
  const WhatsAppChatReplica({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chat UI',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        fontFamily: 'Roboto',
        useMaterial3: false,
      ),
      home: const ChatScreen(),
    );
  }
}

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  static const Color headerColor = Color(0xFF0B1115);
  static const Color bubbleColor = Color(0xFF202A2E);
  static const Color mutedText = Color(0xFF9AA4A9);
  static const Color green = Color(0xFF00C66A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        top: false,
        bottom: false,
        child: Column(
          children: [
            const SizedBox(height: 48),
            _buildHeader(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 17, 16, 12),
                children: const [
                  Center(child: _DatePill(text: '16 July 2024')),
                  SizedBox(height: 20),
                  _EncryptionNotice(
                    text:
                        'Messages and calls are end-to-end encrypted. Only people in this chat can read, listen to, or share them.',
                  ),
                  SizedBox(height: 19),
                  Center(child: _DatePill(text: 'Wednesday')),
                  SizedBox(height: 19),
                  _EncryptionNotice(
                    text:
                        'Messages and calls are now end-to-end encrypted. Only people in this chat can read, listen to, or share them.',
                  ),
                  SizedBox(height: 19),
                  _DeletedMessage(),
                ],
              ),
            ),
            _buildComposer(),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 68,
      color: headerColor,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          const Icon(Icons.arrow_back, size: 31, color: Colors.white),
          const SizedBox(width: 30),
          const CircleAvatar(
            radius: 30,
            backgroundColor: Color(0xFF102D49),
            child: Icon(Icons.person, color: Color(0xFF58A6F6), size: 32),
          ),
          const SizedBox(width: 20),
          const Expanded(
            child: Text(
              'Baby Anty',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          const Icon(Icons.videocam_outlined, size: 34, color: Colors.white),
          const SizedBox(width: 25),
          const Icon(Icons.call_outlined, size: 31, color: Colors.white),
          const SizedBox(width: 25),
          const Icon(Icons.more_vert, size: 27, color: Colors.white),
        ],
      ),
    );
  }

  Widget _buildComposer() {
    return Container(
      color: Colors.black,
      padding: const EdgeInsets.fromLTRB(13, 7, 16, 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              height: 82,
              decoration: BoxDecoration(
                color: bubbleColor,
                borderRadius: BorderRadius.circular(42),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Icon(Icons.emoji_emotions_outlined,
                      color: mutedText, size: 29),
                  const SizedBox(width: 20),
                  const Expanded(
                    child: Text(
                      'Message',
                      style: TextStyle(color: mutedText, fontSize: 27),
                    ),
                  ),
                  const Icon(Icons.attach_file, color: mutedText, size: 31),
                  const SizedBox(width: 22),
                  const Icon(Icons.currency_rupee,
                      color: mutedText, size: 29),
                  const SizedBox(width: 22),
                  const Icon(Icons.camera_alt_outlined,
                      color: mutedText, size: 32),
                ],
              ),
            ),
          ),
          const SizedBox(width: 13),
          Container(
            width: 82,
            height: 82,
            decoration: const BoxDecoration(
              color: green,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.mic, color: Colors.black, size: 37),
          ),
        ],
      ),
    );
  }
}

class _DatePill extends StatelessWidget {
  final String text;
  const _DatePill({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
      decoration: BoxDecoration(
        color: const Color(0xFF171E22),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFFADB5BA),
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _EncryptionNotice extends StatelessWidget {
  final String text;
  const _EncryptionNotice({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(17, 11, 17, 11),
      decoration: BoxDecoration(
        color: const Color(0xFF171E22),
        borderRadius: BorderRadius.circular(13),
      ),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: const TextStyle(
            color: Color(0xFFFFD580),
            fontSize: 18,
            height: 1.22,
            fontWeight: FontWeight.w400,
          ),
          children: [
            const WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: Padding(
                padding: EdgeInsets.only(right: 4, bottom: 2),
                child: Icon(Icons.lock, size: 13, color: Color(0xFFFFD580)),
              ),
            ),
            TextSpan(text: '$text '),
            const TextSpan(
              text: 'Learn more',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}

class _DeletedMessage extends StatelessWidget {
  const _DeletedMessage();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 520),
        padding: const EdgeInsets.fromLTRB(17, 12, 19, 12),
        decoration: const BoxDecoration(
          color: Color(0xFF202A2E),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(4),
            topRight: Radius.circular(30),
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.block, color: Color(0xFF9AA4A9), size: 31),
            const SizedBox(width: 10),
            const Flexible(
              child: Text(
                'This message was deleted',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Color(0xFFADB5BA),
                  fontSize: 23,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Padding(
              padding: EdgeInsets.only(top: 10),
              child: Text(
                '1:59 pm',
                style: TextStyle(color: Color(0xFFADB5BA), fontSize: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
