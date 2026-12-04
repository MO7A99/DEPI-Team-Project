import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/learning_cubit.dart';
import '../cubits/chat_cubit.dart';
import '../models/lesson.dart';
import '../models/languages.dart';
import '../services/ai_service.dart';
import '../widgets/scenario_photo.dart';
import '../widgets/heading.dart';
import '../screens/chat_screen.dart';

void openChat(BuildContext context, Scenario scenario, {bool offline = false, bool strict = false}) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => LessonDetailsScreen(
        scenario: localizedScenario(scenario, context.read<LearningCubit>().state.language),
        offline: offline,
        strict: strict,
      ),
    ),
  );
}

void startChat(BuildContext context, Scenario scenario, {bool offline = false, bool strict = false}) {
  final profile = context.read<LearningCubit>().state;
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => BlocProvider(
        create: (_) => ChatCubit(
          AiService(),
          scenario,
          profile.level,
          profile.words.keys.toList(),
          offline: offline,
          strict: strict,
        )..start(),
        child: ChatScreen(scenario: scenario),
      ),
    ),
  );
}

class LessonDetailsScreen extends StatelessWidget {
  final Scenario scenario;
  final bool offline;
  final bool strict;

  const LessonDetailsScreen({
    super.key,
    required this.scenario,
    this.offline = false,
    this.strict = false,
  });

  @override
  Widget build(BuildContext context) => Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 275,
              pinned: true,
              foregroundColor: Colors.white,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  scenario.title,
                  style: const TextStyle(fontWeight: FontWeight.w900, shadows: [Shadow(color: Colors.black45, blurRadius: 8)]),
                ),
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    ScenarioPhoto(scenario: scenario, height: 275),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.black12, Colors.transparent, Colors.black54],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  Text(
                    '${scenario.language}  •  ${scenario.context}',
                    style: const TextStyle(color: Color(0xFF287FC3), fontWeight: FontWeight.w800, fontSize: 12),
                  ),
                  const SizedBox(height: 9),
                  Heading(scenario.description, 'A short guided conversation in a realistic setting.'),
                  const SizedBox(height: 22),
                  const Text('WHAT YOU WILL PRACTISE', style: TextStyle(fontSize: 10, letterSpacing: 1.3, fontWeight: FontWeight.w900, color: Color(0xFF7C8A9B))),
                  const SizedBox(height: 11),
                  for (final item in [
                    ('Interactive dialogue', Icons.chat_bubble_outline_rounded),
                    ('Useful vocabulary', Icons.bookmark_border_rounded),
                    ('Grammar feedback', Icons.lightbulb_outline_rounded),
                  ])
                    Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: Icon(item.$2, color: const Color(0xFF287FC3)),
                        title: Text(item.$1, style: const TextStyle(fontWeight: FontWeight.w700)),
                        trailing: const Icon(Icons.check_circle_rounded, color: Color(0xFF35A27A)),
                      ),
                    ),
                  const SizedBox(height: 15),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAF4FC),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.auto_awesome_rounded, color: Color(0xFF287FC3)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            offline
                                ? 'Ready-made dialogue is available for offline practice.'
                                : !AiService().configured ? 'AI URL missing. Configure the backend or select offline practice.' : 'You can practise with the Gemini AI tutor.',
                            style: const TextStyle(color: Color(0xFF315B7B), fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: () => startChat(context, scenario, offline: offline, strict: strict),
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text('Start conversation'),
                  ),
                ]),
              ),
            ),
          ],
        ),
      );
}
