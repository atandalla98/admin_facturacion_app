import 'package:admin_facturacion_app/core/core.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../facturacion/state/detalle_factura_state.dart';
import '../../../facturacion/widgets/productos_filtrados_bottom_sheet.dart';
import '../../productos/state/producto_state.dart';
import '../models/producto_api_model.dart';
import '../state/home_state.dart';
import '../state/home_text_to_speech_provider.dart';
import 'home_pos_stock_alerta.dart';
import 'home_productos_resultados.dart';

final showNoResultsProvider = StateProvider<bool>((ref) => false);
final showTextFieldProvider = StateProvider<bool>((ref) => false);

class HomeInputBuscarProducto extends ConsumerStatefulWidget {
  const HomeInputBuscarProducto({super.key});

  @override
  ConsumerState<HomeInputBuscarProducto> createState() =>
      _HomeInputBuscarProductoState();
}

class _HomeInputBuscarProductoState
    extends ConsumerState<HomeInputBuscarProducto> {
  final TextEditingController codigoController = TextEditingController();
  final FocusNode textFieldFocusNode = FocusNode(); // Focus para el TextField
  final FocusNode keyboardListenerFocusNode =
      FocusNode(); // Focus para el RawKeyboardListener
  final StringBuffer scannedBuffer =
      StringBuffer(); // Buffer para acumular los datos escaneados
  late DateTime lastKeyStrokeTime; // Para detectar finalización de escaneo

  @override
  void initState() {
    super.initState();
    lastKeyStrokeTime = DateTime.now();

    // Escuchar cambios en el foco del TextField
    textFieldFocusNode.addListener(() {
      if (!textFieldFocusNode.hasFocus) {
        // Si el TextField pierde el foco, reasignar al RawKeyboardListener
        FocusScope.of(context).requestFocus(keyboardListenerFocusNode);
      }
    });
  }

  @override
  void dispose() {
    textFieldFocusNode.dispose();
    keyboardListenerFocusNode.dispose();
    codigoController.dispose();
    super.dispose();
  }

  void clearTextField() {
    codigoController.clear();
    ref.read(searchProductoQueryProvider.notifier).state =
        ''; // Limpiar consulta
    ref.read(showNoResultsProvider.notifier).state =
        false; // Ocultar "No hay resultados"
    ref.read(showProductosResultadosProvider.notifier).state =
        false; // Ocultar resultados
  }

  void _procesarCodigo(String codigoProducto) async {
    final codigo = codigoProducto.trim();
    if (codigo.isNotEmpty) {
      codigoController.text = codigo; // Mostrar el código en el campo de texto
      ref.read(searchProductoQueryProvider.notifier).state = codigo;

      // Buscar el producto correspondiente
      final productos = ref.read(filteredProductoProvider);
      final productoEncontrado = productos.firstWhere(
          (producto) => producto.codigoFranquicia == codigo,
          orElse: () => productos.first);

      if (productoEncontrado != null) {
        final cantidades = ref.read(cantidadesProvider);
        final cantidadActual = cantidades[productoEncontrado] ?? 0;
        final stockDisponible =
            double.tryParse(productoEncontrado.stockAgencias.stockDisponible.toString())
                    ?.toInt() ??
                0;

        // Verificar si hay stock antes de agregar
        if (cantidadActual < stockDisponible) {
          _onItemTap(productoEncontrado);
        } else {
          // Mostrar mensaje de error si no hay stock
          homePosStockAlerta(context, productoEncontrado);
        }
      }

      // Limpiar el campo después de procesar
      await Future.delayed(const Duration(milliseconds: 300));
        clearTextField();
    }
  }

  void _onItemTap(ProductoApiModel producto) async {
    final cantidades = ref.read(cantidadesProvider);
    final cantidadActual = cantidades[producto] ?? 0;
    final stockDisponible =
        double.tryParse(producto.stockAgencias.stockDisponible.toString())?.toInt() ?? 0;

    // Verificar que haya stock disponible antes de incrementar la cantidad
    if (cantidadActual < stockDisponible) {
      ref
          .read(cantidadesProvider.notifier)
          .setCantidad(producto, cantidadActual + 1);

      // Agregar el producto al carrito si aún no está
      if (!ref
          .read(productosSeleccionadosProvider)
          .any((p) => p.idProducto == producto.idProducto)) {
        ref.read(productosSeleccionadosProvider.notifier).addProducto(producto);
        await ref.read(ttsProvider.notifier).speak("Producto agregado");
      }
    } else {
      // Opcional: Mostrar mensaje de error si no hay stock
      homePosStockAlerta(context, producto);
    }
    await ref.read(ttsProvider.notifier).speak("Producto agregado");
    ref.read(showProductosResultadosProvider.notifier).state = false;
  }

  // void _onItemTap(Producto producto) {
  //   final cantidades = ref.read(cantidadesProvider);
  //   final cantidadActual = cantidades[producto] ?? 0;

  //   ref
  //       .read(cantidadesProvider.notifier)
  //       .setCantidad(producto, cantidadActual + 1);

  //   if (!ref
  //       .read(productosSeleccionadosProvider)
  //       .any((p) => p.uid == producto.uid)) {
  //     ref.read(productosSeleccionadosProvider.notifier).addProducto(producto);
  //   }

  //   ref.read(showProductosResultadosProvider.notifier).state = false;
  // }
  DateTime? lastScanTime;

  void _onKeyPressed(RawKeyEvent event) {
    if (event is RawKeyDownEvent) {
      final keyLabel = event.logicalKey.keyLabel;

      // Ignorar teclas no imprimibles
      if (keyLabel.isEmpty ||
          keyLabel.contains('Shift') ||
          keyLabel.contains('Ctrl') ||
          keyLabel.contains('Alt')) {
        return;
      }

      // Detectar finalización del escaneo (Enter)
      if (event.logicalKey == LogicalKeyboardKey.enter) {
        final DateTime now = DateTime.now();

        // Evitar escaneos repetidos en menos de 2 segundos
        if (lastScanTime != null &&
            now.difference(lastScanTime!).inSeconds < 2) {
          return;
        }

        lastScanTime = now; // Actualizar tiempo del último escaneo
        final scannedCode = scannedBuffer.toString().trim();
        scannedBuffer.clear();
        codigoController.text = scannedCode; // Muestra el código en el campo
        _procesarCodigo(scannedCode);
      } else {
        // Agregar caracteres al buffer
        scannedBuffer.write(keyLabel);

        // Reiniciar buffer si el tiempo entre teclas es mayor a 100ms
        final currentTime = DateTime.now();
        if (currentTime.difference(lastKeyStrokeTime).inMilliseconds > 100) {
          scannedBuffer.clear();
        }
        lastKeyStrokeTime = currentTime;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final query = ref.watch(searchProductoQueryProvider);
    final filteredProductos = ref.watch(filteredProductoProvider);
    final showProductosResultados = ref.watch(showProductosResultadosProvider);
    final showNoResults = query.isNotEmpty && filteredProductos.isEmpty;
    final productosSeleccionados = ref.watch(productosSeleccionadosProvider);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (showNoResults) {
        ref.read(showNoResultsProvider.notifier).state = true;
      } else {
        ref.read(showNoResultsProvider.notifier).state = false;
      }
    });

    return RawKeyboardListener(
      focusNode: keyboardListenerFocusNode,
      onKey: _onKeyPressed,
      autofocus: true, // Capturar entrada automáticamente
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Campo de texto para búsqueda
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  flex: 6,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 6.0,
                        vertical: ScreenSize.height(context) * 0.015),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 8,
                          offset: Offset(2, 4),
                        ),
                      ],
                    ),
                    child: TextField(
                      textCapitalization: TextCapitalization.characters,
                      controller: codigoController,
                      focusNode: textFieldFocusNode,
                      cursorColor: Color.fromARGB(255, 41, 117, 179),
                      cursorWidth: 2.0,
                      style: context.typography.headlineSmall?.copyWith(
                        color: Colors.black87,
                        fontWeight: FontWeight.w800,
                        fontSize: ScreenSize.width(context) * 0.02,
                      ),
                      decoration: InputDecoration(
                        isDense: true, // Reduce el relleno interno
                        border: InputBorder.none,

                        hintText: 'Ingresa o escanea el código del producto',
                        hintStyle: context.typography.headlineSmall?.copyWith(
                          color: const Color.fromARGB(255, 70, 70, 70),
                          fontWeight: FontWeight.w400,
                          fontSize: ScreenSize.width(context) * 0.02,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 14.0),
                        suffixIcon: Row(
                          mainAxisSize: MainAxisSize
                              .min, // Importante para que no ocupe todo el espacio
                          children: [
                            Icon(Icons.search,
                                color: Colors.grey[600],
                                size: ScreenSize.height(context) * 0.02),
                            SizedBox(width: 8), // Espacio entre los iconos
                            IconButton(
                              padding: EdgeInsets.zero,
                              icon: Icon(Icons.clear,
                                  color: Colors.grey[600],
                                  size: ScreenSize.height(context) * 0.02),
                              onPressed: clearTextField,
                            ),
                          ],
                        ),
                      ),
                      onChanged: (value) {
                        ref.read(searchProductoQueryProvider.notifier).state =
                            value.trim();

                        ref
                            .read(showProductosResultadosProvider.notifier)
                            .state = true; // Mostrar resultados
                      },
                    ),
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                // Spacer(),
                Expanded(
                  flex: 1,
                  child: InkWell(
                    onTap: () {
                      // showModalBottomSheet(
                      //   constraints: BoxConstraints.expand(),
                      //   useSafeArea: true,
                      //   context: context,
                      //   backgroundColor:
                      //       Theme.of(context).scaffoldBackgroundColor,
                      //   shape: const RoundedRectangleBorder(
                      //     borderRadius: BorderRadius.vertical(
                      //       top: Radius.circular(20),
                      //     ),
                      //   ),
                      //   builder: (BuildContext context) {
                      //     return const ProductosFiltradosScreen();
                      //   },
                      // );
                    },
                    child: Container(
                      padding:
                          EdgeInsets.all(ScreenSize.height(context) * 0.015),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 215, 161, 68),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 8,
                            offset: Offset(2, 4),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(
                              Icons.card_giftcard_rounded,
                              color: Colors.white,
                              size: ScreenSize.height(context) * 0.03,
                            ),
                            // Text('Limpiar Todo') // Si deseas incluir texto
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(
                  width: 3,
                ),
                // Spacer(),
                Expanded(
                  flex: 1,
                  child: InkWell(
                    onTap: productosSeleccionados.isEmpty
                        ? null
                        : () {
                            // Mostrar diálogo de confirmación
                            showConfirmDeleteDialog(
                              context: context,
                              onConfirm: () {
                                // Borrar los ítems si el usuario confirma
                                ref
                                    .read(productosResultadosProvider.notifier)
                                    .state = [];
                                ref
                                    .read(
                                        productosSeleccionadosProvider.notifier)
                                    .state = [];
                                ref.read(cantidadesProvider.notifier).state =
                                    {};
                              },
                            );
                          },
                    child: Container(
                      padding:
                          EdgeInsets.all(ScreenSize.height(context) * 0.015),
                      decoration: BoxDecoration(
                        color: productosSeleccionados.isEmpty
                            ? Colors.grey.shade600
                            : const Color.fromARGB(255, 177, 81, 74),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.white,
                            blurRadius: 8,
                            offset: Offset(2, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.delete_sweep_sharp,
                            color: context.theme.colorScheme.surface,
                            size: ScreenSize.height(context) * 0.03,
                          ),
                          // Text('Limpiar Todo') // Si deseas incluir texto
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Mostrar resultados o mensaje de "No hay resultados"
            if (showProductosResultados && filteredProductos.isNotEmpty)
              HomeProductosResultados(productosResultados: filteredProductos)
            else if (showNoResults)
              Container(
                padding: const EdgeInsets.all(40),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 67, 66, 66).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    'No existen resultados',
                    style: context.typography.headlineMedium?.copyWith(
                      color: const Color.fromARGB(255, 199, 82, 82),
                      fontSize: ScreenSize.width(context) * 0.03,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

Future<void> showConfirmDeleteDialog({
  required BuildContext context,
  required VoidCallback onConfirm,
}) async {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: Row(
          children: [
            Icon(Icons.warning,
                color: Colors.red, size: ScreenSize.height(context) * 0.02),
            const SizedBox(width: 8),
            Text('Confirmación',
                style: TextStyle(fontSize: ScreenSize.height(context) * 0.015)),
          ],
        ),
        content: Text(
          '¿Estás seguro de que deseas borrar todos los ítems?',
          style: TextStyle(fontSize: ScreenSize.height(context) * 0.016),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Cierra el diálogo sin hacer nada
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Cancelar',
                style: TextStyle(
                    color: Colors.grey,
                    fontSize: ScreenSize.height(context) * 0.015),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop(); // Cierra el diálogo
              onConfirm(); // Ejecuta la acción de borrar
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Borrar Todo',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: ScreenSize.height(context) * 0.015),
              ),
            ),
          ),
        ],
      );
    },
  );
}
