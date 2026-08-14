class ParentProfileModel {
  const ParentProfileModel({
    required this.id,
    required this.name,
    required this.email,
    required this.childId,
    required this.childName,
    required this.childAge,
    required this.learningLevel,
    required this.parentConsent,
    required this.preferences,
  });

  final String id;
  final String name;
  final String email;
  final String childId;
  final String childName;
  final int childAge;
  final String learningLevel;
  final bool parentConsent;
  final Map<String, dynamic> preferences;
}
