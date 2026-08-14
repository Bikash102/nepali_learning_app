import '../data/content_repository.dart';
import '../domain/lesson.dart';

class LessonUseCase {
  LessonUseCase({ContentRepositoryContract? repository})
    : _repository = repository ?? ContentRepository();

  final ContentRepositoryContract _repository;

  List<Lesson> getFeaturedLessons() {
    return _repository.getFeaturedLessons();
  }

  List<Lesson> getAllLessons() {
    return _repository.getAllLessons();
  }

  Lesson getLessonById(String id) {
    return _repository.getLessonById(id) ??
        getAllLessons().firstWhere((lesson) => lesson.id == id);
  }
}
