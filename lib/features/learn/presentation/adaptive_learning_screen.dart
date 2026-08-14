import 'package:flutter/material.dart';
import '../data/content_repository.dart';
import 'adaptive_learning_dashboard.dart';

class AdaptiveLearningScreen extends StatefulWidget {
  const AdaptiveLearningScreen({super.key});

  @override
  State<AdaptiveLearningScreen> createState() => _AdaptiveLearningScreenState();
}

class _AdaptiveLearningScreenState extends State<AdaptiveLearningScreen> {
  final ContentRepository _contentRepository = ContentRepository();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adaptive Learning')),
      body: AdaptiveLearningDashboard(lessons: _contentRepository.getAllLessons()),
    );
  }
}
