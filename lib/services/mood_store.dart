import 'package:flutter/foundation.dart';
import '../models/mood_entry.dart';

class MoodStore extends ChangeNotifier {
  final List<MoodEntry> _entries = [];

  List<MoodEntry> get entries => List.unmodifiable(_entries);

  void logMood(Mood mood) {
    _entries.insert(0, MoodEntry(mood: mood, timestamp: DateTime.now()));
    if (_entries.length > 7) {
      _entries.removeRange(7, _entries.length);
    }
    notifyListeners();
  }
}
