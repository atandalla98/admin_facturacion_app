import 'package:flutter/material.dart';

import '../design/facturacion_typography.dart';

// Definimos dos listas de colores
const lightColorList = <Color>[
  Colors.green,
  Colors.greenAccent,
  Colors.lightGreen,
  Colors.lightGreenAccent,
  Colors.blue,
  Colors.blueAccent,
  Colors.red,
  Colors.redAccent,
  Colors.orange,
  Colors.orangeAccent,
  Colors.purple,
  Colors.deepPurpleAccent,
];

const darkColorList = <Color>[
  Colors.teal,
  Colors.tealAccent,
  Colors.indigo,
  Colors.black,
  Colors.blueGrey,
  Colors.deepPurple,
  Colors.deepOrange,
  Colors.deepOrangeAccent,
  Colors.amber,
  Colors.amberAccent,
  Colors.pinkAccent,
];

// Modificar el AppTheme para manejar los colores de forma adaptativa
class AppTheme {
  final int selectedColor;
  final bool isDarkmode;

  AppTheme({
    this.selectedColor = 4,
    this.isDarkmode = false,
  })  : assert(selectedColor >= 0, 'Selected color must be greater than 0'),
        assert(
            selectedColor <
                (isDarkmode ? darkColorList.length : lightColorList.length),
            'Selected color must be less than ${isDarkmode ? darkColorList.length : lightColorList.length}');

  ThemeData getTheme(BuildContext context) {
    final baseColorList = isDarkmode ? darkColorList : lightColorList;
    final selectedAppBarColor =
        baseColorList[selectedColor]; // Color del AppBar basado en la selección

    final baseColorScheme = ColorScheme.fromSeed(
      seedColor: selectedAppBarColor,
      brightness: isDarkmode ? Brightness.dark : Brightness.light,
    );

    final facturacionTypography = FacturacionTypography(context: context);

    return ThemeData(

      useMaterial3: true,
      brightness: isDarkmode ? Brightness.dark : Brightness.light,
      colorScheme: baseColorScheme,
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        
        backgroundColor: baseColorScheme.onPrimary,
        focusColor: Colors.amber,
        extendedTextStyle: const TextStyle(color: Colors.white, ),
        elevation: 3
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: baseColorScheme.onSurface,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        showSelectedLabels: true,
        selectedIconTheme: IconThemeData(
          size: 30,
          color: baseColorScheme.onSurface,
        ),
        unselectedIconTheme: const IconThemeData(
          size: 24,
          color: Colors.grey,
        ),
        selectedLabelStyle: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: baseColorScheme.onSurface,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 12,
          color: Colors.grey,
        ),
      ),
      // Modificamos el AppBarTheme para reflejar el color seleccionado
      appBarTheme: AppBarTheme(
        //backgroundColor: isDarkmode ? selectedAppBarColor.withOpacity(0.3) : selectedAppBarColor, // Cambia dinámicamente el color del AppBar
        foregroundColor: baseColorScheme.onPrimary,
        iconTheme: IconThemeData(color: baseColorScheme.onSurface),
        titleTextStyle: facturacionTypography.titleLarge?.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: baseColorScheme.onPrimary,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderSide: BorderSide(color: baseColorScheme.primary),
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
      textTheme: TextTheme(

        titleLarge: facturacionTypography.titleLarge?.copyWith(
          color: baseColorScheme.onSurface,
        ),
        titleMedium: facturacionTypography.titleMedium?.copyWith(
          color: baseColorScheme.onSurface,
        ),
        titleSmall: facturacionTypography.titleSmall?.copyWith(
          color: baseColorScheme.onSurface,
        ),
        labelLarge: facturacionTypography.labelLarge?.copyWith(
          color: baseColorScheme.onSurface,
        ),
        labelMedium: facturacionTypography.labelMedium?.copyWith(
          color: baseColorScheme.onSurface,
        ),
        labelSmall: facturacionTypography.labelSmall?.copyWith(
          color: baseColorScheme.onSurface,
        ),
        bodyLarge: facturacionTypography.bodyLarge?.copyWith(
          color: baseColorScheme.onSurface,
        ),
        bodyMedium: facturacionTypography.bodyMedium?.copyWith(
          color: baseColorScheme.onSurface,
        ),
        bodySmall: facturacionTypography.bodySmall?.copyWith(
          color: baseColorScheme.onSurface,
        ),
        headlineLarge: facturacionTypography.headlineLarge?.copyWith(
          color: baseColorScheme.onSurface,
        ),
        headlineMedium: facturacionTypography.headlineMedium?.copyWith(
          color: baseColorScheme.onSurface,
        ),
        headlineSmall: facturacionTypography.headlineSmall?.copyWith(
          color: baseColorScheme.onSurface,
        ),
      ),
    );
  }

  AppTheme copyWith({int? selectedColor, bool? isDarkmode}) => AppTheme(
        selectedColor: selectedColor ?? this.selectedColor,
        isDarkmode: isDarkmode ?? this.isDarkmode,
      );
}



// class AppTheme {
//   static ThemeData get lightThemeData => ThemeData(
//         bottomNavigationBarTheme: const BottomNavigationBarThemeData(
//           type: BottomNavigationBarType.fixed,
//           selectedItemColor: Colors.deepPurple,
//           unselectedItemColor: Colors.grey,
//           selectedLabelStyle: TextStyle(
//             fontSize: 13,
//             fontWeight: FontWeight.bold,
//             color: Colors.deepPurple, // Color del label seleccionado
//           ),
//           unselectedLabelStyle: TextStyle(
//             color: Colors.grey, // Color del label no seleccionado
//             fontSize: 12, // Tamaño de la letra del label no seleccionado
//           ),
//           showUnselectedLabels: true, // Mostrar labels no seleccionados
//           showSelectedLabels: true, // Mostrar labels seleccionados
//           selectedIconTheme: IconThemeData(
//             size: 30, // Tamaño del icono seleccionado
//             color: Colors.deepPurple, // Color del icono seleccionado
//           ),
//           unselectedIconTheme: IconThemeData(
//             size: 24, // Tamaño del icono no seleccionado
//             color: Colors.grey, // Color del icono no seleccionado
//           ),
//         ),
//         useMaterial3: true,
//         colorScheme: ColorScheme.fromSeed(
//           brightness: Brightness.light,
//           seedColor: Colors.deepPurple,
//         ),
//       );

//   static ThemeData get darkThemeData => ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: Color.fromARGB(255, 65, 65, 66),
//           brightness: Brightness.dark,
//         ),
//         bottomNavigationBarTheme: const BottomNavigationBarThemeData(
//           type: BottomNavigationBarType.fixed,
//           selectedItemColor: Color.fromARGB(255, 99, 160, 213),
//           unselectedItemColor: Colors.grey,
//           showUnselectedLabels: true,
//           showSelectedLabels: true,
//           selectedIconTheme: IconThemeData(
//             size: 30,
//             color: Color.fromARGB(255, 99, 160, 213),
//           ),
//           unselectedIconTheme: IconThemeData(
//             size: 24,
//             color: Colors.grey,
//           ),
//           selectedLabelStyle: TextStyle(
//             fontSize: 13,
//             fontWeight: FontWeight.bold,
//             color: Color.fromARGB(255, 99, 160, 213),
//           ),
//           unselectedLabelStyle: TextStyle(
//             fontSize: 12,
//             color: Colors.grey,
//           ),
//         ),
//         useMaterial3: true,
//       );
// }


// final themeModeProvider = StateProvider<ThemeMode>(
//   (ref) {
//     return ThemeMode.system;
//   },
// );
