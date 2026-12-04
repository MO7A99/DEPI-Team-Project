import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/learning_cubit.dart';
import '../cubits/chat_cubit.dart';
import '../models/lesson.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/chat_input.dart';

class ChatScreen extends StatefulWidget {
  final Scenario scenario;
  const ChatScreen({required this.scenario, super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final input = TextEditingController();
  final scroll = ScrollController();
  bool finished = false;

  @override
  void dispose() {
    input.dispose();
    scroll.dispose();
    super.dispose();
  }

  void send() {
    final text = input.text;
    if (text.trim().isEmpty) return;
    input.clear();
    context.read<ChatCubit>().send(text);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChatCubit, ChatState>(
      listener: (context, state) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (scroll.hasClients) {
            scroll.animateTo(
              scroll.position.maxScrollExtent,
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOut,
            );
          }
        });
      },
      builder: (context, state) => Scaffold(
        appBar: AppBar(
          titleSpacing: 0,
          title: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFFE4F2FC),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(Icons.auto_awesome_rounded, color: Color(0xFF287FC3)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.scenario.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                    Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: state.error.isNotEmpty ? Colors.red : state.offline || state.loading || state.reply == null ? const Color(0xFFE5A23D) : const Color(0xFF36A77B),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          state.offline ? 'Offline practice' : state.error.isNotEmpty ? 'AI unavailable' : state.loading ? 'Connecting to Gemini...' : state.reply == null ? 'Gemini AI tutor' : 'Gemini AI · reply received',
                          style: const TextStyle(fontSize: 10, color: Color(0xFF7B899A)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: finished ||
                      state.loading ||
                      !state.messages.any((message) => message['role'] == 'user') ||
                      state.error.isNotEmpty
                  ? null
                  : () async {
                      setState(() => finished = true);
                      await context.read<LearningCubit>().finish();
                      if (context.mounted) Navigator.pop(context);
                    },
              child: const Text('Finish'),
            ),
            const SizedBox(width: 7),
          ],
        ),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 11),
              color: Theme.of(context).colorScheme.surface,
              child: Row(
                children: [
                  const Icon(Icons.tips_and_updates_outlined, color: Color(0xFF287FC3), size: 17),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Take your time. Mistakes are part of learning.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                controller: scroll,
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
                children: [
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF4FC),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'PRACTICE SESSION',
                        style: TextStyle(
                          color: const Color(0xFF287FC3),
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  for (final message in state.messages)
                    ChatBubble(
                      text: message['text']!,
                      isUser: message['role'] == 'user',
                    ),
                  if (state.loading)
                    const Padding(
                      padding: EdgeInsets.all(12),
                      child: Row(
                        children: [
                          SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
                          SizedBox(width: 10),
                          Text('Preparing your reply...', style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  if (state.reply != null && state.reply!.correction.isNotEmpty)
                    _FeedbackCard(
                      icon: Icons.lightbulb_outline_rounded,
                      title: 'Language tip',
                      body: state.reply!.correction,
                      color: const Color(0xFFFFF4E7),
                      foreground: const Color(0xFF9B642A),
                    ),
                  if (state.reply != null && state.reply!.words.isNotEmpty)
                    Container(
                      margin: const EdgeInsets.only(top: 9),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(19),
                        border: Border.all(color: Theme.of(context).dividerColor),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Useful words', style: TextStyle(fontWeight: FontWeight.w800)),
                          const SizedBox(height: 4),
                          const Text('Tap a word to save it.', style: TextStyle(fontSize: 11, color: Color(0xFF8492A5))),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 7,
                            runSpacing: 7,
                            children: [
                              for (final entry in state.reply!.words.entries)
                                ActionChip(
                                  avatar: Icon(
                                    context.watch<LearningCubit>().state.words.containsKey(entry.key)
                                        ? Icons.check_rounded
                                        : Icons.add_rounded,
                                    size: 15,
                                  ),
                                  label: Text('${entry.key} · ${entry.value}'),
                                  onPressed: () async {
                                    await context.read<LearningCubit>().saveWord(entry.key, entry.value);
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('${entry.key} saved to vocabulary')),
                                      );
                                    }
                                  },
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  if (state.error.isNotEmpty)
                    _FeedbackCard(
                      icon: Icons.wifi_off_rounded,
                      title: 'Connection unavailable',
                      body: state.error,
                      color: const Color(0xFFFFEEEE),
                      foreground: const Color(0xFFAA4A4A),
                    ),
                  if (state.error.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Wrap(
                        spacing: 9,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () => context.read<ChatCubit>().retry(),
                            icon: const Icon(Icons.refresh_rounded),
                            label: const Text('Retry'),
                          ),
                          FilledButton.tonalIcon(
                            onPressed: () => context.read<ChatCubit>().retry(offline: true),
                            icon: const Icon(Icons.wifi_off_rounded),
                            label: const Text('Go offline'),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            ChatInput(
              controller: input,
              arabic: widget.scenario.language == "Arabic",
              enabled: !state.loading && state.error.isEmpty && !finished,
              onSend: send,
            ),
          ],
        ),
      ),
    );
  }
}

class _FeedbackCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  final Color color;
  final Color foreground;

  const _FeedbackCard({
    required this.icon,
    required this.title,
    required this.body,
    required this.color,
    required this.foreground,
  });

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(17)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: foreground, size: 19),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(color: foreground, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 4),
                  Text(body, style: TextStyle(color: foreground, fontSize: 12, height: 1.4)),
                ],
              ),
            ),
          ],
        ),
      );
}
