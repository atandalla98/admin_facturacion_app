import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
class HomeContainerPrecioVacio extends ConsumerStatefulWidget {
  const HomeContainerPrecioVacio({super.key});

  @override
  HomeContainerPrecioVacioState createState() =>
      HomeContainerPrecioVacioState();
}

class HomeContainerPrecioVacioState
    extends ConsumerState<HomeContainerPrecioVacio>{


  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDarkMode ? Colors.white : Colors.black87;


    return SizedBox(
      height: ScreenSize.height(context) * 0.145,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: BorderSide(
            color: Colors.grey.shade700,
            width: 5,
          ),
        ),
        elevation: 4,
        child: Column(
          children: [
            // Contenido superior
            Expanded(
              child: Container(
                //height: 30,
                color: Colors.white10,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Total",
                        style:
                            Theme.of(context).textTheme.headlineLarge?.copyWith(
                                  fontSize:
                                      MediaQuery.of(context).size.width * 0.02,
                                  color: isDarkMode
                                      ? Colors.grey.shade400
                                      : Colors.grey.shade700,
                                ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        "\$0.00",
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: textColor,
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.04,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Botón "Pagar" en la parte inferior
            Container(
              padding: const EdgeInsets.symmetric(vertical: 19, horizontal: 16),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade700,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Container(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Pagar",
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: MediaQuery.of(context).size.width * 0.025,
                          ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Icon(Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: ScreenSize.height(context) * 0.02)
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
