import '../domain/user_profile_model.dart';

class RecommendationEngine {
  const RecommendationEngine();

  List<String> buildRecommendations(UserProfileModel profile) {
    final recommendations = <String>[];

    if (profile.weakAreas.contains('pronunciation')) {
      recommendations.add('Practice pronunciation with a short audio replay.');
    }

    if (profile.completedLessons < 5) {
      recommendations.add('Try a gentle letter review activity.');
    }

    if (profile.vocabularySize > 6) {
      recommendations.add('Try a matching word game.');
    }

    if (recommendations.isEmpty) {
      recommendations.add('Read a short story and answer one question.');
    }

    return recommendations;
  }
}
