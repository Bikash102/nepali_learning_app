import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learning/services/curriculum_service.dart';

void main() {
  test('CurriculumService returns age-group curriculum entries', () {
    final service = CurriculumService();
    final curriculum = service.getCurriculumForAgeGroup('5–6 years');

    expect(curriculum, isNotEmpty);
    expect(curriculum.first.title, contains('Word Building'));
  });
}
