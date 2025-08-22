import 'package:flutter/material.dart';

import '../../../../domain/domain.dart';

class CardGradientSelectEmpresa extends StatelessWidget {

  final Empresa empresaUnica;

  const CardGradientSelectEmpresa({
    super.key,
    required this.empresaUnica,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
            width: double.infinity,
            padding:
                const EdgeInsets.symmetric(vertical: 10.0, horizontal: 16.0),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade400, Colors.purple.shade600],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.business,
                      color: Colors.white.withOpacity(0.8),
                      size: 28.0,
                    ),
                    const SizedBox(height: 3.0),
                    Text(
                      textAlign: TextAlign.center,
                      empresaUnica.nombreComercial,
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                            color: Colors.white.withOpacity(0.8),
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ],
                ),
                // const SizedBox(height: 10),
                // Text(
                //   empresaUnica.nombreComercial,
                //   style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                //         color: Colors.white,
                //         fontWeight: FontWeight.bold,
                //       ),
                // ),
              ],
            ),
          );
  }
}
