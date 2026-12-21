import 'package:material_ui/material_ui.dart';

import '../../app/env.dart';
import '../../l10n/app_localizations.dart';
import '../format_gb.dart';
import 'setup_layout.dart';

/// Step 1: tells a parent what Golly is and asks for their consent.
class WelcomeStep extends StatefulWidget {
  const WelcomeStep({super.key, required this.isConsentGiven, required this.onAccepted});
  final bool isConsentGiven;
  final VoidCallback onAccepted;

  @override
  State<WelcomeStep> createState() => _WelcomeStepState();
}

class _WelcomeStepState extends State<WelcomeStep> {
  late bool _isTicked = widget.isConsentGiven;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SetupLayout(
      step: 1,
      title: l10n.welcomeTitle,
      aboveAction: CheckboxListTile(
        value: _isTicked,
        onChanged: (value) => setState(() => _isTicked = value ?? false),
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: EdgeInsets.zero,
        title: Text(l10n.consentLabel, style: Theme.of(context).textTheme.bodyMedium),
      ),
      action: FilledButton(onPressed: _isTicked ? widget.onAccepted : null, child: Text(l10n.next)),
      children: [
        Text(l10n.welcomeBody),
        _InfoTile(
          title: l10n.modelInfoTitle,
          paragraphs: [
            l10n.modelInfoBody,
            l10n.modelInfoFile(Env.modelFileName),
            if (Env.modelSizeBytes > 0) l10n.modelInfoSize(formatFileSizeGb(Env.modelSizeBytes)),
          ],
        ),
        _InfoTile(title: l10n.instructionsTitle, paragraphs: [l10n.instructionsBody, Env.systemInstruction]),
      ],
    );
  }
}

/// Opens its text in a bottom sheet.
class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.title, required this.paragraphs});
  final String title;
  final List<String> paragraphs;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    clipBehavior: Clip.antiAlias,
    child: ListTile(
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        showDragHandle: true,
        builder: (_) => _InfoSheet(title: title, paragraphs: paragraphs),
      ),
    ),
  );
}

class _InfoSheet extends StatelessWidget {
  const _InfoSheet({required this.title, required this.paragraphs});
  final String title;
  final List<String> paragraphs;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 12,
                children: [for (final paragraph in paragraphs) Text(paragraph)],
              ),
            ),
          ),
          FilledButton(onPressed: () => Navigator.pop(context), child: Text(AppLocalizations.of(context).close)),
        ],
      ),
    ),
  );
}
