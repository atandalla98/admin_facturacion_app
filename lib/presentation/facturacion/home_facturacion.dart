import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/core.dart';

import '../administrador/home/state/home_text_to_speech_provider.dart';
import '../administrador/home/widgets/home_card_empresa.dart';
import '../administrador/home/widgets/home_container_precio.dart';
import '../administrador/home/widgets/home_input_buscar_producto.dart';
import '../administrador/profile/state/profile_state.dart';
import '../shared/shared.dart';
import 'widgets/widgets.dart';
import '../administrador/home/change_punto_emision.dart';

class HomeFacturacion extends ConsumerWidget {
  const HomeFacturacion({
    super.key,
  });
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUserAsync = ref.watch(currentUserStateProvider);
    final isDarkmode = ref.watch(themeNotifierProvider).isDarkmode;
    final ttsState = ref.watch(ttsProvider);

    // Inicializar TTS al cargar la página
    if (ttsState == TtsState.ready) {
      debugPrint("✅ TTS está listo, reproduciendo mensaje...");
      ref
          .read(ttsProvider.notifier)
          .speak("Bienvenido a TicketTron , que vas a comprar?.");
    } else {
      debugPrint("⏳ TTS aún no está listo, estado actual: $ttsState");
    }

    if (currentUserAsync.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    return WillPopScope(
      onWillPop: () async {
        // Bloquear navegación hacia atrás
        return false;
      },
      child: Stack(
        children: [
          GestureDetector(
            onTap: () {
              SystemChannels.textInput.invokeMethod('TextInput.hide');
            },
            child: FocusScope(
              child: CommonPageScaffold(
                showAppbarImage: true,
                automaticallyImplyLeading:
                    false, // Desactiva el botón de "Atrás"

                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: ScreenSize.height(context) * 0.01,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 12.0, horizontal: 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // if (currentUser.idRol == 'Anonimo')
                              InkWell(
                                onLongPress: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const ChangePuntoEmisionPage(),
                                    ),
                                  );
                                },
                                child: Icon(
                                  color: context.theme.colorScheme.onSurface,
                                  Icons.admin_panel_settings_rounded,
                                  size: ScreenSize.height(context) * 0.03,
                                ),
                              ),
                              // Center(
                              //     child: Image.asset(
                              //         'assets/images/factapp.png',
                              //         width: ScreenSize.width(context) * 0.3)),
                              VisualView(label: "TickeTron",),
      
                              IconButton(
                                  icon: Center(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          isDarkmode
                                              ? Icons.light_mode_rounded
                                              : Icons.dark_mode_rounded,
                                          color: !isDarkmode
                                              ? const Color.fromARGB(
                                                  255, 34, 51, 60)
                                              : const Color.fromARGB(
                                                  255, 238, 201, 52),
                                          size:
                                              ScreenSize.height(context) * 0.03,
                                        ),
                                      ],
                                    ),
                                  ),
                                  onPressed: () {
                                    ref
                                        .read(themeNotifierProvider.notifier)
                                        .toggleDarkmode();
                                  })
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: BounceInLeft(
                                    child: const HomeEmpresaCard(),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: BounceInRight(
                                    child: const HomeContainerPrecio(),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        FlipInX(child: HomeInputBuscarProducto()),
                        BounceInUp(
                          child: Container(
                            padding: const EdgeInsets.all(0),
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withOpacity(0.1),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const ProductosCardViewTable(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}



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
        const Color(0xFFFFFF00),
        const Color(0xFF00FF00),
        const Color(0xFF00FFFF),
        const Color(0xFF0033FF),
        const Color(0xFFFF00FF),
        const Color(0xFFFF0000),
        const Color(0xFFFFFF00),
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