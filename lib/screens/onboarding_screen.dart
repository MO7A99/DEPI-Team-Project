import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/learning_cubit.dart';
import '../models/lesson.dart';
import '../models/languages.dart';
import '../services/ai_service.dart';
import '../core/app_colors.dart';
import '../widgets/heading.dart';
import '../widgets/brand.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  int page = 1;
  bool busy = false;
  final name = TextEditingController();
  final answers = <int, int>{};
  final interests = <String>{};
  String language = 'English';

  List<List<String>> get questions => quizzes[language]!;
  final correct = const [0, 1, 1];
  final titles = const [
    'Velora',
    'Real conversations,\nreal life',
    'Explore new cultures',
    'Track your progress',
  ];
  final subtitles = const [
    'Learn languages. Live the conversation.',
    'Practise real-world scenarios with your personal tutor.',
    'Build useful phrases for the moments that matter.',
    'See your improvement and keep moving forward.',
  ];
  final images = const [
    'assets/images/logo_original.png',
    'assets/images/onboarding_1.jpg',
    'assets/images/onboarding_2.jpg',
    'assets/images/onboarding_3.jpg',
  ];

  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  Future<void> next() async {
    if (page < 7) {
      setState(() => page++);
      return;
    }
    setState(() => busy = true);
    final score = answers.entries.where((entry) => correct[entry.key] == entry.value).length;
    final level = await AiService().assess(
      score,
      [for (var i = 0; i < questions.length; i++) '${questions[i][0]} ${questions[i][answers[i]! + 1]}'],
      language: language,
    );
    if (!mounted) return;
    await context.read<LearningCubit>().setup(name.text.trim(), level, interests.toList(), language: language);
  }

  @override
  Widget build(BuildContext context) {
    final isIntro = page < 4;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 5),
              child: Row(
                children: [
                  if (page > 1)
                    IconButton(
                      onPressed: busy ? null : () => setState(() => page--),
                      icon: const Icon(Icons.arrow_back_rounded),
                    ),
                  const Brand(),
                  const Spacer(),
                  if (page < 4)
                    TextButton(
                      onPressed: () => setState(() => page = 4),
                      child: const Text('Skip'),
                    ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(22, 16, 22, 20),
                children: [
                  if (isIntro) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(27),
                      child: Container(
                        height: 260,
                        width: double.infinity,
                        color: const Color(0xFFE8F3FC),
                        child: page == 1
                            ? Center(child: Image.asset(images[0], width: 230, fit: BoxFit.contain))
                            : Image.asset(images[page - 1], fit: BoxFit.cover),
                      ),
                    ),
                    const SizedBox(height: 28),
                    Text(
                      titles[page - 1],
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      subtitles[page - 1],
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (var i = 1; i < 4; i++)
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            margin: const EdgeInsets.all(4),
                            width: i == page ? 24 : 7,
                            height: 7,
                            decoration: BoxDecoration(
                              color: i == page ? veloraBlue : veloraBlue.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                      ],
                    ),
                  ],
                  if (page == 4) ...[
                    const SizedBox(height: 20),
                    const _StepLabel(step: '01', title: 'Create your profile'),
                    const SizedBox(height: 8),
                    const Text('Your profile stays on this device.', style: TextStyle(color: Color(0xFF7B899A))),
                    const SizedBox(height: 22),
                    TextField(
                      controller: name,
                      onChanged: (_) => setState(() {}),
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        labelText: 'Full name',
                        prefixIcon: Icon(Icons.person_outline_rounded),
                      ),
                    ),
                  ],
                  if (page == 5) ...[
                    const SizedBox(height: 20),
                    const _StepLabel(step: '02', title: 'Choose your language'),
                    const SizedBox(height: 8),
                    const Text('Which language would you like to learn?', style: TextStyle(color: Color(0xFF7B899A))),
                    const SizedBox(height: 18),
                    for (final entry in languages.entries)
                      Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: RadioListTile<String>(
                          secondary: Text(entry.value, style: const TextStyle(fontSize: 25)),
                          title: Text(entry.key, style: const TextStyle(fontWeight: FontWeight.w700)),
                          value: entry.key,
                          groupValue: language,
                          onChanged: (value) => setState(() {
                            language = value!;
                            answers.clear();
                          }),
                        ),
                      ),
                  ],
                  if (page == 6) ...[
                    const SizedBox(height: 20),
                    const _StepLabel(step: '03', title: 'What is your goal?'),
                    const SizedBox(height: 8),
                    const Text('Choose the situations you want to practise.', style: TextStyle(color: Color(0xFF7B899A))),
                    const SizedBox(height: 18),
                    for (final scenario in scenarios)
                      Card(
                        margin: const EdgeInsets.only(bottom: 7),
                        child: CheckboxListTile(
                          secondary: Text(scenario.emoji, style: const TextStyle(fontSize: 24)),
                          title: Text(scenario.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                          subtitle: Text(scenario.description, maxLines: 1, overflow: TextOverflow.ellipsis),
                          value: interests.contains(scenario.title),
                          onChanged: (value) => setState(() {
                            if (value == true) {
                              interests.add(scenario.title);
                            } else {
                              interests.remove(scenario.title);
                            }
                          }),
                        ),
                      ),
                  ],
                  if (page == 7) ...[
                    const SizedBox(height: 20),
                    const _StepLabel(step: '04', title: 'Quick level check'),
                    const SizedBox(height: 8),
                    Text('A short check to estimate your $language level.', style: const TextStyle(color: Color(0xFF7B899A))),
                    for (var i = 0; i < questions.length; i++) ...[
                      const SizedBox(height: 20),
                      Text(questions[i][0], style: const TextStyle(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 7),
                      for (var j = 0; j < 3; j++)
                        Card(
                          margin: const EdgeInsets.only(bottom: 6),
                          child: RadioListTile<int>(
                            title: Text(questions[i][j + 1]),
                            value: j,
                            groupValue: answers[i],
                            onChanged: busy ? null : (value) => setState(() => answers[i] = value!),
                          ),
                        ),
                    ],
                  ],
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 8, 22, 16),
              child: Column(
                children: [
                  if (page >= 4)
                    Text(
                      'STEP ${page - 3} OF 4',
                      style: const TextStyle(fontSize: 10, letterSpacing: 1.3, color: Color(0xFF8290A1), fontWeight: FontWeight.w800),
                    ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: busy ||
                              (page == 4 && name.text.trim().isEmpty) ||
                              (page == 6 && interests.isEmpty) ||
                              (page == 7 && answers.length < 3)
                          ? null
                          : next,
                      child: Text(busy ? 'Checking...' : page == 7 ? 'Start learning' : page == 3 ? 'Get started' : 'Continue'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepLabel extends StatelessWidget {
  final String step;
  final String title;
  const _StepLabel({required this.step, required this.title});

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Container(
            width: 39,
            height: 39,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFE7F2FB),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Text(step, style: const TextStyle(color: Color(0xFF287FC3), fontWeight: FontWeight.w900)),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(title, style: Theme.of(context).textTheme.headlineMedium)),
        ],
      );
}
