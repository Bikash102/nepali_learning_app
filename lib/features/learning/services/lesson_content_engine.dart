import '../models/letter_learning_lesson.dart';

class LessonContentEngine {
  LetterLearningLesson getLesson(String id) {
    final normalized = id.toLowerCase();
    switch (normalized) {
      case 'ka':
        return const LetterLearningLesson(
          id: 'ka',
          letter: 'क',
          romanization: 'ka',
          englishMeaning: 'A consonant sound used in common Nepali words.',
          exampleWord: 'कमल',
          exampleSentence: 'कमल फूल छ।',
          exampleWordMeaning: 'Lotus flower',
          audioPath: 'audio/ka.mp3',
          imagePath: 'images/ka.png',
          matraForms: [
            MatraForm(form: 'का', romanization: 'kaa', exampleWord: 'काका', audioPath: 'audio/kaa.mp3'),
            MatraForm(form: 'कि', romanization: 'ki', exampleWord: 'किरण', audioPath: 'audio/ki.mp3'),
            MatraForm(form: 'की', romanization: 'kee', exampleWord: 'कीरा', audioPath: 'audio/kee.mp3'),
            MatraForm(form: 'कु', romanization: 'ku', exampleWord: 'कुपन', audioPath: 'audio/ku.mp3'),
            MatraForm(form: 'कू', romanization: 'kuu', exampleWord: 'कूर्म', audioPath: 'audio/kuu.mp3'),
            MatraForm(form: 'के', romanization: 'ke', exampleWord: 'केरा', audioPath: 'audio/ke.mp3'),
            MatraForm(form: 'कै', romanization: 'kai', exampleWord: 'कैलाश', audioPath: 'audio/kai.mp3'),
            MatraForm(form: 'को', romanization: 'ko', exampleWord: 'कोरा', audioPath: 'audio/ko.mp3'),
            MatraForm(form: 'कौ', romanization: 'kau', exampleWord: 'कौआ', audioPath: 'audio/kau.mp3'),
          ],
          quizOptions: ['ka', 'ma', 'la'],
        );
      default:
        return const LetterLearningLesson(
          id: 'ka',
          letter: 'क',
          romanization: 'ka',
          englishMeaning: 'A consonant sound used in common Nepali words.',
          exampleWord: 'कमल',
          exampleSentence: 'कमल फूल छ।',
          exampleWordMeaning: 'Lotus flower',
          audioPath: 'audio/ka.mp3',
          imagePath: 'images/ka.png',
          matraForms: [
            MatraForm(form: 'का', romanization: 'kaa', exampleWord: 'काका', audioPath: 'audio/kaa.mp3'),
          ],
          quizOptions: ['ka', 'ma', 'la'],
        );
    }
  }
}
