import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ScaffoldTheme extends StatefulWidget {
  final Widget child;

  const ScaffoldTheme({super.key, required this.child});

  @override
  State<ScaffoldTheme> createState() => _ScaffoldThemeState();
}

class _ScaffoldThemeState extends State<ScaffoldTheme> {
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Theme.of(context)
              .appBarTheme
              .systemOverlayStyle
              ?.statusBarIconBrightness,
          systemNavigationBarColor: Theme.of(context).scaffoldBackgroundColor,
          systemNavigationBarIconBrightness: Brightness.dark,
          systemStatusBarContrastEnforced: false),
      child: widget.child,
    );
  }
}
