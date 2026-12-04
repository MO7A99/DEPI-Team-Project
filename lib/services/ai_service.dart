import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/lesson.dart';

class TutorReply {
  final String message, correction;
  final Map<String, String> words;
  const TutorReply(this.message, this.correction, this.words);
  factory TutorReply.fromJson(Map m) => TutorReply(
      m['message'] as String,
      m['correction'] as String? ?? '',
      Map<String, String>.from(m['words'] ?? {}));
}

class AiService {
  static const url = String.fromEnvironment('VELORA_API_URL');
  static const token = String.fromEnvironment('VELORA_DEMO_TOKEN');
  bool get configured => url.isNotEmpty;
  Future<Map<String, dynamic>> request(Map<String, dynamic> data) async {
    final response = await http
        .post(Uri.parse(url),
            headers: {
              'Content-Type': 'application/json; charset=utf-8',
              'X-Velora-Token': token,
              'ngrok-skip-browser-warning': 'true'
            },
            body: jsonEncode(data))
        .timeout(const Duration(seconds: 65));
    if (response.statusCode != 200) {
      String detail = '';
      try {
        detail = (jsonDecode(utf8.decode(response.bodyBytes)) as Map)['error']
                ?.toString() ??
            '';
      } catch (_) {}
      throw Exception('HTTP ${response.statusCode}: $detail');
    }
    return Map<String, dynamic>.from(
        jsonDecode(utf8.decode(response.bodyBytes)) as Map);
  }

  Future<String> assess(int score, List<String> answers,
      {String language = "English"}) async {
    final baseline = score <= 1
        ? 'Beginner'
        : score == 2
            ? 'Intermediate'
            : 'Advanced';
    if (!configured) return baseline;
    try {
      final result = await request({
        'action': 'assess',
        'language': language,
        'score': score,
        'answers': answers,
        'baseline': baseline
      });
      final level = result['level'];
      return ['Beginner', 'Intermediate', 'Advanced'].contains(level)
          ? level as String
          : baseline;
    } catch (_) {
      return baseline;
    }
  }

  Future<TutorReply> reply(
      {required Scenario scenario,
      required String level,
      required List<String> known,
      required List<Map<String, String>> history,
      required bool strict}) async {
    return TutorReply.fromJson(await request({
      'action': 'chat',
      'language': scenario.language,
      'scenario': scenario.generatePrompt(),
      'level': level,
      'known': known,
      'history': history,
      'strict': strict
    }));
  }

  TutorReply offline(Scenario scenario, int turn, String input) {
    final correction = scenario.language != "English"
        ? ""
        : RegExp(r'\bi wants\b', caseSensitive: false).hasMatch(input)
            ? 'I want (not I wants).'
            : RegExp(r'\bi am agree\b', caseSensitive: false).hasMatch(input)
                ? 'I agree (not I am agree).'
                : '';
    return TutorReply(
        scenario.lines[turn.clamp(0, scenario.lines.length - 1).toInt()],
        correction, {
      for (final w in scenario.words)
        w: scenario.meanings[w] ?? translations[w] ?? w
    });
  }
}
