import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/storage.dart';

class LearningState {
  final String name, level, language;
  final Map<String, int> activity;
  final List<String> interests;
  final Map<String, String> words;
  final int completed;
  final bool dark;
  const LearningState(
      {this.name = '',
      this.level = 'Beginner',
      this.language = 'English',
      this.activity = const {},
      this.interests = const [],
      this.words = const {},
      this.completed = 0,
      this.dark = false});
  LearningState copyWith(
          {String? name,
          String? level,
          String? language,
          Map<String, int>? activity,
          List<String>? interests,
          Map<String, String>? words,
          int? completed,
          bool? dark}) =>
      LearningState(
          name: name ?? this.name,
          language: language ?? this.language,
          activity: activity ?? this.activity,
          level: level ?? this.level,
          interests: interests ?? this.interests,
          words: words ?? this.words,
          completed: completed ?? this.completed,
          dark: dark ?? this.dark);
  Map<String, dynamic> toMap() => {
        'name': name,
        'language': language,
        'activity': activity,
        'level': level,
        'interests': interests,
        'words': words,
        'completed': completed,
        'dark': dark
      };
  factory LearningState.fromMap(Map m) => LearningState(
      name: m['name'] ?? '',
      language: m['language'] ?? 'English',
      activity: Map<String, int>.from(m['activity'] ?? {}),
      level: m['level'] ?? 'Beginner',
      interests: List<String>.from(m['interests'] ?? []),
      words: Map<String, String>.from(m['words'] ?? {}),
      completed: m['completed'] ?? 0,
      dark: m['dark'] ?? false);
}

class LearningCubit extends Cubit<LearningState> {
  final Storage storage;
  LearningCubit(this.storage)
      : super(LearningState.fromMap(storage.get('profile', {})));
  Future<void> update(LearningState next) async {
    emit(next);
    await storage.put('profile', next.toMap());
  }

  Future<void> setup(String name, String level, List<String> interests,
          {String language = "English"}) =>
      update(state.copyWith(
          name: name, level: level, interests: interests, language: language));
  Future<void> selectLanguage(String language) => update(state.copyWith(
      language: language,
      level: language == state.language ? state.level : "Beginner"));
  Future<void> saveWord(String word, String meaning) =>
      update(state.copyWith(words: {...state.words, word: meaning}));
  Future<void> removeWord(String word) {
    final words = {...state.words}..remove(word);
    return update(state.copyWith(words: words));
  }

  String dayKey(DateTime d) => '${d.year}-${d.month}-${d.day}';
  int get today => state.activity[dayKey(DateTime.now())] ?? 0;
  int get streak {
    final now = DateTime.now();
    var day = DateTime(now.year, now.month, now.day);
    if (today == 0) day = DateTime(day.year, day.month, day.day - 1);
    int n = 0;
    while ((state.activity[dayKey(day)] ?? 0) > 0) {
      n++;
      day = DateTime(day.year, day.month, day.day - 1);
    }
    return n;
  }

  Future<void> finish() => update(state.copyWith(
      completed: state.completed + 1,
      activity: {...state.activity, dayKey(DateTime.now()): today + 1}));
  Future<void> toggleTheme() => update(state.copyWith(dark: !state.dark));
}
