import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../conversation_view_model.dart';
import '../image_picking.dart';

class Composer extends ConsumerStatefulWidget {
  const Composer({super.key, required this.conversationId, required this.state});
  final int conversationId;
  final ConversationState state;

  @override
  ConsumerState<Composer> createState() => _ComposerState();
}

class _ComposerState extends ConsumerState<Composer> {
  final TextEditingController _controller = TextEditingController();

  ConversationViewModel get _vm => ref.read(conversationViewModelProvider(widget.conversationId).notifier);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _controller.text;
    _controller.clear();
    await _vm.send(text);
  }

  Future<void> _pick({required bool fromCamera}) async {
    for (final path in await pickImagePaths(fromCamera: fromCamera)) {
      await _vm.attachImage(path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = widget.state;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          if (state.pendingImagePaths.isNotEmpty) _PendingImages(paths: state.pendingImagePaths, onRemove: _vm.removePendingImage),
          Row(children: [
            IconButton(
              tooltip: l10n.attachImage,
              icon: const Icon(Icons.image_outlined),
              onPressed: state.canAttachImage ? () => _pick(fromCamera: false) : null,
            ),
            if (canTakePhoto)
              IconButton(
                tooltip: l10n.takePhoto,
                icon: const Icon(Icons.photo_camera_outlined),
                onPressed: state.canAttachImage ? () => _pick(fromCamera: true) : null,
              ),
            Expanded(
              child: TextField(
                controller: _controller,
                minLines: 1,
                maxLines: 5,
                decoration: InputDecoration(hintText: l10n.messageHint, border: const OutlineInputBorder()),
                onSubmitted: state.isGenerating ? null : (_) => _send(),
              ),
            ),
            state.isGenerating
                ? IconButton(tooltip: l10n.stop, icon: const Icon(Icons.stop_circle_outlined), onPressed: _vm.stop)
                : IconButton(tooltip: l10n.send, icon: const Icon(Icons.send), onPressed: _send),
          ]),
        ]),
      ),
    );
  }
}

class _PendingImages extends StatelessWidget {
  const _PendingImages({required this.paths, required this.onRemove});
  final List<String> paths;
  final void Function(String path) onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SizedBox(
      height: 72,
      child: ListView(scrollDirection: Axis.horizontal, children: [
        for (final path in paths)
          Stack(children: [
            Padding(padding: const EdgeInsets.all(4), child: Image.file(File(path), height: 64)),
            IconButton(tooltip: l10n.removeImage, icon: const Icon(Icons.close), onPressed: () => onRemove(path)),
          ]),
      ]),
    );
  }
}
