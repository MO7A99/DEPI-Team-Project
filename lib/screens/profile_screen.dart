import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/learning_cubit.dart';
import '../models/lesson.dart';
import '../models/languages.dart';
import '../services/ai_service.dart';
import '../widgets/heading.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<LearningCubit>();
    final state = cubit.state;
    return Scaffold(
      appBar: AppBar(title: const Text('Profile & settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1768A8), Color(0xFF62B3DC)],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white70, width: 2),
                  ),
                  child: const Icon(Icons.person_rounded, color: Colors.white, size: 42),
                ),
                const SizedBox(height: 12),
                Text(state.name, style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w900)),
                const SizedBox(height: 4),
                Text('${state.level} learner', style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _ProfileCount(value: '${state.completed}', label: 'Sessions'),
                    Container(width: 1, height: 32, color: Colors.white30, margin: const EdgeInsets.symmetric(horizontal: 25)),
                    _ProfileCount(value: '${state.words.length}', label: 'Words'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Heading('Learning preferences', 'Make Velora feel like your own.'),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: DropdownButtonFormField<String>(
                value: state.language,
                decoration: const InputDecoration(
                  labelText: 'Learning language',
                  prefixIcon: Icon(Icons.language_rounded),
                ),
                items: [
                  for (final language in languages.entries)
                    DropdownMenuItem(
                      value: language.key,
                      child: Text('${language.value}  ${language.key}'),
                    ),
                ],
                onChanged: (value) {
                  if (value != null) cubit.selectLanguage(value);
                },
              ),
            ),
          ),
          Card(
            child: SwitchListTile.adaptive(
              value: state.dark,
              onChanged: (_) => cubit.toggleTheme(),
              secondary: const Icon(Icons.dark_mode_outlined, color: Color(0xFF287FC3)),
              title: const Text('Dark appearance', style: TextStyle(fontWeight: FontWeight.w800)),
              subtitle: const Text('Use a darker colour theme'),
            ),
          ),
          const SizedBox(height: 22),
          const Heading('Your interests', 'Choose the situations you want to practise.'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final scenario in scenarios)
                FilterChip(
                  avatar: Text(scenario.emoji),
                  label: Text(scenario.title),
                  selected: state.interests.contains(scenario.title),
                  onSelected: (selected) {
                    final next = {...state.interests};
                    if (selected) {
                      next.add(scenario.title);
                    } else {
                      next.remove(scenario.title);
                    }
                    cubit.update(state.copyWith(interests: next.toList()));
                  },
                ),
            ],
          ),
          const SizedBox(height: 22),
          const Heading('Privacy & app', 'How your learning data is handled.'),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                const ListTile(
                  leading: Icon(Icons.shield_outlined, color: Color(0xFF287FC3)),
                  title: Text('Encrypted local storage', style: TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text('Your profile, words and progress stay on this device.'),
                ),
                const Divider(height: 1, indent: 56),
                ListTile(
                  leading: const Icon(Icons.cloud_outlined, color: Color(0xFF287FC3)),
                  title: const Text('AI connection', style: TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(AiService().configured ? 'AI endpoint configured' : 'Offline practice available'),
                ),
                const Divider(height: 1, indent: 56),
                const ListTile(
                  leading: Icon(Icons.info_outline_rounded, color: Color(0xFF287FC3)),
                  title: Text('About Velora', style: TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text('Learn languages. Live the conversation.'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileCount extends StatelessWidget {
  final String value;
  final String label;
  const _ProfileCount({required this.value, required this.label});

  @override
  Widget build(BuildContext context) => Column(
        children: [
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
        ],
      );
}
