import 'package:flutter/material.dart';

import '../../design/design.dart';

class CommonPageScaffold extends StatelessWidget {
  const CommonPageScaffold({
    super.key,
    this.title,
    required this.child,
    this.automaticallyImplyLeading = true,
    this.showAppbarImage = false,
    this.centerTitle = true,
    this.withPadding = true,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.actions,
    this.leading,
  });

  final String? title;
  final bool automaticallyImplyLeading;
  final bool centerTitle;
  final bool withPadding;
  final Widget child;
  final Widget? leading;
  final List<Widget>? actions;
  final BottomNavigationBar? bottomNavigationBar;
  final FloatingActionButton? floatingActionButton;
  final bool? showAppbarImage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: key,
      appBar: (title != null && title!.isNotEmpty) ||
              leading != null ||
              (actions != null && actions!.isNotEmpty)
          ? AppBar(
            
              toolbarHeight: ScreenSize.height(context) * 0.08,
              leadingWidth: ScreenSize.width(context) * 0.11,
              leading: leading,
              centerTitle: centerTitle,
              automaticallyImplyLeading: automaticallyImplyLeading,
              title: title != null && title!.isNotEmpty
                  ? showAppbarImage == true
                      ? Center(child: Image.asset('assets/images/factapp.png', width: ScreenSize.width(context) * 0.2))
                      : Text(
                          title!,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(
                                decorationStyle: TextDecorationStyle.solid,
                                decorationThickness: 2.0,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.onSurface,
                                fontSize: ScreenSize.height(context) * 0.02,
                              ),
                        )
                  : null,
              actions: actions,
            )
          : null, // No renderiza AppBar si no hay título ni otros elementos explícitos
      body: SafeArea(
        child: withPadding
            ? Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12.0, vertical: 12.0),
                child: child,
              )
            : child,
      ),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
