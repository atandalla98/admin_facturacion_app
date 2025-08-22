
import 'package:admin_facturacion_app/core/design/context_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/provider/theme_provider.dart';
import '../../core/theme/theme.dart';

class ThemeChangerScreen extends ConsumerWidget {

  static const name = 'theme_changer_screen';

  const ThemeChangerScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {

    final isDarkmode = ref.watch( themeNotifierProvider ).isDarkmode;

    return Scaffold(
      appBar: AppBar(
        
        title: Text('Cambiar Tema General', style: context.theme.textTheme.headlineLarge,),
        actions: [
          IconButton(
            icon: Icon( isDarkmode ? Icons.light_mode_outlined : Icons.dark_mode_outlined ),
            onPressed: () {
              ref.read( themeNotifierProvider.notifier )
                .toggleDarkmode();

            })
        ],
      ),
      body: const _ThemeChangerView(),
    );
  }
}


class _ThemeChangerView extends ConsumerWidget {
  const _ThemeChangerView();

  @override
  Widget build(BuildContext context, ref) {
    final isDarkmode = ref.watch(themeNotifierProvider).isDarkmode;
    final int selectedColor = ref.watch(themeNotifierProvider).selectedColor;

    return Column(
      children: [
        // Contenedor para colores claros
        if (!isDarkmode) _ColorListContainer(
          title: "Colores Claros",
          colors: lightColorList,
          selectedColor: selectedColor,
          onColorSelected: (index) {
            ref.read(themeNotifierProvider.notifier).changeColorIndex(index);
          },
        ),

        // Contenedor para colores oscuros
        if (isDarkmode) _ColorListContainer(
          title: "Colores Oscuros",
          colors: darkColorList,
          selectedColor: selectedColor,
          onColorSelected: (index) {
            ref.read(themeNotifierProvider.notifier).changeColorIndex(index);
          },
        ),
      ],
    );
  }
}

class _ColorListContainer extends StatelessWidget {
  final String title;
  final List<Color> colors;
  final int selectedColor;
  final ValueChanged<int> onColorSelected;

  const _ColorListContainer({
    required this.title,
    required this.colors,
    required this.selectedColor,
    required this.onColorSelected,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: textStyle.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: colors.length,
                itemBuilder: (context, index) {
                  final Color color = colors[index];

                  return RadioListTile(
                    title: Text(
                      'Color ${index + 1}',
                      style: textStyle.labelMedium?.copyWith(
                        color: color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text('${color.value}'),
                    activeColor: color,
                    secondary: Icon(Icons.color_lens_rounded, color: color),
                    value: index,
                    groupValue: selectedColor,
                    onChanged: (value) {
                      onColorSelected(index);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
