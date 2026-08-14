import '../models/story_model.dart';
import 'reading_service.dart';

class StoryRepository {
  final ReadingService _readingService = ReadingService();

  List<StoryModel> getStories() {
    return _readingService.getStories();
  }
}
