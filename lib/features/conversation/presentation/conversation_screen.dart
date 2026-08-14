import 'package:flutter/material.dart';
import '../data/conversation_repository.dart';
import 'conversation_practice_card.dart';

class ConversationScreen extends StatelessWidget {
  const ConversationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final conversations = ConversationRepository().getConversations();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Conversation Practice'),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'Speak with Nepali',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('From greetings to simple conversations.'),
          const SizedBox(height: 20),
          ...conversations.map((conversation) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: ConversationPracticeCard(conversation: conversation),
              )),
        ],
      ),
    );
  }
}
