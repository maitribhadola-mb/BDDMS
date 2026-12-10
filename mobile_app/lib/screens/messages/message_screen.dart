import 'package:flutter/material.dart';

import '../../services/message_service.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  State<MessageScreen> createState() =>
      _MessageScreenState();
}

class _MessageScreenState
    extends State<MessageScreen> {

  List messages = [];

  @override
  void initState() {
    super.initState();
    loadMessages();
  }

  Future<void> loadMessages() async {

    messages =
        await MessageService
            .getMessages();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title:
            const Text("Communication"),
      ),

      body: ListView.builder(

        itemCount:
            messages.length,

        itemBuilder:
            (context, index) {

          return ListTile(

            title: Text(
              messages[index]
                  ['sender_name'],
            ),

            subtitle: Text(
              messages[index]
                  ['message'],
            ),
          );
        },
      ),
    );
  }
}