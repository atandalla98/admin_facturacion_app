
import 'package:flutter/material.dart';

class MsgNoEmpresa extends StatelessWidget {
  const MsgNoEmpresa({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Text(
        "No hay empresas registradas. Por favor, ingresa una.",
        style: Theme.of(context)
            .textTheme
            .bodyMedium
            ?.copyWith(color: Colors.grey),
        textAlign: TextAlign.center,
      ),
    ),
  );
  }
}
