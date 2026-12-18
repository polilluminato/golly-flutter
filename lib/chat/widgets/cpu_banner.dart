import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

class CpuBanner extends StatelessWidget {
  const CpuBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.tertiaryContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(children: [
          const Icon(Icons.speed),
          const SizedBox(width: 12),
          Expanded(child: Text(AppLocalizations.of(context).cpuBanner)),
        ]),
      ),
    );
  }
}
