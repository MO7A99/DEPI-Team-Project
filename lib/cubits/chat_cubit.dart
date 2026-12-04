import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/lesson.dart';
import '../services/ai_service.dart';

class ChatState {
  final List<Map<String, String>> messages;
  final TutorReply? reply;
  final bool loading, offline;
  final String error;
  const ChatState(
      {this.messages = const [],
      this.reply,
      this.loading = false,
      this.offline = false,
      this.error = ''});
}

class ChatCubit extends Cubit<ChatState> {
  final AiService ai;
  final Scenario scenario;
  final String level;
  final List<String> known;
  final bool strict;
  ChatCubit(this.ai, this.scenario, this.level, this.known,
      {this.strict = false, bool offline = false})
      : super(ChatState(offline: offline));
  Future<void> start() => _respond(state.messages, 0, '');
  Future<void> send(String text) async {
    if (text.trim().isEmpty || state.loading) return;
    final history = [
      ...state.messages,
      {'role': 'user', 'text': text.trim()}
    ];
    await _respond(
        history, history.where((m) => m['role'] == 'user').length, text);
  }

  Future<void> _respond(
      List<Map<String, String>> history, int turn, String input) async {
    final offline = state.offline;
    emit(ChatState(messages: history, loading: true, offline: offline));
    try {
      if (!offline && !ai.configured) {
        emit(ChatState(
            messages: history,
            error:
                "AI URL missing. Rebuild with VELORA_API_URL or choose Go offline."));
        return;
      }
      final reply = offline
          ? ai.offline(scenario, turn, input)
          : await ai.reply(
              scenario: scenario,
              level: level,
              known: known,
              history: history,
              strict: strict);
      if (isClosed) return;
      emit(ChatState(messages: [
        ...history,
        {'role': 'assistant', 'text': reply.message}
      ], reply: reply, offline: offline));
    } catch (e) {
      if (isClosed) return;
      emit(ChatState(
          messages: history,
          offline: offline,
          error: 'Gemini request failed: $e. Retry or choose Go offline.'));
    }
  }

  Future<void> retry({bool offline = false}) async {
    if (state.loading) return;
    final history = state.messages;
    if (offline) emit(ChatState(messages: history, offline: true));
    await _respond(history, history.where((m) => m['role'] == 'user').length,
        history.isEmpty ? '' : history.last['text'] ?? '');
  }
}
