import 'package:flutter/material.dart';

class ChatInput extends StatelessWidget {
  final TextEditingController controller;
  final bool enabled;
  final bool arabic;
  final VoidCallback onSend;

  const ChatInput({
    super.key,
    required this.controller,
    required this.enabled,
    this.arabic = false,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) => SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            border: Border(top: BorderSide(color: Theme.of(context).dividerColor)),
          ),
          child: Row(
            children: [
              Expanded(
                child: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: controller,
                  builder: (context, value, child) => TextField(
                  controller: controller,
                  enabled: enabled,
                  maxLength: 500,
                  keyboardType: TextInputType.text,
                  textDirection: arabic || RegExp(r"[\u0600-\u06FF]").hasMatch(controller.text) ? TextDirection.rtl : TextDirection.ltr,
                  textAlign: TextAlign.start,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: arabic ? 'اكتب ردك هنا...' : 'Write your reply...',
                    counterText: '',
                    prefixIcon: Icon(Icons.edit_outlined),
                    contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 13),
                  ),
                  onSubmitted: (_) {
                    if (enabled) onSend();
                  },
                ),
                ),
              ),
              const SizedBox(width: 9),
              SizedBox(
                height: 51,
                width: 51,
                child: IconButton.filled(
                  onPressed: enabled ? onSend : null,
                  icon: const Icon(Icons.arrow_upward_rounded),
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFF287FC3),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
}
