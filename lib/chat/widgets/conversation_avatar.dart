import 'package:flutter_boring_avatars/flutter_boring_avatars.dart';
import 'package:material_ui/material_ui.dart';

/// The avatar of a conversation, drawn from its uuid.
class ConversationAvatar extends StatelessWidget {
  const ConversationAvatar({super.key, required this.uuid, required this.size});
  final String uuid;
  final double size;

  @override
  Widget build(BuildContext context) =>
      SizedBox.square(dimension: size, child: BoringAvatar(name: uuid, shape: const OvalBorder()));
}
