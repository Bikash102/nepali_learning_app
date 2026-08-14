import '../models/curriculum_model.dart';

class CurriculumService {
  List<CurriculumModel> getCurriculumForAgeGroup(String ageGroup) {
    return _curriculum.where((item) => item.ageGroup == ageGroup).toList();
  }

  List<CurriculumModel> getAllCurriculum() {
    return _curriculum;
  }

  static const List<CurriculumModel> _curriculum = [
    CurriculumModel(
      id: 'letters-3-4',
      title: 'Letter and Sound Foundations',
      ageGroup: '3–4 years',
      proficiencyLevel: 'Pre-Beginner',
      domain: 'Language',
      skills: ['Listening', 'Speaking', 'Vocabulary'],
      learningOutcomes: ['Recognizes simple sounds', 'Can repeat a short sound', 'Can point to a familiar letter'],
      assessmentTypes: ['Checkpoint quiz', 'Speaking assessment'],
      estimatedMinutes: 10,
      prerequisites: ['None'],
      recommendedActivities: ['Sound play', 'Letter tracing', 'Story listening'],
      certificateType: 'None',
    ),
    CurriculumModel(
      id: 'word-building-5-6',
      title: 'Word Building and Simple Reading',
      ageGroup: '5–6 years',
      proficiencyLevel: 'Beginner',
      domain: 'Reading',
      skills: ['Reading', 'Vocabulary', 'Writing'],
      learningOutcomes: ['Builds simple words', 'Reads short words aloud', 'Writes one simple word'],
      assessmentTypes: ['Checkpoint quiz', 'Reading assessment'],
      estimatedMinutes: 15,
      prerequisites: ['Letter and Sound Foundations'],
      recommendedActivities: ['Word matching', 'Syllable play', 'Sentence building'],
      certificateType: 'Level completion',
    ),
    CurriculumModel(
      id: 'sentences-7-9',
      title: 'Sentence Building and Conversation',
      ageGroup: '7–9 years',
      proficiencyLevel: 'Elementary',
      domain: 'Speaking',
      skills: ['Listening', 'Speaking', 'Grammar'],
      learningOutcomes: ['Builds short sentences', 'Uses simple grammar in speech', 'Responds to simple questions'],
      assessmentTypes: ['Unit review', 'Speaking assessment'],
      estimatedMinutes: 20,
      prerequisites: ['Word Building and Simple Reading'],
      recommendedActivities: ['Sentence ordering', 'Story retelling', 'Conversation prompts'],
      certificateType: 'Conversation',
    ),
    CurriculumModel(
      id: 'culture-10-12',
      title: 'Culture and Story Appreciation',
      ageGroup: '10–12 years',
      proficiencyLevel: 'Intermediate',
      domain: 'Culture',
      skills: ['Reading', 'Listening', 'Critical Thinking'],
      learningOutcomes: ['Understands simple cultural stories', 'Answers comprehension questions', 'Discusses themes from stories'],
      assessmentTypes: ['Reading assessment', 'Level assessment'],
      estimatedMinutes: 25,
      prerequisites: ['Sentence Building and Conversation'],
      recommendedActivities: ['Story reading', 'Discussion', 'Vocabulary review'],
      certificateType: 'Culture explorer',
    ),
    CurriculumModel(
      id: 'advanced-teen',
      title: 'Advanced Communication and Expression',
      ageGroup: 'Teen learners',
      proficiencyLevel: 'Upper Intermediate',
      domain: 'Creative Expression',
      skills: ['Speaking', 'Writing', 'Critical Thinking'],
      learningOutcomes: ['Expresses ideas in longer speech', 'Writes short paragraphs', 'Explains opinions clearly'],
      assessmentTypes: ['Writing assessment', 'Level assessment'],
      estimatedMinutes: 30,
      prerequisites: ['Culture and Story Appreciation'],
      recommendedActivities: ['Paragraph writing', 'Debate', 'Story creation'],
      certificateType: 'Reading',
    ),
  ];
}
