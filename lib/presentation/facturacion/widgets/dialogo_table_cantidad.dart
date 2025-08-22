import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../administrador/home/models/producto_api_model.dart';
import '../state/detalle_factura_state.dart';
import 'widgets.dart';

void mostrarDialogoCantidad(WidgetRef ref, BuildContext context,
    ProductoApiModel producto, int cantidadActual) {
  int stockProducto = obtenerStockSeguro(producto);
  String cantidadIngresada = ""; // 🛠 Empieza vacío

  showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          bool esNumeroValido() {
            if (cantidadIngresada.isEmpty) return false;
            int valor = int.tryParse(cantidadIngresada) ?? 0;
            return valor > 0 && valor <= stockProducto;
          }

          return AlertDialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            content: SizedBox(
              width: MediaQuery.of(context).size.width * 0.8,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Center(
                          child: Text(
                            "Selecciona la cantidad",
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: ScreenSize.height(context) * 0.018,
                                ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 0, // Coloca el botón en la esquina derecha
                        top: 0, // Ajusta la posición si es necesario
                        child: IconButton.filledTonal(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all(Color.fromARGB(255, 193, 78, 69),),
                            shape: MaterialStateProperty.all(CircleBorder()),
                          ),
                          icon: Icon(
                            Icons.close,
                            size: ScreenSize.height(context) * 0.025,
                            color: context.theme.colorScheme.surface,
                          ),
                        ),
                      ),
                    ],
                  ),
                  GapWidgets.h10,

                  Text(
                    "${producto.nombre}",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[900],
                          fontSize: ScreenSize.height(context) * 0.020,
                        ),
                  ),
                  GapWidgets.h6,
                  Text(
                    "Stock disponible: $stockProducto",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[600],
                          fontSize: ScreenSize.height(context) * 0.012,
                        ),
                  ),
                  const SizedBox(height: 10),

                  /// **Campo de entrada de cantidad**
                  Container(
                    margin: const EdgeInsets.all(50),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      cantidadIngresada.isNotEmpty ? cantidadIngresada : "___",
                      style:
                          Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: ScreenSize.height(context) * 0.025,
                              ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 15),

                  /// **Cuadrícula de botones numéricos**
                  GridView.builder(
                    padding: const EdgeInsets.all(5),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 1.2,
                    ),
                    itemCount: 12,
                    itemBuilder: (context, index) {
                      if (index == 9) {
                        /// **Botón de borrar (⌫)**
                        return GestureDetector(
                          onTap: cantidadIngresada.isNotEmpty
                              ? () {
                                  setState(() {
                                    if (cantidadIngresada.isNotEmpty) {
                                      cantidadIngresada =
                                          cantidadIngresada.substring(
                                              0, cantidadIngresada.length - 1);
                                    }
                                  });
                                }
                              : null,
                          child: Container(
                            decoration: BoxDecoration(
                              color: cantidadIngresada.isNotEmpty
                                  ? Colors.redAccent.withOpacity(0.5)
                                  : Colors.grey[300],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.backspace_outlined,
                                color: cantidadIngresada.isNotEmpty
                                    ? Colors.redAccent
                                    : Colors.grey[500],
                                size: 50,
                              ),
                            ),
                          ),
                        );
                      }

                      if (index == 11) {
                        /// **Botón de Aceptar (✔)**
                        return GestureDetector(
                          onTap: esNumeroValido()
                              ? () {
                                  int nuevaCantidad =
                                      int.tryParse(cantidadIngresada) ?? 0;
                                  ref
                                      .read(cantidadesProvider.notifier)
                                      .setCantidad(producto, nuevaCantidad);
                                  Navigator.pop(context);
                                }
                              : null,
                          child: Container(
                            decoration: BoxDecoration(
                              color: esNumeroValido()
                                  ? Colors.green.withOpacity(0.5)
                                  : Colors.grey[300],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.check_circle_rounded,
                                color: esNumeroValido()
                                    ? Colors.green
                                    : Colors.grey[500],
                                size: 50,
                              ),
                            ),
                          ),
                        );
                      }

                      int numero = index == 10 ? 0 : index + 1;

                      /// **Restricción para evitar que 0 sea el primer número**
                      bool esSeleccionable = (numero != 0 ||
                              cantidadIngresada.isNotEmpty) &&
                          (int.tryParse(
                                      cantidadIngresada + numero.toString()) ??
                                  0) <=
                              stockProducto;

                      return GestureDetector(
                        onTap: esSeleccionable
                            ? () {
                                setState(() {
                                  cantidadIngresada += numero.toString();
                                });
                              }
                            : null,
                        child: Container(
                          decoration: BoxDecoration(
                            color: esSeleccionable
                                ? Theme.of(context)
                                    .colorScheme
                                    .primary
                                    .withOpacity(0.2)
                                : Colors.grey[300],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              "$numero",
                              style: TextStyle(
                                fontSize: 50,
                                fontWeight: FontWeight.bold,
                                color: esSeleccionable
                                    ? Colors.black
                                    : Colors.grey[500],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
