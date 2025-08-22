import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/common/common.dart';
import '../presentation/administrador/home/widgets/home_card_empresa.dart';
import '../presentation/administrador/home/widgets/home_container_precio_vacio.dart';
import 'seleccion_agencia.dart';

class AgencyDetailsScreen extends ConsumerStatefulWidget {
  const AgencyDetailsScreen({Key? key}) : super(key: key);

  @override
  AgencyDetailsScreenState createState() => AgencyDetailsScreenState();
}

class AgencyDetailsScreenState extends ConsumerState<AgencyDetailsScreen> {
  final TextEditingController _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _startBarcodeScanner();
  }

  void _startBarcodeScanner() {
    Future.delayed(Duration.zero, () async {
      // Simula la lectura automática del código de barras
      _onBarcodeScanned("1234567890");
    });
  }

  void _onBarcodeScanned(String barcode) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Código escaneado: $barcode')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return CommonPageScaffold(
      automaticallyImplyLeading: false,
      withPadding: false,
      title: 'Autorización de acceso',
      child: Padding(
        padding:
            EdgeInsets.symmetric(horizontal: size.width * 0.1, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: BounceInLeft(
                        child: const HomeEmpresaCard(),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: BounceInRight(
                        child: const HomeContainerPrecioVacio(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Text(
              'Ingresa el nombre del encargado',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Nombre del encargado',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _startBarcodeScanner,
              icon: const Icon(Icons.qr_code_scanner),
              label: const Text('Escanear código'),
              style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(vertical: 15, horizontal: 30)),
            ),
          ],
        ),
      ),
    );
  }
}
