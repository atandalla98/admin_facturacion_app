import 'dart:io';

import 'package:admin_facturacion_app/core/design/context_helper.dart';
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/common/common.dart';
import '../../../../data/data.dart';
import '../../../../domain/domain.dart';
import '../../../../domain/entity/producto_impuesto.dart';
import '../../../shared/shared.dart';
import '../../home/empresa_sucursal/empresa_seleccion_page.dart';
import '../state/forms/producto_form_provider.dart';
import '../state/producto_impuesto/producto_impuesto_state.dart';
import '../state/update_producto_provider.dart';
import '../widgets/producto_image.dart';

class ProductoPage extends ConsumerWidget {
  final String idProducto;
  const ProductoPage({super.key, required this.idProducto});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCreatingNew = idProducto == 'new';
    final appBarTitle = isCreatingNew ? 'Crear Producto' : 'Editar Producto';
    final snackbarMsg =
        isCreatingNew ? 'Producto Creado' : 'Producto Actualizado';

    final productoState = ref.watch(createUpdateProductoProvider(idProducto));

    final isPosting = productoState.producto != null
        ? ref.watch(productoFormProvider(productoState.producto!)
            .select((state) => state.isPosting))
        : false;

    if (productoState.isLoading) {
      return const CommonPageScaffold(
        title: 'Cargando...',
        child: FullLoaderScreen(),
      );
    }

    ref.listen<ProductoFormState>(productoFormProvider(productoState.producto!),
        (previous, next) {
      if (next.errorMessage!.isNotEmpty) {
        showErrorMessage(context, next.errorMessage!);

        // Limpiar el mensaje de error directamente desde el StateNotifier
        ref
            .read(productoFormProvider(productoState.producto!).notifier)
            .clearErrorMessage();
      }
    });

    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);

    return Stack(
      children: [
        CommonPageScaffold(
          actions: [
            IconButton(
                onPressed: () async {
                  final selectedEmpresaId = ref.watch(selectedEmpresaProvider);

                  if (selectedEmpresaId == null) {
                    showErrorMessage(
                        context, 'Por favor selecciona una empresa primero.');
                    return;
                  }

                  await _pickAndProcessExcelFile(context, selectedEmpresaId);
                },
                icon: const Icon(Icons.upload_file_rounded))
          ],
          title: appBarTitle,
          floatingActionButton: FloatingActionButton.extended(
              icon: Icon(
                Icons.add_rounded,
                color: context.theme.colorScheme.onSurface,
              ),
              label: Row(
                children: [
                  Text(
                    'Guardar',
                    style: context.typography.headlineSmall
                        ?.copyWith(color: context.theme.colorScheme.onSurface),
                  ),
                ],
              ),
              elevation: 3,
              onPressed: () {
                final productoForm =
                    ref.read(productoFormProvider(productoState.producto!));

                if (productoForm.nombre.value.isEmpty ||
                    productoForm.codigo.value.isEmpty ||
                    productoForm.precio.value.isEmpty ||
                    (productoForm.tipoProducto.value != 'Servicio' &&
                        productoForm.stock.value.isEmpty)) {
                  showErrorMessage(
                      context, 'Obligatorio llenar todos los campos');
                  return;
                }

                if (productoForm.productoImpuestosIds.isEmpty) {
                  showErrorMessage(
                      context, 'Debe seleccionar al menos un impuesto');
                  return;
                }

                ref
                    .read(
                        productoFormProvider(productoState.producto!).notifier)
                    .onFormSubmit(selectedEmpresaId)
                    .then((success) {
                  if (success) {
                    // ignore: use_build_context_synchronously
                    if (isCreatingNew) Navigator.pop(context);
                    // ignore: use_build_context_synchronously
                    showSuccessMessage(context, snackbarMsg);
                  }
                });
              }),
          child: GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: _ProductoView(
              producto: productoState.producto!,
            ),
          ),
        ),
        if (isPosting) const FormSubmitLoading(),
      ],
    );
  }
}

class _ProductoView extends ConsumerWidget {
  final Producto producto;

  const _ProductoView({
    required this.producto,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView(
      children: [
        const SizedBox(height: 15),
        _ProductoInformation(
          producto: producto,
        ),
      ],
    );
  }
}

class _ProductoInformation extends ConsumerWidget {
  final Producto producto;

  const _ProductoInformation({
    required this.producto,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productoForm = ref.watch(productoFormProvider(producto));
    final mediaQuery = MediaQuery.of(context).size;
    final productoImpuestos = ref.watch(productoImpuestosStateProvider);
    //final identificacionesState = ref.watch(identificacionesStateProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: SizedBox(
              height: mediaQuery.height * 0.2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ProductoImageUpdater(
                    imageUrl: producto.imagen ?? '',
                    userId: producto.uid,
                    type: ImageType.avatar,
                  ),
                ],
              ),
            ),
          ),
          // Dropdown para seleccionar Producto o Servicio
          DropdownButtonFormField<String>(
            value: productoForm.tipoProducto.value.isNotEmpty
                ? productoForm.tipoProducto.value
                : null,
            decoration: InputDecoration(
              labelText: 'Tipo de Producto',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            items: const [
              DropdownMenuItem(
                value: 'Producto',
                child: Text('Producto'),
              ),
              DropdownMenuItem(
                value: 'Servicio',
                child: Text('Servicio'),
              ),
            ],
            onChanged: (value) {
              ref
                  .read(productoFormProvider(producto).notifier)
                  .onTipoProductoChanged(value!);
            },
          ),

          const SizedBox(
            height: 10,
          ),

          // Solo mostrar el campo 'Cédula Ruc' si tipoIdentificacion no está vacío
          CustomTextField(
            hint: '######',
            textCapitalization: TextCapitalization.characters,
            isTopField: true,
            isBottomField: true,
            label: 'Código Producto',
            initialValue: productoForm.codigo.value,
            onChanged: (value) => ref
                .read(productoFormProvider(producto).notifier)
                .onCodigoChanged(value),
            errorMessage: productoForm.codigo.errorMessage,
          ),

          const SizedBox(
            height: 10,
          ),

          CustomTextField(
            isTopField: true,
            isBottomField: true,
            label: 'Nombre',
            textCapitalization: TextCapitalization.characters,
            initialValue: productoForm.nombre.value,
            onChanged: (value) => ref
                .read(productoFormProvider(producto).notifier)
                .onNombreChanged(value),
            // onChanged: ref.read(franquiciadoFormProvider(franquiciado).notifier).onNombreChanged,
            errorMessage: productoForm.nombre.errorMessage,
          ),
          const SizedBox(
            height: 10,
          ),

          if (productoForm.tipoProducto.value != 'Servicio')
            CustomTextField(
              isTopField: true,
              isBottomField: true,
              label: 'Stock Producto',
              keyboardType: TextInputType.number,
              initialValue: productoForm.stock.value,
              onChanged: (value) => ref
                  .read(productoFormProvider(producto).notifier)
                  .onStockChanged(value),
              errorMessage: productoForm.stock.errorMessage,
            ),

          const SizedBox(
            height: 10,
          ),

          CustomTextField(
            isTopField: true,
            isBottomField: true,
            label: 'Precio',
            keyboardType: TextInputType.number,
            textCapitalization: TextCapitalization.none,
            initialValue: productoForm.precio.value,
            onChanged: (value) => ref
                .read(productoFormProvider(producto).notifier)
                .onPrecioChanged(value),
            errorMessage: productoForm.precio.errorMessage,
          ),

          const SizedBox(
            height: 10,
          ),
          // Visualización de impuestos seleccionados como chips
          if (productoForm.productoImpuestosIds.isNotEmpty)
            Center(
              child: Wrap(
                spacing: 6.0,
                children: productoForm.productoImpuestosIds.map((id) {
                  final impuesto = ref
                      .watch(productoImpuestosStateProvider)
                      .whenData((impuestos) =>
                          impuestos.firstWhere((imp) => imp.uid == id));
                  return impuesto.when(
                    data: (impuesto) => Chip(
                      label: Text(
                        impuesto.nombre,
                        style: context.typography.headlineSmall,
                      ),
                      onDeleted: () {
                        ref
                            .read(productoFormProvider(producto).notifier)
                            .onProductoImpuestoIdChanged(id);
                      },
                    ),
                    loading: () => const Chip(
                        label: CircularProgressIndicator(
                      strokeWidth: 2,
                    )),
                    error: (_, __) => const Chip(label: Text('Error')),
                  );
                }).toList(),
              ),
            ),
          const SizedBox(
            height: 10,
          ),
          // Botón para abrir el diálogo de selección de impuesto
          Center(
            child: ElevatedButton.icon(
              onPressed: () =>
                  _showImpuestoDialog(context, ref, productoImpuestos),
              icon: const Icon(
                Icons.add_circle_outline,
                size: 20,
                color: Colors
                    .white, // Ajusta este color si prefieres algo diferente
              ),
              label: const Text(
                'Agregar impuesto',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.white, // Cambia si prefieres un color diferente
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orangeAccent
                    .withOpacity(0.5), // Color de fondo del botón
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12), // Bordes redondeados
                ),
                elevation: 5, // Elevación para darle profundidad
                shadowColor:
                    Colors.orangeAccent.withOpacity(0.5), // Color de la sombra
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showImpuestoDialog(BuildContext context, WidgetRef ref,
      AsyncValue<List<ProductoImpuesto>> productoImpuesto) {
    final productoFormNotifier =
        ref.read(productoFormProvider(producto).notifier);
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.2),
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor:
              isDarkTheme ? Colors.grey[900]!.withOpacity(0.95) : Colors.white,
          child: StatefulBuilder(
            builder: (context, setState) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Seleccionar Impuestos',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isDarkTheme ? Colors.white : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 10),
                    productoImpuesto.when(
                      data: (impuestos) {
                        return SizedBox(
                          height: 250,
                          child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: impuestos.length,
                            itemBuilder: (context, index) {
                              final impuesto = impuestos[index];
                              final isSelected = ref
                                  .watch(productoFormProvider(producto))
                                  .productoImpuestosIds
                                  .contains(impuesto.uid);

                              return Card(
                                color: isSelected
                                    ? Colors.orange.withOpacity(0.1)
                                    : (isDarkTheme
                                        ? Colors.grey[850]
                                        : Colors.white),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: ListTile(
                                  title: Text(
                                    impuesto.nombre,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: isDarkTheme
                                          ? Colors.white
                                          : Colors.black87,
                                    ),
                                  ),
                                  subtitle: Text(
                                    'Tipo: ${impuesto.tipo}',
                                    style: TextStyle(
                                      color: isDarkTheme
                                          ? Colors.grey[400]
                                          : Colors.grey[600],
                                    ),
                                  ),
                                  trailing: isSelected
                                      ? const Icon(Icons.check_circle,
                                          color: Colors.orange)
                                      : const Icon(Icons.circle_outlined,
                                          color: Colors.grey),
                                  onTap: () {
                                    productoFormNotifier
                                        .onProductoImpuestoIdChanged(
                                            impuesto.uid);
                                             Navigator.pop(context);
                                    setState(
                                        () {
                                         
                                        }); // Actualizar el estado en el diálogo
                                  },
                                ),
                              );
                            },
                          ),
                        );
                      },
                      loading: () => const CircularProgressIndicator(),
                      error: (error, stackTrace) =>
                          const Text('Error al cargar los impuestos'),
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(
                          'Cerrar',
                          style: context.typography.headlineSmall?.copyWith(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}

// Método para guardar el producto en Firestore
Future<void> _saveProductoToFirestore(
    ProductoDataModel producto, BuildContext context) async {
  try {
    final firestore = FirebaseFirestore.instance;

    // Verificar si el producto ya existe por su código
    final querySnapshot = await firestore
        .collection('productos')
        .where('codigo', isEqualTo: producto.codigo)
        .get();

    if (querySnapshot.docs.isNotEmpty) {
      // Actualizar el producto existente
      final docRef = querySnapshot.docs.first.reference;
      await docRef.update(producto.toJson());
      // ignore: use_build_context_synchronously
      showSuccessMessage(
          context, 'Producto "${producto.nombre}" actualizado correctamente.');
    } else {
      // Crear el producto y capturar el ID generado
      final docRef =
          await firestore.collection('productos').add(producto.toJson());
      final newId = docRef.id;

      // Crear una nueva instancia del producto con el nuevo ID
      final productoConId = ProductoDataModel(
        uid: newId,
        idEmpresa: producto.idEmpresa,
        codigo: producto.codigo,
        nombre: producto.nombre,
        precio: producto.precio,
        stock: producto.stock,
        impuestosIds: producto.impuestosIds,
        imagen: producto.imagen,
        isEnabled: producto.isEnabled,
        tipoProducto: producto.tipoProducto,
        timestamp: producto.timestamp,
      );

      // ignore: use_build_context_synchronously
      showSuccessMessage(
          context, 'Producto "${productoConId.nombre}" creado correctamente.');
    }
  } catch (e) {
    // ignore: use_build_context_synchronously
    showErrorMessage(context, 'Error al guardar o actualizar el producto: $e');
  }
}

// Método para procesar los datos del archivo Excel
Future<void> _processExcelData(
    Uint8List fileBytes, BuildContext context, String selectedEmpresaId) async {
  try {
    final excel = Excel.decodeBytes(fileBytes);

    for (var table in excel.tables.keys) {
      if (excel.tables[table] == null) continue;
      final rows = excel.tables[table]!.rows;

      if (rows.isEmpty) {
        // ignore: use_build_context_synchronously
        showErrorMessage(context, 'El archivo Excel no contiene datos.');
        return;
      }

      final headers = rows.first
          .map((e) => e?.value?.toString().trim().toLowerCase())
          .toList();
      if (!_validarEncabezados(headers)) {
        showErrorMessage(
            // ignore: use_build_context_synchronously
            context,
            'El archivo Excel no tiene el formato esperado.');
        return;
      }

      for (int i = 1; i < rows.length; i++) {
        final row = rows[i];

        if (row.isEmpty ||
            row.every((cell) => cell == null || cell.value == null)) {
          continue; // Saltar filas vacías
        }

        // Procesar impuestos (IVA, ICE, IRBPNR)
        final impuestosIds =
            await _validarYProcesarImpuestos(row, headers, context);

        final producto = ProductoDataModel(
          uid: '',
          idEmpresa: selectedEmpresaId,
          codigo: row[0]?.value?.toString().trim() ?? '',
          nombre: row[1]?.value?.toString().trim() ?? '',
          precio: row[2]?.value?.toString().trim() ?? '0.0',
          stock: row[3]?.value?.toString().trim() ?? '0',
          tipoProducto: row[4]?.value?.toString().trim() ?? '',
          impuestosIds: impuestosIds,
          imagen: '',
          isEnabled: true,
          timestamp: DateTime.now(),
        );

        if (!_validarProducto(producto)) {
          showErrorMessage(context,
              'Error en la fila ${i + 1}: Datos incompletos o inválidos.');
          continue;
        }

        await _saveProductoToFirestore(producto, context);
      }

      showSuccessMessage(context, 'Datos procesados correctamente.');
    }
  } catch (e) {
    showErrorMessage(context, 'Error al procesar el archivo Excel: $e');
  }
}

Future<void> _pickAndProcessExcelFile(
    BuildContext context, String selectedEmpresaId) async {
  try {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['xlsx'],
    );

    // Verificar si se seleccionó un archivo
    if (result != null && result.files.isNotEmpty) {
      // Verificar si los bytes están disponibles
      final file = result.files.single;
      if (file.bytes != null) {
        await _processExcelData(file.bytes!, context, selectedEmpresaId);
      } else if (file.path != null) {
        // Leer el archivo directamente desde el sistema de archivos si `bytes` es null
        final fileBytes = await File(file.path!).readAsBytes();
        await _processExcelData(fileBytes, context, selectedEmpresaId);
      } else {
        showErrorMessage(context, 'No se pudo leer el archivo seleccionado.');
      }
    } else {
      showErrorMessage(context, 'No se seleccionó ningún archivo.');
    }
  } catch (e) {
    showErrorMessage(context, 'Error al procesar el archivo: $e');
  }
}

// Método para validar y procesar impuestos
Future<List<String>> _validarYProcesarImpuestos(
    List<Data?> row, List<String?> headers, BuildContext context) async {
  final firestore = FirebaseFirestore.instance;
  final List<String> impuestosIds = [];

  // Mapear los índices de las columnas de impuestos
  final Map<String, int> impuestosIndices = {
    'iva': headers.indexOf('iva'),
    'ice': headers.indexOf('ice'),
    'irbpnr': headers.indexOf('irbpnr'),
  };

  // Validar que los encabezados existan correctamente
  for (final entry in impuestosIndices.entries) {
    if (entry.value == -1) {
      showErrorMessage(context, 'Error: El encabezado "${entry.key}" no está presente en el archivo.');
      return []; // Abortamos si falta un encabezado
    }
  }

  bool tieneAlMenosUnImpuesto = false;

  try {
    // Iterar por los impuestos y procesar
    for (final entry in impuestosIndices.entries) {
      final impuesto = entry.key;
      final index = entry.value;

      final valor = row[index]?.value;

      // Validar valor
      if (valor != null && double.tryParse(valor.toString()) != null) {
        tieneAlMenosUnImpuesto = true;

        final sriImpuestoSnapshot = await firestore
            .collection('sriImpuesto')
            .where('nombre', isEqualTo: impuesto.toUpperCase())
            .get();

        if (sriImpuestoSnapshot.docs.isNotEmpty) {
          final sriImpuestoId = sriImpuestoSnapshot.docs.first.id;

          final productoImpuestoSnapshot = await firestore
              .collection('productoImpuesto')
              .where('sriImpuestoId', isEqualTo: sriImpuestoId)
              .where('valor', isEqualTo: valor.toString())
              .get();

          if (productoImpuestoSnapshot.docs.isNotEmpty) {
            impuestosIds.addAll(productoImpuestoSnapshot.docs.map((doc) => doc.id));
          } else {
            showErrorMessage(context,
                'Error: No se encontró ningún productoImpuesto con el valor "$valor" relacionado con el impuesto "$impuesto".');
          }
        } else {
          showErrorMessage(context, 'Error: No se encontró el impuesto "$impuesto" en sriImpuesto.');
        }
      }
    }

    if (!tieneAlMenosUnImpuesto) {
      showErrorMessage(context,
          'Error: La fila ${row.toString()} no tiene ningún impuesto válido (IVA, ICE, IRBPNR).');
    }
  } catch (e) {
    showErrorMessage(context, 'Error inesperado: $e');
  }

  return impuestosIds;
}


bool _validarEncabezados(List<String?> headers) {
  const expectedHeaders = [
    'codigo',
    'nombre',
    'precio',
    'stock',
    'tipoproducto',
    'iva',
    'ice',
    'irbpnr'
  ];

  return expectedHeaders.every((expected) => headers.contains(expected));
}

bool _validarProducto(ProductoDataModel producto) {
  return producto.codigo.isNotEmpty &&
      producto.nombre.isNotEmpty &&
      double.tryParse(producto.precio) != null &&
      int.tryParse(producto.stock) != null &&
      producto.tipoProducto.isNotEmpty &&
      producto.impuestosIds.isNotEmpty;
}

Future<List<String>> _validarImpuestos(String? impuestos) async {
  if (impuestos == null || impuestos.isEmpty) return [];

  final nombresImpuestos = impuestos.split(',').map((e) => e.trim()).toList();

  final firestore = FirebaseFirestore.instance;
  final querySnapshot = await firestore
      .collection('productoImpuesto')
      .where('nombre', whereIn: nombresImpuestos)
      .get();

  return querySnapshot.docs.map((doc) => doc.id).toList(); // Solo los uids
}
