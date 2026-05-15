import 'package:flutter/material.dart';

enum Mood { happy, neutral, sad }

extension MoodExtension on Mood {
  String get label {
    switch (this) {
      case Mood.happy:
        return 'Happy';
      case Mood.neutral:
        return 'Neutral';
      case Mood.sad:
        return 'Sad';
    }
  }

  Color get color {
    switch (this) {
      case Mood.happy:
        return const Color(0xFFFFB347);
      case Mood.neutral:
        return const Color(0xFF7EC8E3);
      case Mood.sad:
        return const Color(0xFF9B8EC4);
    }
  }

  Color get lightColor {
    switch (this) {
      case Mood.happy:
        return const Color(0xFFFFF3E0);
      case Mood.neutral:
        return const Color(0xFFE3F4FA);
      case Mood.sad:
        return const Color(0xFFF0EBF8);
    }
  }
}

class MoodEntry {
  final Mood mood;
  final DateTime timestamp;

  MoodEntry({required this.mood, required this.timestamp});
}
