import 'package:flutter/material.dart';

class CustomBuscarEntidad extends StatelessWidget {


  final TextEditingController searchController;
  final String title;
  final void Function(String) setState;

  const CustomBuscarEntidad({super.key, required this.searchController, required this.setState, required this.title});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyles = Theme.of(context).textTheme;
    return TextField(
      style: textStyles.labelMedium!.copyWith(),
      controller: searchController,
      textCapitalization: TextCapitalization.words,
      decoration: InputDecoration(
        isDense: true,

        labelStyle:
            textStyles.labelSmall!.copyWith(color: Colors.grey),
        hintText: 'Buscar $title', // Texto de sugerencia
        hintStyle: textStyles.labelSmall!.copyWith(
            color: Colors.grey[500]), // Color del texto de sugerencia
        prefixIcon: const Icon(Icons.search,
            color: Colors.grey), // Icono de búsqueda con color personalizado
        suffixIcon: searchController.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.clear, color: Colors.grey),
                onPressed: () {
                  searchController.clear();
                  setState('');
                },
              )
            : null,
        border: OutlineInputBorder(
          // Borde cuando el TextField no está enfocado
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
              color: colors.primary), // Color del borde
        ),
        focusedBorder: OutlineInputBorder(
          // Borde cuando el TextField está enfocado
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            width: 1.5,
              color: colors.primary), // Color del borde al enfocar
        ),
        enabledBorder: OutlineInputBorder(
          // Borde en estado normal
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
              color: Colors.grey[300]!), // Color del borde por defecto
        ),
        contentPadding: const EdgeInsets.symmetric(
            vertical: 10,
            horizontal: 20), // Ajusta el padding para controlar la altura
      ),
      onChanged: setState
    );
  }
}
