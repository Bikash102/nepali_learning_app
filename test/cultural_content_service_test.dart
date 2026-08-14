import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/cultural_content_service.dart';

void main() {
  test('builds a culture library and supports search and guide answers', () {
    const service = CulturalContentService();
    final library = service.buildLibrary();

    expect(library.items.length, 2);
    expect(service.searchLibrary(library, 'dashain').length, 1);
    expect(service.buildCultureGuideAnswer('Dashain'), contains('festival'));
  });
}
