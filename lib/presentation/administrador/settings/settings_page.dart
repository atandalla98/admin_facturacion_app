import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core.dart';
import '../home/widgets/button_configuracion_pos.dart';
import 'menu_items_config.dart';
import 'widgets/tipo_ambiente_selector.dart';
import 'widgets/tipo_emision_selector.dart';
import 'widgets/tipos_emision_card.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(context, ref) {
    final isDarkmode = ref.watch(themeNotifierProvider).isDarkmode;
    final selectedTipoAmbiente = ref.watch(selectedTipoAmbienteProvider);
    final selectedTipoEmision = ref.watch(selectedTipoEmisionProvider);
    // final theme = ref.watch(themeModeProvider);
    // final isDarkMode = theme == ThemeMode.dark ||
    //     (theme == ThemeMode.system &&
    //         MediaQuery.of(context).platformBrightness == Brightness.dark);

    return CommonPageScaffold(
      title: 'Configuración',
      child: ListView(
        children: [
          // Modo Oscuro
          Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 6.0, horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isDarkmode
                      ? 'Modo Claro'
                      : 'Modo Oscuro',
                      style: context.typography.headlineMedium?.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        // color: isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                            icon: Icon(isDarkmode
                                ? Icons.light_mode_outlined
                                : Icons.dark_mode_outlined),
                            onPressed: () {
                              ref
                                  .read(themeNotifierProvider.notifier)
                                  .toggleDarkmode();
                            }),
                        IconButton(
                            onPressed: () {
                              AppRouter.go(
                                  context, RouterNames.themeChangerPage);
                            },
                            icon: const Icon(Icons.palette_rounded))
                      ],
                    )
                  ],
                ),
              )),
          const SizedBox(height: 5),
          TiposEmisionCard(),
          const SizedBox(height: 5),
          ButtonConfiguracionPos(),

          const SizedBox(height: 5),

          // Menu Items generados dinámicamente
          ...menuItemsConfig.map((item) => InkWell(
                onTap: () {
                  // Redirige a la ruta especificada en el MenuConfig
                  AppRouter.go(context, item.route);
                },
                borderRadius: BorderRadius.circular(16),
                splashColor: Colors.blueAccent.withOpacity(0.2),
                child: Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: context.theme.colorScheme.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        item.icon,
                        color: context.theme.colorScheme.surface,
                        size: 24,
                      ),
                    ),
                    title: Text(
                      item.label,
                      style: context.typography.headlineMedium?.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: context.theme.colorScheme.primary,
                    ),
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
