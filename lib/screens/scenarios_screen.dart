import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/learning_cubit.dart';
import '../models/lesson.dart';
import '../services/ai_service.dart';
import '../widgets/heading.dart';
import '../widgets/scenario_card.dart';
import '../screens/lesson_details_screen.dart';

class ScenariosScreen extends StatefulWidget {
  const ScenariosScreen({super.key});

  @override
  State<ScenariosScreen> createState() => _ScenariosScreenState();
}

class _ScenariosScreenState extends State<ScenariosScreen> {
  bool offline = false;
  bool strict = false;
  String search = '';

  @override
  Widget build(BuildContext context) {
    final learning = context.watch<LearningCubit>().state;
    final available = scenarios.where((scenario) {
      return scenario.title.toLowerCase().contains(search.toLowerCase()) ||
          scenario.description.toLowerCase().contains(search.toLowerCase());
    }).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      children: [
        const Heading(
          'Find your situation',
          'Choose a real-life moment to practise.',
        ),
        const SizedBox(height: 18),
        TextField(
          onChanged: (value) => setState(() => search = value),
          decoration: const InputDecoration(
            hintText: 'Search scenarios',
            prefixIcon: Icon(Icons.search_rounded),
            suffixIcon: Icon(Icons.tune_rounded),
          ),
        ),
        const SizedBox(height: 17),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Theme.of(context).dividerColor),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(Icons.wifi_off_rounded, color: Color(0xFF287FC3)),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Offline practice', style: TextStyle(fontWeight: FontWeight.w800)),
                        Text('Use ready-made conversations', style: TextStyle(fontSize: 11, color: Color(0xFF7A8798))),
                      ],
                    ),
                  ),
                  Switch.adaptive(
                    value: offline,
                    onChanged: (value) => setState(() => offline = value),
                  ),
                ],
              ),
              const Divider(height: 18),
              Row(
                children: [
                  const Icon(Icons.auto_awesome_rounded, color: Color(0xFFFF795D)),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Known vocabulary only', style: TextStyle(fontWeight: FontWeight.w800)),
                        Text('AI mode only', style: TextStyle(fontSize: 11, color: Color(0xFF7A8798))),
                      ],
                    ),
                  ),
                  Switch.adaptive(
                    value: strict,
                    onChanged: offline || !AiService().configured
                        ? null
                        : (value) => setState(() => strict = value),
                  ),
                ],
              ),
              if (offline)
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(left: 34, top: 4),
                    child: Text('You are using built-in lessons.', style: TextStyle(fontSize: 11, color: Color(0xFF287FC3))),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Heading(
          'All scenarios',
          '${available.length} situations to explore',
        ),
        const SizedBox(height: 12),
        if (strict && !offline && learning.words.isEmpty)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3EC),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Text(
              'Save some vocabulary first to use this mode.',
              style: TextStyle(color: Color(0xFF9C573F), fontSize: 12),
            ),
          ),
        for (final scenario in available)
          ScenarioCard(
            scenario,
            () {
              if (strict && !offline && AiService().configured && learning.words.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Save some vocabulary first.')),
                );
                return;
              }
              openChat(context, scenario, offline: offline, strict: strict && !offline);
            },
          ),
        if (available.isEmpty)
          const Padding(
            padding: EdgeInsets.all(30),
            child: Center(child: Text('No scenarios match your search.')),
          ),
      ],
    );
  }
}
