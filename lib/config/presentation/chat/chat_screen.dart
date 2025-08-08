import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/config/domain/entities/message.dart';
import 'package:yes_no_app/config/presentation/chat/providers/chat_provider.dart';
import 'package:yes_no_app/config/presentation/chat/screens/chat/another_message_bubble.dart';
import 'package:yes_no_app/config/presentation/chat/screens/chat/my_message_bubble.dart';
import 'package:yes_no_app/config/presentation/chat/shared/message_field_box.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(4.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://thfvnext.bing.com/th/id/OIP.7v4XzW94w1JmleOcwn7EYwHaHa?w=157&h=180&c=7&r=0&o=7&cb=thfvnext&dpr=1.1&pid=1.7&rm=3',
            ),
          ),
        ),
        title: Text('Luffy'),
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final chatProvider = context.watch<ChatProvider>();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
              //El listview permite que se puedan cargar solo los elementos que se muestran en pantalla
              //aun teniendo miles de elementos, solo carga los que estan bajo demanda
              child: ListView.builder(
                controller: chatProvider.chatScrollController,
                itemCount: chatProvider.messageList.length,
                itemBuilder: (context, index) {
                  final message = chatProvider.messageList[index];

                  return (message.fromWho == FromWho.other)
                      ? AnotherMessageBubble(message: message)
                      : MyMessageBubble(message: message);
                },
              ),
            ),
            MessageFieldBox(onValue: chatProvider.sendMessage),
          ],
        ),
      ),
    );
  }
}
