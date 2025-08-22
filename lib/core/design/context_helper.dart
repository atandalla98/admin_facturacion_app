import 'package:flutter/material.dart';

import '../../data/models/translations/translate_information.dart';
import 'facturacion_colors.dart';
import 'facturacion_typography.dart';

extension ContextHelper on BuildContext {
  FacturacionColors get orangeColors => FacturacionColors();

  FacturacionTypography get typography => FacturacionTypography(context: this);

  String locale(TranslateInformation? input) {
    if (input == null) {
      return "";
    }
    Locale myLocale = Localizations.localeOf(this);
    final code = myLocale.languageCode.toUpperCase();
    return code == 'EN' ? input.en : input.es;
  }

  /// Returns the [String] instance from the [BuildContext].
  /// This is a shorthand for `Localizations.localeOf(context)`.
  /// ```dart
  /// final code = context.localeCode;
  /// ```
  /// is equivalent to
  /// ```dart
  /// final code = Localizations.localeOf(context).languageCode;
  /// ```
  String translate({required String es, required String en}) {
    Locale myLocale = Localizations.localeOf(this);
    final code = myLocale.languageCode.toUpperCase();
    return code == 'EN' ? en : es;
  }

  /// Returns the [AppLanguage] instance from the [BuildContext].
  /// This is a shorthand for `AppLanguage.of(context)`.
  /// ```dart
  /// final i18n = context.i18n;
  /// ```
  /// is equivalent to
  /// ```dart
  /// final i18n = AppLanguage.of(context);
  /// ```
  //AppLanguage get i18n => AppLanguage.of(this);

  /// Returns the [ThemeData] instance from the [BuildContext].
  /// This is a shorthand for `Theme.of(context)`.
  /// ```dart
  /// final theme = context.theme;
  /// ```
  /// is equivalent to
  /// ```dart
  /// final theme = Theme.of(context);
  /// ```
  /// This method is useful when you want to access the theme data from a [StatefulWidget].
  /// ```dart
  /// final theme = context.theme;
  /// ```
  /// This will return the theme data.
  /// ```dart
  /// final theme = ThemeData();
  /// ```
  ThemeData get theme => Theme.of(this);

  /// Returns the [MediaQueryData] instance from the [BuildContext].
  /// This is a shorthand for `MediaQuery.of(context)`.
  /// ```dart
  /// final screenSize = context.screenSize;
  /// ```
  /// is equivalent to
  /// ```dart
  /// final screenSize = MediaQuery.of(context).size;
  /// ```
  /// This method is useful when you want to access the screen size from a [StatefulWidget].
  /// ```dart
  /// final screenSize = context.screenSize;
  /// ```
  /// This will return the screen size.
  /// ```dart
  /// final screenSize = Size(100.0, 100.0);
  /// ```
  Size get screenSize => MediaQuery.of(this).size;

  /// Returns the [TextTheme] instance from the [BuildContext].
  /// This is a shorthand for `Theme.of(context).textTheme`.
  /// ```dart
  /// final textTheme = context.textTheme;
  /// ```
  /// is equivalent to
  /// ```dart
  /// final textTheme = Theme.of(context).textTheme;
  /// ```
  /// This method is useful when you want to access the text theme from a [StatefulWidget].
  /// ```dart
  /// final textTheme = context.textTheme;
  /// ```
  /// This will return the text theme.
  /// ```dart
  /// final textTheme = TextTheme();
  /// ```
  TextTheme get textTheme => Theme.of(this).textTheme;
}
