import 'conversation.dart';

abstract class DialogueManager {
  List<Dialogue> getNextDialogues({required String conversationId});
}
