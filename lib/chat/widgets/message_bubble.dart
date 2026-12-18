import 'dart:io';

import 'package:material_ui/material_ui.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.text, required this.isUser, this.imagePaths = const []});
  final String text;
  final bool isUser;
  final List<String> imagePaths;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 640),
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isUser ? scheme.primaryContainer : scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (imagePaths.isNotEmpty)
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final path in imagePaths)
                Image.file(File(path), height: 120, errorBuilder: (_, _, _) => const Icon(Icons.broken_image)),
            ]),
          if (text.isNotEmpty) SelectableText(text),
        ]),
      ),
    );
  }
}
