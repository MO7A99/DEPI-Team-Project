import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
  final String text;
  final bool isUser;

  const ChatBubble({super.key, required this.text, required this.isUser});

  @override
  Widget build(BuildContext context) {
    final background = isUser
        ? const Color(0xFF287FC3)
        : Theme.of(context).colorScheme.surface;
    final foreground = isUser
        ? Colors.white
        : Theme.of(context).colorScheme.onSurface;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUser) ...[
            Container(
              width: 31,
              height: 31,
              decoration: const BoxDecoration(
                color: Color(0xFFE4F2FC),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.auto_awesome_rounded, color: Color(0xFF287FC3), size: 17),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(19),
                  topRight: const Radius.circular(19),
                  bottomLeft: Radius.circular(isUser ? 19 : 5),
                  bottomRight: Radius.circular(isUser ? 5 : 19),
                ),
                border: isUser ? null : Border.all(color: Theme.of(context).dividerColor),
                boxShadow: isUser
                    ? [
                        BoxShadow(
                          color: const Color(0xFF287FC3).withOpacity(0.13),
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        ),
                      ]
                    : null,
              ),
              child: Text(
                text,
                textDirection: RegExp(r"[\u0600-\u06FF]").hasMatch(text) ? TextDirection.rtl : TextDirection.ltr,
                textAlign: TextAlign.start,
                style: TextStyle(color: foreground, fontSize: 14, height: 1.4),
              ),
            ),
          ),
          if (isUser) const SizedBox(width: 39),
        ],
      ),
    );
  }
}
