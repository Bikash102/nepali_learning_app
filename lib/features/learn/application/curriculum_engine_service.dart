import '../domain/curriculum_lesson.dart';
import '../domain/curriculum_stage.dart';
import '../domain/lesson_activity.dart';

class CurriculumEngineService {
  const CurriculumEngineService();

  List<CurriculumStage> buildStages() {
    return const [
      CurriculumStage(
        id: 'stage-1',
        title: 'Nepali Alphabet',
        description: 'Begin with vowels, consonants, and matras.',
        order: 1,
        minAge: 3,
        maxAge: 12,
        themes: [
          CurriculumTheme(id: 'theme-vowels', title: 'स्वर', description: 'Vowels', lessonCount: 12, ageGroup: '3-4'),
          CurriculumTheme(id: 'theme-consonants', title: 'व्यञ्जन', description: 'Consonants', lessonCount: 12, ageGroup: '3-4'),
          CurriculumTheme(id: 'theme-matra', title: 'मात्रा', description: 'Matras', lessonCount: 8, ageGroup: '5-6'),
        ],
      ),
      CurriculumStage(
        id: 'stage-2',
        title: 'Words',
        description: 'Build core vocabulary across daily life topics.',
        order: 2,
        minAge: 3,
        maxAge: 12,
        themes: [
          CurriculumTheme(id: 'theme-animals', title: 'Animals', description: 'Animals', lessonCount: 8, ageGroup: '3-4'),
          CurriculumTheme(id: 'theme-food', title: 'Food', description: 'Food', lessonCount: 8, ageGroup: '5-6'),
          CurriculumTheme(id: 'theme-family', title: 'Family', description: 'Family', lessonCount: 8, ageGroup: '7-9'),
        ],
      ),
      CurriculumStage(
        id: 'stage-3',
        title: 'Sentences',
        description: 'Move from words to short speaking patterns.',
        order: 3,
        minAge: 5,
        maxAge: 12,
        themes: [
          CurriculumTheme(id: 'theme-greetings', title: 'Greetings', description: 'Greetings', lessonCount: 6, ageGroup: '5-6'),
          CurriculumTheme(id: 'theme-self-introduction', title: 'Self Introduction', description: 'Self Introduction', lessonCount: 6, ageGroup: '7-9'),
        ],
      ),
      CurriculumStage(
        id: 'stage-4',
        title: 'Stories',
        description: 'Develop comprehension, listening, and empathy.',
        order: 4,
        minAge: 5,
        maxAge: 12,
        themes: [
          CurriculumTheme(id: 'theme-picture-stories', title: 'Picture Stories', description: 'Picture Stories', lessonCount: 6, ageGroup: '5-6'),
          CurriculumTheme(id: 'theme-folk-tales', title: 'Folk Tales', description: 'Folk Tales', lessonCount: 6, ageGroup: '7-9'),
        ],
      ),
      CurriculumStage(
        id: 'stage-5',
        title: 'Culture',
        description: 'Learn culture through authentic festival and place-based content.',
        order: 5,
        minAge: 5,
        maxAge: 12,
        themes: [
          CurriculumTheme(id: 'theme-festivals', title: 'Festivals', description: 'Dashain, Tihar, Lhosar', lessonCount: 6, ageGroup: '7-9'),
          CurriculumTheme(id: 'theme-national-symbols', title: 'National Symbols', description: 'Symbols and landmarks', lessonCount: 6, ageGroup: '10-12'),
        ],
      ),
      CurriculumStage(
        id: 'stage-6',
        title: 'Reading',
        description: 'Build reading comprehension and fluency.',
        order: 6,
        minAge: 5,
        maxAge: 12,
        themes: [
          CurriculumTheme(id: 'theme-short-paragraphs', title: 'Short Paragraphs', description: 'Short paragraphs', lessonCount: 6, ageGroup: '7-9'),
        ],
      ),
      CurriculumStage(
        id: 'stage-7',
        title: 'Writing',
        description: 'Support tracing, copying, and creative writing.',
        order: 7,
        minAge: 5,
        maxAge: 12,
        themes: [
          CurriculumTheme(id: 'theme-tracing', title: 'Tracing', description: 'Letter and word tracing', lessonCount: 6, ageGroup: '5-6'),
        ],
      ),
      CurriculumStage(
        id: 'stage-8',
        title: 'Speaking',
        description: 'Practice pronunciation and conversation.',
        order: 8,
        minAge: 5,
        maxAge: 12,
        themes: [
          CurriculumTheme(id: 'theme-pronunciation', title: 'Pronunciation', description: 'Letter and word pronunciation', lessonCount: 6, ageGroup: '5-6'),
        ],
      ),
      CurriculumStage(
        id: 'stage-9',
        title: 'Listening',
        description: 'Practice listening comprehension and recall.',
        order: 9,
        minAge: 5,
        maxAge: 12,
        themes: [
          CurriculumTheme(id: 'theme-listen-identify', title: 'Listen & Identify', description: 'Listening tasks', lessonCount: 6, ageGroup: '7-9'),
        ],
      ),
    ];
  }

  List<CurriculumLesson> buildLessonsForAgeGroup(String ageGroup) {
    final baseLessons = <CurriculumLesson>[
      CurriculumLesson(
        id: 'curriculum-vowel-a',
        title: 'अ',
        stageId: 'stage-1',
        themeId: 'theme-vowels',
        ageGroup: ageGroup,
        learningObjective: 'Recognize and say the first Nepali vowel.',
        vocabulary: const ['अ', 'अनार'],
        romanization: 'a',
        englishMeaning: 'first vowel',
        images: const ['vowel-a.png'],
        audio: const ['audio/vowel-a.mp3'],
        tracing: true,
        speakingPractice: true,
        miniGame: true,
        quiz: true,
        review: true,
        reward: '10 XP',
        difficulty: _difficultyForAgeGroup(ageGroup),
        activities: const [
          LessonActivity(type: LessonActivityType.learn, prompt: 'Meet the letter'),
          LessonActivity(type: LessonActivityType.listen, prompt: 'Hear the sound'),
          LessonActivity(type: LessonActivityType.repeat, prompt: 'Say it aloud'),
          LessonActivity(type: LessonActivityType.trace, prompt: 'Trace the letter'),
          LessonActivity(type: LessonActivityType.speakingPractice, prompt: 'Say the sound'),
          LessonActivity(type: LessonActivityType.miniQuiz, prompt: 'Choose the correct sound'),
        ],
      ),
      CurriculumLesson(
        id: 'curriculum-word-amma',
        title: 'आमा',
        stageId: 'stage-2',
        themeId: 'theme-family',
        ageGroup: ageGroup,
        learningObjective: 'Learn a familiar family word in Nepali.',
        vocabulary: const ['आमा', 'बाबा'],
        romanization: 'aamaa',
        englishMeaning: 'mother',
        images: const ['family.png'],
        audio: const ['audio/family.mp3'],
        tracing: false,
        speakingPractice: true,
        miniGame: true,
        quiz: true,
        review: true,
        reward: '12 XP',
        difficulty: _difficultyForAgeGroup(ageGroup),
        activities: const [
          LessonActivity(type: LessonActivityType.learn, prompt: 'Meet the word'),
          LessonActivity(type: LessonActivityType.listen, prompt: 'Hear the word'),
          LessonActivity(type: LessonActivityType.match, prompt: 'Match the picture'),
          LessonActivity(type: LessonActivityType.speakingPractice, prompt: 'Say the word'),
        ],
      ),
      CurriculumLesson(
        id: 'curriculum-greeting',
        title: 'नमस्ते',
        stageId: 'stage-3',
        themeId: 'theme-greetings',
        ageGroup: ageGroup,
        learningObjective: 'Use a friendly greeting in Nepali.',
        vocabulary: const ['नमस्ते', 'धन्यवाद'],
        romanization: 'namaste',
        englishMeaning: 'hello',
        images: const ['greeting.png'],
        audio: const ['audio/greeting.mp3'],
        tracing: false,
        speakingPractice: true,
        miniGame: true,
        quiz: true,
        review: true,
        reward: '15 XP',
        difficulty: _difficultyForAgeGroup(ageGroup),
        activities: const [
          LessonActivity(type: LessonActivityType.learn, prompt: 'Learn the greeting'),
          LessonActivity(type: LessonActivityType.listen, prompt: 'Hear it spoken'),
          LessonActivity(type: LessonActivityType.repeat, prompt: 'Repeat it'),
          LessonActivity(type: LessonActivityType.speakingPractice, prompt: 'Say it to a friend'),
        ],
      ),
    ];

    return baseLessons;
  }

  int totalLessonCount(String ageGroup) {
    return buildLessonsForAgeGroup(ageGroup).length;
  }

  String _difficultyForAgeGroup(String ageGroup) {
    switch (ageGroup) {
      case '3-4':
        return 'beginner';
      case '5-6':
        return 'beginner';
      case '7-9':
        return 'intermediate';
      case '10-12':
        return 'advanced';
      default:
        return 'beginner';
    }
  }
}
