import 'package:flutter/material.dart';

import 'spin_animation.dart';


class FullLoaderScreen extends StatelessWidget {
  const FullLoaderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;
    final loading = ValueNotifier(false);
    return Scaffold(
      body: Stack(
        children: [
          ModalBarrier(
            dismissible: false,
            //color: colors.onInverseSurface.withOpacity(0.6), // Ajusta la opacidad según necesites
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SpinKitDemo(
                  loading: loading,
                ),
                const SizedBox(height: 10),
                Text("Cargando, un momento",
                    style: textStyle.bodySmall!.copyWith(
                        color: Colors.white, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
