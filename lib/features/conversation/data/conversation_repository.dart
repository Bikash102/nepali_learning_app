import '../domain/conversation.dart';

class ConversationRepository {
  List<Conversation> getConversations() {
    return const [
      Conversation(
        id: 'greeting-meet',
        title: 'Basic Greetings',
        level: 'Level 1',
        topic: 'Greetings',
        description: 'Practice simple greetings and introductions.',
        scene: 'Meeting a friend',
        character: 'Teacher',
        dialogues: [
          Dialogue(
            speaker: 'Teacher',
            text: 'नमस्ते',
            meaning: 'Hello',
            audioReference: 'audio/greeting-hello.mp3',
          ),
          Dialogue(
            speaker: 'Child',
            text: 'नमस्ते',
            meaning: 'Hello',
            audioReference: 'audio/greeting-hello.mp3',
          ),
        ],
        vocabulary: ['नमस्ते', 'नाम', 'ठिक'],
        audioReferences: ['audio/greeting-hello.mp3'],
        reward: 'First Conversation ⭐',
        prerequisiteConversationId: null,
      ),
      Conversation(
        id: 'daily-family',
        title: 'Family Talk',
        level: 'Level 2',
        topic: 'Family',
        description: 'Say simple words about family members.',
        scene: 'Talking at home',
        character: 'Parent',
        dialogues: [
          Dialogue(
            speaker: 'Parent',
            text: 'तिमी को हो?',
            meaning: 'Who are you?',
            audioReference: 'audio/family-who.mp3',
          ),
          Dialogue(
            speaker: 'Child',
            text: 'म विकास हो।',
            meaning: 'I am Bibek.',
            audioReference: 'audio/family-answer.mp3',
          ),
        ],
        vocabulary: ['आमा', 'बुबा', 'भाई'],
        audioReferences: ['audio/family-who.mp3'],
        reward: '5 Conversations ⭐⭐',
        prerequisiteConversationId: 'greeting-meet',
      ),
    ];
  }
}
