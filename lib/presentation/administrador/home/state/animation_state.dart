import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../facturacion/state/detalle_factura_state.dart';
final animationTriggerProvider = StateNotifierProvider<AnimationTriggerNotifier, bool>(
  (ref) => AnimationTriggerNotifier(ref),
);

class AnimationTriggerNotifier extends StateNotifier<bool> {
  AnimationTriggerNotifier(this.ref) : super(false) {
    ref.listen<List>(productosSeleccionadosProvider, (previous, next) {
      if (next.isNotEmpty) {
        _startAnimation();
      } else {
        _stopAnimation();
      }
    });
  }

  final Ref ref;
  AnimationController? _controller;

  void _startAnimation() {
    if (_controller != null && !_controller!.isAnimating) {
      state = true;
      _controller!.repeat(reverse: true);
    }
  }

  void _stopAnimation() {
    if (_controller != null && _controller!.isAnimating) {
      _controller!.stop();
      state = false;
    }
  }

  void attachAnimationController(AnimationController controller) {
    // Solo asigna el controlador si aún no está inicializado
    _controller ??= controller;
  }

  @override
  void dispose() {
    _stopAnimation();
    _controller?.dispose();
    super.dispose();
  }
}