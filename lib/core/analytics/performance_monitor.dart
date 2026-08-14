import 'dart:async';
import 'package:flutter/foundation.dart';

class PerformanceMonitor {
  const PerformanceMonitor();

  Future<void> markColdStart({required DateTime startedAt}) async {
    final elapsed = DateTime.now().difference(startedAt).inMilliseconds;
    debugPrint('Cold start: ${elapsed}ms');
  }

  Future<void> markLessonLoading({required String lessonId, required int milliseconds}) async {
    debugPrint('Lesson loading [$lessonId]: ${milliseconds}ms');
  }

  Future<void> markAudioLatency({required String lessonId, required int milliseconds}) async {
    debugPrint('Audio latency [$lessonId]: ${milliseconds}ms');
  }

  Future<void> markImageLoading({required String imageKey, required int milliseconds}) async {
    debugPrint('Image loading [$imageKey]: ${milliseconds}ms');
  }

  Future<void> markMemoryUsage({required int bytes}) async {
    debugPrint('Memory usage: ${bytes}b');
  }
}
