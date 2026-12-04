import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/learning_cubit.dart';
import '../models/lesson.dart';
import '../widgets/heading.dart';
import '../widgets/scenario_card.dart';
import '../screens/lesson_details_screen.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onExplore;
  const HomeScreen({required this.onExplore, super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<LearningCubit>();
    final state = cubit.state;
    final recommended = scenarios
        .where((scenario) => state.interests.contains(scenario.title))
        .toList();
    final picks = (recommended.isEmpty ? scenarios : recommended).take(3).toList();
    final firstName = state.name.trim().isEmpty
        ? 'there'
        : state.name.trim().split(' ').first;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'GOOD MORNING',
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 1.7,
                      fontWeight: FontWeight.w900,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Hello, $firstName 👋',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Ready for a little practice today?',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF0E9),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(
                Icons.wb_sunny_rounded,
                color: Color(0xFFE58B53),
                size: 25,
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        _HeroCard(
          language: state.language,
          level: state.level,
          completed: state.completed,
          onTap: onExplore,
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.local_fire_department_rounded,
                iconColor: const Color(0xFFFF795D),
                value: '${cubit.streak} days',
                label: 'Current streak',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.auto_stories_rounded,
                iconColor: const Color(0xFF287FC3),
                value: '${state.words.length}',
                label: 'Words saved',
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        Heading(
          'Explore by category',
          'Pick a situation and start speaking.',
          trailing: TextButton(
            onPressed: onExplore,
            child: const Text('See all'),
          ),
        ),
        const SizedBox(height: 13),
        SizedBox(
          height: 94,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: scenarios.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final scenario = scenarios[index];
              return _CategoryTile(
                emoji: scenario.emoji,
                title: scenario.title,
                onTap: () => openChat(context, scenario),
              );
            },
          ),
        ),
        const SizedBox(height: 26),
        Heading(
          'Picked for you',
          'Lessons based on your interests.',
          trailing: TextButton(onPressed: onExplore, child: const Text('View all')),
        ),
        const SizedBox(height: 13),
        for (final scenario in picks)
          ScenarioCard(
            scenario,
            () => openChat(context, scenario),
            compact: true,
          ),
        const SizedBox(height: 18),
        _ProgressStrip(
          completed: state.completed,
          words: state.words.length,
          onTap: onExplore,
        ),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  final String language;
  final String level;
  final int completed;
  final VoidCallback onTap;

  const _HeroCard({
    required this.language,
    required this.level,
    required this.completed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Container(
        height: 218,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          gradient: const LinearGradient(
            colors: [Color(0xFF1768A8), Color(0xFF54A9D8)],
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF287FC3).withOpacity(0.20),
              blurRadius: 22,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              right: -24,
              top: -15,
              width: 215,
              height: 250,
              child: Opacity(
                opacity: 0.42,
                child: Image.asset(
                  'assets/images/onboarding_2.jpg',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF12558D).withOpacity(0.98),
                      const Color(0xFF1768A8).withOpacity(0.68),
                      Colors.transparent,
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(21, 20, 20, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '$language  •  $level',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'Make today\ncount.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      height: 1.08,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    '$completed lessons completed. Keep your momentum going.',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.88),
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 13),
                  FilledButton(
                    onPressed: onTap,
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF1768A8),
                      minimumSize: const Size(148, 40),
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Start practicing'),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward_rounded, size: 16),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.7)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.11),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: iconColor, size: 21),
            ),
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

class _CategoryTile extends StatelessWidget {
  final String emoji;
  final String title;
  final VoidCallback onTap;

  const _CategoryTile({
    required this.emoji,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          width: 88,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.7)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 24)),
              const SizedBox(height: 7),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      );
}

class _ProgressStrip extends StatelessWidget {
  final int completed;
  final int words;
  final VoidCallback onTap;

  const _ProgressStrip({
    required this.completed,
    required this.words,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            color: const Color(0xFFEAF4FC),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              const Icon(Icons.trending_up_rounded, color: Color(0xFF287FC3), size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your learning journey',
                      style: TextStyle(
                        color: Color(0xFF14203E),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '$completed sessions • $words saved words',
                      style: const TextStyle(
                        color: Color(0xFF66758B),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_rounded, color: Color(0xFF287FC3)),
            ],
          ),
        ),
      );
}
