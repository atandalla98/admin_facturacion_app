import 'package:admin_facturacion_app/presentation/administrador/home/empresa_sucursal/empresa_seleccion_page.dart';
import 'package:admin_facturacion_app/presentation/facturacion/provider/upload_firma_electronica_provider.dart';
import 'package:admin_facturacion_app/presentation/facturacion/state/detalle_factura_state.dart';
import 'package:admin_facturacion_app/presentation/facturacion/widgets/dialog_progress_bar_file.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';

import '../../../domain/entity/entity.dart';
import '../../administrador/empresa/state/empresa_state.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../administrador/profile/widgets/image_progress.dart';

class UploadFirmaElectronicaContainer extends ConsumerWidget {
  const UploadFirmaElectronicaContainer({
    super.key,
    required this.type,
  });

  final FileTypeFactura type;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Obtener la empresa seleccionada y sus detalles
    final selectedIdEmpresa = ref.watch(selectedEmpresaProvider);
    final empresaProvider =
        ref.watch(empresaDetailStateProvider(selectedIdEmpresa ?? ''));

    return empresaProvider.when(
      data: (empresa) {
        final urlFile = empresa.urlFileFacturaElectronica;
        final hasFile = urlFile != null && urlFile.isNotEmpty;

        // Extraer el nombre del archivo de la URL
        // final fileName = hasFile ? urlFile.split('/').last : null; // Obtener solo el nombre

        return Center(
          child: GestureDetector(
            onTap: hasFile
                ? null
                : () async {
                    // Seleccionar archivo usando FilePicker
                    final result = await FilePicker.platform.pickFiles(
                      type: FileType.custom,
                      allowedExtensions: [
                        'pdf',
                        'p12',
                        'pfx'
                      ], // Extensiones permitidas
                    );

                    if (result != null && result.files.isNotEmpty) {
                      // Crear los metadatos del archivo
                      final metaData = UploadFileFacturaMetadata(
                        uid: selectedIdEmpresa ?? '',
                        filePath: result.files.single.path!,
                        type: type,
                      );

                      // Ejecutar el proceso de subida usando el provider
                      ref.read(updateFileFacturaStateProvider(metaData));

                      if (context.mounted) {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return DialogProgressBarFile(metaData: metaData);
                          },
                        );
                      }
                    }
                  },
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Contenedor principal
                AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  height: 70,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: hasFile
                        ? const LinearGradient(
                            colors: [Color(0xFF43A047), Color(0xFF66BB6A)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : const LinearGradient(
                            colors: [Color(0xFF6A1B9A), Color(0xFFAB47BC)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                ),
                // Contenido dependiendo del estado
                if (hasFile)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        flex: 3,
                        child: Lottie.asset(
                          'assets/animations/firma-lottie.json',
                          width: 50,
                          height: 50,
                          repeat: true,
                        ),
                      ),
                      const SizedBox(width: 3),
                      Expanded(
                        flex: 7,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Text(
                              "Firma Electronica cargada correctamente",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              textAlign: TextAlign.start,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              "Fecha: ${empresa.timestamp.toLocal().toString().split(' ')[0]}",
                              style: const TextStyle(
                                color: Color.fromARGB(230, 255, 255, 255),
                                fontSize: 10,
                              ),
                              textAlign: TextAlign.start,
                            ),
                          ],
                        ),
                      ),
                    ],
                  )
                else
                  Container(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Lottie.asset(
                            'assets/animations/firma-lottie.json',
                            width: 50,
                            height: 50,
                            repeat: true,
                          ),
                        ),
                        const SizedBox(width: 3),
                        const Expanded(
                          flex: 7,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "Subir Firma Electrónica",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.start,
                              ),
                              SizedBox(height: 2),
                              Text(
                                "Solo se permiten archivos *.p12 o *.pfx.",
                                style: TextStyle(
                                  color: Color.fromARGB(230, 255, 255, 255),
                                  fontSize: 10,
                                ),
                                textAlign: TextAlign.start,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        );
      },
      loading: () => const CircularProgressIndicator(),
      error: (error, _) => Text("Error: $error"),
    );
  }
}
