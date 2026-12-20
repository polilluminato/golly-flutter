import 'package:flutter_boring_avatars/flutter_boring_avatars.dart';
import 'package:material_ui/material_ui.dart';

/// The avatar of a conversation, drawn from its uuid: a beam face on a rounded square.
class ConversationAvatar extends StatelessWidget {
  const ConversationAvatar({super.key, required this.uuid, required this.size});
  final String uuid;
  final double size;

  // Pastel palette of the boring-avatars demo.
  static const _palette = BoringAvatarPalette([
    Color(0xffffa8a8),
    Color(0xffffd8a8),
    Color(0xffdcffa8),
    Color(0xffa8e0ff),
    Color(0xffd8aeff),
  ]);

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: BoringAvatar(
      name: uuid,
      type: BoringAvatarType.beam,
      palette: _palette,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(size / 5)),
    ),
  );
}
