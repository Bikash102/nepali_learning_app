import 'package:flutter_test/flutter_test.dart';
import 'package:nepali_learning_app/features/learn/application/localization_service.dart';

void main() {
  test('supports Nepali-first localization and future locales', () {
    final service = LocalizationService();
    final locales = service.supportedLocales();
    final profile = service.defaultProfile();

    expect(locales.any((locale) => locale.code == 'ne'), isTrue);
    expect(locales.any((locale) => locale.code == 'en'), isTrue);
    expect(profile.learningLanguage, 'ne');
    expect(service.resolveMeaning(originalNepali: 'नेपाली', translatedMeaning: 'Nepali', locale: 'en'), 'Nepali');
    expect(service.buildTutorExplanation(locale: 'en', lessonTopic: 'grammar'), contains('English'));
  });
}
