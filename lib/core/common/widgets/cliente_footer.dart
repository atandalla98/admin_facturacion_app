
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class ClienteFooter extends ConsumerWidget {
  const ClienteFooter({
    super.key,
    required this.clienteUid,
    required this.onTapEnable,
    this.onReshare,
    this.onToggleLike,
  });

  final String clienteUid;
  final bool onTapEnable;
  final VoidCallback? onReshare;
  final VoidCallback? onToggleLike;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;

    const postLikesCount = 0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Comentarios
        IconButton(
          icon: const Icon(Icons.mode_comment_outlined),
          onPressed: onTapEnable
              ? () {
                  // Acción de comentarios
                }
              : null,
        ),
        // Recompartir
        IconButton(
          icon: const Icon(Icons.repeat),
          onPressed: onReshare,
        ),
        // Me gusta
        IconButton(
          icon: Icon(
            Icons.favorite_border,
            color: colors.primary,
          ),
          onPressed: onToggleLike,
        ),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 50),
          transitionBuilder: (
            Widget child,
            Animation<double> animation,
          ) {
            return ScaleTransition(
              scale: animation,
              child: child,
            );
          },
          child: TextButton.icon(
            key: const ValueKey<int>(postLikesCount),
            icon: const Icon(
              Icons.favorite,
              color: Colors.red,
            ),
            label: const Text('$postLikesCount'),
            onPressed: onToggleLike,
          ),
        ),
      ],
    );
  }
}