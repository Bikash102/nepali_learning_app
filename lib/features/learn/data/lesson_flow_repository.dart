import '../data/content_repository.dart';
import '../domain/lesson_flow.dart';

abstract class LessonFlowRepositoryContract {
  LessonFlow? getLessonFlow(String lessonId);
}

class LessonFlowRepository implements LessonFlowRepositoryContract {
  LessonFlowRepository({ContentRepositoryContract? contentRepository})
    : _contentRepository = contentRepository ?? ContentRepository();

  final ContentRepositoryContract _contentRepository;

  @override
  LessonFlow? getLessonFlow(String lessonId) {
    final lesson = _contentRepository.getLessonById(lessonId);
    if (lesson == null) {
      return null;
    }

    final character = lesson.characters.isNotEmpty
        ? lesson.characters.first
        : lesson.title;
    final options = <String>{
      character,
      ...lesson.characters.take(3),
      ...lesson.words.take(2),
    }.toList();

    final quizOptions = options.length >= 4
        ? options.take(4).toList()
        : <String>['अ', 'आ', 'इ', 'ई'];

    return LessonFlow(
      id: lesson.id,
      title: lesson.title,
      letter: character,
      explanation:
          '${lesson.description}\nMeaning: ${lesson.words.isNotEmpty ? lesson.words.first : lesson.title}',
      audioHint: 'Listen to the sound of $character',
      quizQuestion: 'Choose the correct match for ${lesson.title}',
      quizOptions: quizOptions,
      rewardMessage: lesson.reward,
    );
  }
}
