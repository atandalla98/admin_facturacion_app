
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class VisualView extends StatelessWidget {
  final String label;
  final double size;
  const VisualView({super.key, required this.label, this.size = 80});

  @override
  Widget build(BuildContext context) {
    // create our stylish text:
    Widget title = Text(
      label,
      style: TextStyle(
        fontWeight: FontWeight.w900,
        fontSize: size,
        color: Color(0xFF666870),
        height: 0.9,
        letterSpacing: -5,
      ),
    );

    // add a rainbow gradient:
    // I'm lazy so I'll just apply a ShimmerEffect, use a ValueAdapter to
    // pause it half way, and let it handle the details
    title = title.animate(adapter: ValueAdapter(0.5)).shimmer(
      colors: [
        const Color(0xFFCCCC00), // Amarillo más oscuro
        const Color(0xFF008000), // Verde más oscuro
        const Color(0xFF008888), // Cyan más oscuro
        const Color(0xFF0022AA), // Azul más oscuro
        const Color(0xFF880088), // Magenta más oscuro
        const Color(0xFF880000), // Rojo más oscuro
        const Color(0xFFCCCC00), // Amarillo más oscuro
      ],
    );

    // sequence some visual effects
    title = title
        .animate(onPlay: (controller) => controller.repeat(reverse: true))
        .saturate(delay: 1.seconds, duration: 2.seconds)
        .then() // set baseline time to previous effect's end time
        .tint(color: const Color(0xFF80DDFF))
        .then()
        .blurXY(end: 24)
        .fadeOut();

    return Padding(padding: const EdgeInsets.all(24), child: title);
  }
}

class VisualViewTitle extends StatelessWidget {
  final double size;
  const VisualViewTitle({super.key, this.size = 60});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: ShaderMask(
        shaderCallback: (Rect bounds) {
          return const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(255, 104, 149, 185), // Celeste metálico claro
              Color(0xFF5E81AC), // Azul acero vibrante
              // Color(0xFF2E3440), // Azul oscuro profundo con efecto metalizado
            ],
            stops: [0.2, 0.8], // Define cómo se mezclan los colores
          ).createShader(bounds);
        },
        blendMode: BlendMode.srcIn, // Aplica el gradiente solo al texto
        child: Text(
          'TickeTron',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: size,
            letterSpacing: -1.5,
            color: Colors.white, // Base del texto (invisible por ShaderMask)
            shadows: [
              Shadow(
                blurRadius: 2,
                color: Colors.black.withOpacity(0.7),
                offset: const Offset(3, 3),
              ),
              Shadow(
                blurRadius: 2,
                color: Colors.blueGrey.withOpacity(0.1),
                offset: const Offset(-2, -2),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
