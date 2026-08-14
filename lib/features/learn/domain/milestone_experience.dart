class MilestoneExperience {
  const MilestoneExperience({
    required this.title,
    required this.prompt,
    required this.reward,
    required this.options,
    this.icon = '🌟',
  });

  final String title;
  final String prompt;
  final String reward;
  final List<String> options;
  final String icon;
}
