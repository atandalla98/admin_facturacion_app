
import 'package:admin_facturacion_app/presentation/administrador/settingsSRI/providers/comprobante_electronico_state.dart';
import 'package:admin_facturacion_app/presentation/shared/shared.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/core.dart';
import '../../models/comprobante_electronico.dart';

import '../../utils/calcular_digito_verificador.dart';
class ComprobanteElectronicoCreate extends ConsumerStatefulWidget {
  const ComprobanteElectronicoCreate({super.key});

  @override
  ComprobanteElectronicoCreateState createState() => ComprobanteElectronicoCreateState();
}

class ComprobanteElectronicoCreateState extends ConsumerState<ComprobanteElectronicoCreate> {
void _submitForm(BuildContext context) {
  // Crear la instancia del modelo con los datos del formulario
  final comprobanteElectronico = ComprobanteElectronicoSRIDataModel(
    uid: '', // El UID será asignado por Firestore automáticamente
    fechaEmision: '20241126', // Ejemplo de fecha en formato ddmmaaaa
    tipoComprobante: '01', // Código de tipo de comprobante (2 dígitos)
    numeroRUC: '1724393564001', // Ejemplo de RUC (13 dígitos)
    tipoAmbiente: '2', // Tipo de ambiente (1 dígito)
    serie: '001001', // Serie (6 dígitos)
    numeroComprobante: '000000001', // Número secuencial (9 dígitos)
    codigoNumerico: '12345678', // Código numérico (8 dígitos)
    tipoEmision: '1', // Tipo de emisión (1 dígito)
    digitoVerificador: '', // Este se calculará a continuación
    isEnabled: true,
    timestamp: DateTime.now(),
  );

  // Generar la clave de acceso parcial (sin el dígito verificador)
  String claveAccesoParcial = comprobanteElectronico.generarClaveAcceso();

  // Calcular el dígito verificador
  int digitoVerificador = calcularDigitoVerificadorClaveAcceso(claveAccesoParcial);

  // Agregar el dígito verificador al modelo
  final comprobanteFinal = comprobanteElectronico.copyWith(
    digitoVerificador: digitoVerificador.toString(),
  );

  // Subir el modelo final a Firestore u otra lógica necesaria
  ref.read(createComprobanteElectronicoSRIProvider(comprobanteFinal).future).then((_) {
    // ignore: use_build_context_synchronously
    showSuccessMessage(context, 'Comprobante Electrónico creado con éxito');
    // ignore: use_build_context_synchronously
    Navigator.pop(context);
  }).catchError((error) {
    // ignore: use_build_context_synchronously
    showErrorMessage(context, 'Error: $error');
  });
}


  @override
  Widget build(BuildContext context) {
    return CommonPageScaffold(
      title: 'Crear Comprobante Electrónico',
      child: Center(
        child: ElevatedButton.icon(
          onPressed: () => _submitForm(context),
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(150, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
          icon: const Icon(Icons.add, size: 18),
          label: const Text(
            'Crear',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
