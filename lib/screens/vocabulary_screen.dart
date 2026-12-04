import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubits/learning_cubit.dart';
import '../widgets/heading.dart';
import '../widgets/hero_art.dart';

class VocabularyScreen extends StatefulWidget {
  const VocabularyScreen({super.key});

  @override
  State<VocabularyScreen> createState() => _VocabularyScreenState();
}

class _VocabularyScreenState extends State<VocabularyScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final allWords = context.watch<LearningCubit>().state.words.entries.toList();
    final words = allWords.where((entry) =>
        '${entry.key} ${entry.value}'.toLowerCase().contains(query.toLowerCase())).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      children: [
        const Heading('My vocabulary', 'Small words. Big progress.'),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1768A8), Color(0xFF62B3DC)],
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
            ),
            borderRadius: BorderRadius.circular(23),
          ),
          child: Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Your word bank', style: TextStyle(color: Colors.white70, fontSize: 12)),
                    SizedBox(height: 4),
                    Text('Keep every\nnew word close.', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, height: 1.12)),
                  ],
                ),
              ),
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.16),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${allWords.length}',
                    style: const TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.w900),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        if (allWords.isNotEmpty)
          FilledButton.tonalIcon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => Flashcards(words: allWords)),
            ),
            icon: const Icon(Icons.style_rounded),
            label: const Text('Review with flashcards'),
          ),
        const SizedBox(height: 14),
        TextField(
          onChanged: (value) => setState(() => query = value),
          decoration: const InputDecoration(
            hintText: 'Search your saved words',
            prefixIcon: Icon(Icons.search_rounded),
          ),
        ),
        const SizedBox(height: 18),
        Heading('Saved words', '${words.length} words in your collection'),
        const SizedBox(height: 10),
        if (words.isEmpty)
          Container(
            padding: const EdgeInsets.all(26),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Theme.of(context).dividerColor),
            ),
            child: Column(
              children: [
                const HeroArt(Icons.menu_book_rounded),
                const SizedBox(height: 12),
                const Text('Your word list is waiting', style: TextStyle(fontWeight: FontWeight.w800)),
                const SizedBox(height: 5),
                Text(
                  query.isEmpty
                      ? 'Save useful words while practising a lesson.'
                      : 'No words match your search.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        for (final entry in words)
          Card(
            margin: const EdgeInsets.only(bottom: 9),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              leading: Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF4FC),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.bookmark_rounded, color: Color(0xFF287FC3)),
              ),
              title: Text(entry.key, style: const TextStyle(fontWeight: FontWeight.w800)),
              subtitle: Text(entry.value),
              trailing: IconButton(
                tooltip: 'Remove word',
                onPressed: () => context.read<LearningCubit>().removeWord(entry.key),
                icon: const Icon(Icons.delete_outline_rounded),
              ),
            ),
          ),
      ],
    );
  }
}

class Flashcards extends StatefulWidget {
  final List<MapEntry<String, String>> words;
  const Flashcards({super.key, required this.words});

  @override
  State<Flashcards> createState() => _FlashcardsState();
}

class _FlashcardsState extends State<Flashcards> {
  int index = 0;
  bool revealed = false;

  @override
  Widget build(BuildContext context) {
    final word = widget.words[index];
    return Scaffold(
      appBar: AppBar(title: const Text('Flashcard review')),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 24),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: (index + 1) / widget.words.length,
                      minHeight: 7,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text('${index + 1}/${widget.words.length}'),
              ],
            ),
            const SizedBox(height: 20),
            Text('TAP THE CARD TO REVEAL', style: Theme.of(context).textTheme.labelSmall?.copyWith(letterSpacing: 1.4)),
            Expanded(
              child: Center(
                child: GestureDetector(
                  onTap: () => setState(() => revealed = !revealed),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 280),
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(scale: animation, child: child),
                    ),
                    child: Container(
                      key: ValueKey('$index-$revealed'),
                      width: double.infinity,
                      height: 300,
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF1768A8), Color(0xFF62B3DC)],
                          begin: Alignment.bottomLeft,
                          end: Alignment.topRight,
                        ),
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(color: const Color(0xFF287FC3).withOpacity(0.2), blurRadius: 25, offset: const Offset(0, 12)),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(revealed ? Icons.translate_rounded : Icons.lightbulb_outline_rounded, color: Colors.white70, size: 34),
                          const SizedBox(height: 22),
                          Text(
                            revealed ? word.value : word.key,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            revealed ? 'Meaning' : 'Tap to see the meaning',
                            style: const TextStyle(color: Colors.white70, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: index == 0
                        ? null
                        : () => setState(() { index--; revealed = false; }),
                    child: const Text('Previous'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: index == widget.words.length - 1
                        ? () => Navigator.pop(context)
                        : () => setState(() { index++; revealed = false; }),
                    child: Text(index == widget.words.length - 1 ? 'Done' : 'Next'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
