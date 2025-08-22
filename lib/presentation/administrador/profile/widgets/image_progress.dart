
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../state/profile_state.dart';

class DialogProgressBar extends ConsumerWidget {
  const DialogProgressBar({
    super.key,
    required this.metaData,
  });

  final UploadImageMetadata metaData;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(uploadProgressProvider(metaData));
    return state.when(
      data: (progress) {
        if (progress == 1.0) {
          AppRouter.pop(context);
        }
        return AlertDialog(
          title: Text('Subiendo imagen...', style: context.typography.headlineLarge,),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              LinearProgressIndicator(
                value: progress,
              ),
              GapWidgets.h16,
              Text(
                '${(progress * 100).toStringAsFixed(2)}%',
              ),
            ],
          ),
        );
      },
      error: (_, __) {
        AppRouter.pop(context);
        return const Text('Error');
      },
      loading: () {
        return  AlertDialog(
          title: Text('Subiendo imagen...', style: context.typography.headlineLarge,),
          content: const LinearProgressIndicator(),
        );
      },
    );
  }
}
