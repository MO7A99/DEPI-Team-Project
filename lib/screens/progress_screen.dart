import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/learning_cubit.dart';
import '../widgets/heading.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<LearningCubit>().state;
    final activity = state.activity;
    final now = DateTime.now();
    final lastSeven = List.generate(7, (index) {
      final date = DateTime(now.year, now.month, now.day - (6 - index));
      final key = '${date.year}-${date.month}-${date.day}';
      return MapEntry(date, activity[key] ?? 0);
    });
    final maxValue = lastSeven.fold<int>(1, (max, item) => item.value > max ? item.value : max);
    final progress = (state.completed / 10).clamp(0.0, 1.0).toDouble();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      children: [
        const Heading('Your progress', 'Every little session moves you forward.'),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(21),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1768A8), Color(0xFF62B3DC)],
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('YOUR LEARNING MILESTONE', style: TextStyle(color: Colors.white70, fontSize: 10, letterSpacing: 1.2, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 9),
                    Text('${state.completed} sessions', style: const TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 4),
                    const Text('Keep showing up. It adds up.', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
              ),
              SizedBox(
                width: 78,
                height: 78,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 7,
                      backgroundColor: Colors.white24,
                      valueColor: const AlwaysStoppedAnimation(Colors.white),
                    ),
                    Center(
                      child: Text(
                        '${(progress * 100).round()}%',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            Expanded(child: _MetricCard(icon: Icons.bookmark_added_rounded, value: '${state.words.length}', label: 'Words saved', color: const Color(0xFF287FC3))),
            const SizedBox(width: 10),
            Expanded(child: _MetricCard(icon: Icons.local_fire_department_rounded, value: '${context.read<LearningCubit>().streak}', label: 'Day streak', color: const Color(0xFFFF795D))),
          ],
        ),
        const SizedBox(height: 25),
        const Heading('Weekly activity', 'Your practice sessions over the last 7 days.'),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 14),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: Theme.of(context).dividerColor),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (final item in lastSeven)
                Expanded(
                  child: Column(
                    children: [
                      Text('${item.value}', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 7),
                      Container(
                        height: 82,
                        alignment: Alignment.bottomCenter,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 450),
                          width: 18,
                          height: item.value == 0 ? 7 : 14 + (item.value / maxValue) * 62,
                          decoration: BoxDecoration(
                            color: item.value == 0 ? const Color(0xFFE6EDF5) : const Color(0xFF287FC3),
                            borderRadius: BorderRadius.circular(9),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        const ['M', 'T', 'W', 'T', 'F', 'S', 'S'][item.key.weekday - 1],
                        style: const TextStyle(fontSize: 10, color: Color(0xFF8492A5), fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const Heading('Achievements', 'Celebrate each milestone.'),
        const SizedBox(height: 12),
        for (final milestone in [1, 5, 10])
          _AchievementTile(
            sessions: milestone,
            unlocked: state.completed >= milestone,
          ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _MetricCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(19),
          border: Border.all(color: Theme.of(context).dividerColor),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value, style: Theme.of(context).textTheme.titleLarge),
                  Text(label, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      );
}

class _AchievementTile extends StatelessWidget {
  final int sessions;
  final bool unlocked;
  const _AchievementTile({required this.sessions, required this.unlocked});

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.only(bottom: 9),
        child: ListTile(
          leading: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: unlocked ? const Color(0xFFFFF2D9) : const Color(0xFFF0F3F7),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.emoji_events_rounded,
              color: unlocked ? const Color(0xFFD99B2B) : const Color(0xFF9AA7B7),
            ),
          ),
          title: Text('$sessions completed sessions', style: const TextStyle(fontWeight: FontWeight.w800)),
          subtitle: Text(unlocked ? 'Achievement unlocked' : 'Keep practising to unlock'),
          trailing: Icon(
            unlocked ? Icons.check_circle_rounded : Icons.lock_outline_rounded,
            color: unlocked ? const Color(0xFF2B9A75) : Colors.grey,
          ),
        ),
      );
}
