import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:material_ui/material_ui.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({super.key, required this.text, required this.isUser, this.imagePaths = const []});
  final String text;
  final bool isUser;
  final List<String> imagePaths;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) => Align(
        alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          // 75% of the list width, but no wider than a comfortable line on desktop.
          constraints: BoxConstraints(maxWidth: math.min(constraints.maxWidth * 0.75, 640)),
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isUser ? scheme.primaryContainer : scheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (imagePaths.isNotEmpty)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final path in imagePaths)
                      Image.file(File(path), height: 120, errorBuilder: (_, _, _) => const Icon(Icons.broken_image)),
                  ],
                ),
              if (text.isNotEmpty) isUser ? SelectableText(text) : _ModelMarkdown(text: text),
            ],
          ),
        ),
      ),
    );
  }
}

/// Renders the model's markdown. Styles come from the app theme because the
/// package reads the legacy flutter/material Theme, which this app does not set.
class _ModelMarkdown extends StatelessWidget {
  const _ModelMarkdown({required this.text});
  final String text;

  MarkdownStyleSheet _styleSheet(TextTheme textTheme) => MarkdownStyleSheet(
    p: textTheme.bodyMedium,
    listBullet: textTheme.bodyMedium,
    h1: textTheme.titleLarge,
    h2: textTheme.titleMedium,
    h3: textTheme.titleSmall,
    code: textTheme.bodyMedium?.copyWith(fontFamily: 'monospace'),
  );

  @override
  Widget build(BuildContext context) {
    return MarkdownBody(
      data: text,
      selectable: true,
      styleSheet: _styleSheet(Theme.of(context).textTheme),
      // Nothing may leave the device: markdown images show their alt text, never a network fetch.
      imageBuilder: (_, _, alt) => Text(alt ?? ''),
    );
  }
}
