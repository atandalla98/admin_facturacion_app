import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

//Personalizado
void showErrorMessage(BuildContext context, String message) {
  final textStyle = Theme.of(context).textTheme.labelSmall!.copyWith(

      color: Colors.white,
      fontSize: ScreenSize.height(context) * 0.012,
      fontWeight: FontWeight.bold);
  showTopSnackBar(
    Overlay.of(context),
    snackBarPosition: SnackBarPosition.bottom,
    CustomSnackBar.error(
      
      textStyle: textStyle,
      backgroundColor: const Color.fromARGB(255, 210, 77, 67),
      message: message,
      
    ),
  );
}

void showSuccessMessage(BuildContext context, String message) {
  final textStyle = Theme.of(context)
      .textTheme
      .labelSmall!
      .copyWith(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold);
  showTopSnackBar(
    Overlay.of(context),
    CustomSnackBar.success(
      textStyle: textStyle,
      backgroundColor: const Color.fromARGB(255, 95, 186, 104),
      message: message,
    ),
  );
}

void showSuccessInitMessage(BuildContext context, String message) {
  final textStyle = Theme.of(context)
      .textTheme
      .headlineLarge!
      .copyWith(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold);

  showTopSnackBar(
    Overlay.of(context),
    CustomSnackBar.success(
      borderRadius: BorderRadius.circular(10),
      icon: const Icon(
        Icons.verified_rounded,
        size: 100,
      ),
      boxShadow: [
        const BoxShadow(
          color: Colors.black26,
          offset: Offset(0, 5),
          blurRadius: 15,
        ),
        BoxShadow(
          color: Colors.black.withOpacity(0.3),
          offset: const Offset(0, 10),
          blurRadius: 30,
        ),
      ],

      backgroundColor: const Color.fromARGB(255, 221, 149, 54),
      textStyle: textStyle,
      // backgroundColor: Color.fromARGB(255, 225, 169, 58),
      message: message,
    ),
  );
}

//Default

void showSnackbar(BuildContext context, String message) {
  final textStyle = Theme.of(context)
      .textTheme
      .labelSmall!
      .copyWith(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold);
  ScaffoldMessenger.of(context).clearSnackBars();
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(
    message,
    style: textStyle,
  )));
}
