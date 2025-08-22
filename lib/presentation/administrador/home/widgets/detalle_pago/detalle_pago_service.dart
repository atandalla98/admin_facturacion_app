import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/producto_api_model.dart';
import 'detalle_pago_modelo.dart';

class DetallePagoService {
  static Future<DetallePagoModelo> calcularTotales(
      Ref ref, ProductoApiModel producto, int cantidad) async {
    // Crear la instancia del modelo
    DetallePagoModelo detalle = DetallePagoModelo(
      uid: producto.idProducto.toString(),
      nombre: producto.nombre,
      precio: double.parse(producto.preciosAgencias.precio),
      iva: 0.0,
      ice: 0.0,
      irbpnr: 0.0,
      cantidad: cantidad,
    );

    // Inicializar variables
    double subtotalProducto = detalle.precio * cantidad;
    double subtotalSinIVA = 0.0; // Base sin IVA
    double subtotalConIVA = 0.0; // Base con IVA
    double impuestoIVA = 0.0;
    double impuestoICE = 0.0;
    double impuestoIRBPNR = 0.0;

    // Determinar si el producto tiene IVA o no
    bool tieneIVA = false;

    // Lista para almacenar los detalles de los impuestos
    List<TotalImpuestoModelo> detallesImpuestos = [];
    List<ImpuestoModelo> impuestosModel = [];

    // Calcular impuestos
    final impuesto = producto.impuestos;

    double porcentajeImpuesto = double.tryParse(impuesto.valorImpuesto) ?? 0.0;
    double valorImpuesto = 0.0;

    // **🔹 Verificar tipo de impuesto**
    if (impuesto.nombreImpuesto.contains("IVA") && porcentajeImpuesto > 0) {
      tieneIVA = true;
      valorImpuesto = subtotalProducto * (porcentajeImpuesto / 100);
      impuestoIVA += valorImpuesto;
    } else if (impuesto.nombreImpuesto.contains("ICE")) {
      valorImpuesto = porcentajeImpuesto * cantidad;
      impuestoICE += valorImpuesto;
    } else if (impuesto.nombreImpuesto.contains("IRBPNR")) {
      valorImpuesto = porcentajeImpuesto * cantidad;
      impuestoIRBPNR += valorImpuesto;
    }

    // Agregar detalles del impuesto
    detallesImpuestos.add(TotalImpuestoModelo(
      sriCodigo: impuesto.sriCodigo,
      codigoPorcentaje: impuesto.sriCodigo,
      baseImponible: subtotalProducto,
      valor: valorImpuesto,
    ));

    impuestosModel.add(ImpuestoModelo(
      sriCodigo: impuesto.sriCodigo,
      tarifa: impuesto.valorImpuesto,
      codigoPorcentaje: impuesto.sriCodigo,
      baseImponible: subtotalProducto,
      valor: valorImpuesto,
    ));
    // Asignar a los subtotales
    if (tieneIVA) {
      subtotalConIVA = subtotalProducto;
    } else {
      subtotalSinIVA = subtotalProducto;
    }

    // Total de impuestos
    double totalImpuestos = impuestoIVA + impuestoICE + impuestoIRBPNR;

    // Calcular total del producto
    double totalProducto = subtotalProducto + totalImpuestos;

    // Subtotal global (sin impuestos)
    double subtotalGlobal = subtotalConIVA + subtotalSinIVA;

    // Actualizar valores en el modelo
    // **Asignar valores correctos a `detalle`**
    detalle.subtotalConIVA = subtotalConIVA;
    detalle.subtotalSinIVA = subtotalSinIVA;
    detalle.subtotal = subtotalGlobal;
    detalle.pvpReal = subtotalProducto;
    detalle.impuestoIVA = impuestoIVA;
    detalle.impuestoICE = impuestoICE;
    detalle.impuestoIRBPNR = impuestoIRBPNR;
    detalle.totalImpuestos = totalImpuestos;
    detalle.total = totalProducto;

    detalle.total = totalProducto;
    print("✅ Asignación Correcta: detalle.total = ${detalle.total}");

    // Guardar los detalles de los impuestos en un Provider
    // ref.read(totalImpuestosProvider.notifier).state = detallesImpuestos;
    // ref.read(impuestosByProductoProvider.notifier).state = impuestosModel;

    return detalle;
  }
}

class TotalImpuestoModelo {
  final String sriCodigo;
  final String codigoPorcentaje;
  final double baseImponible;
  final double valor;

  TotalImpuestoModelo({
    required this.sriCodigo,
    required this.codigoPorcentaje,
    required this.baseImponible,
    required this.valor,
  });
}

class ImpuestoModelo {
  final String sriCodigo;
  final String codigoPorcentaje;
  final String tarifa;
  final double baseImponible;
  final double valor;

  ImpuestoModelo({
    required this.sriCodigo,
    required this.codigoPorcentaje,
    required this.tarifa,
    required this.baseImponible,
    required this.valor,
  });
}


// class DetallePagoService {
  

//   static Future<DetallePagoModelo> calcularTotales(
//       Ref ref, ProductoApiModel producto, int cantidad) async {
//     // Crear la instancia del modelo
//     DetallePagoModelo detalle = DetallePagoModelo(
//       uid: producto.idProducto,
//       nombre: producto.nombre,
//       precio: double.parse(producto.preciosAgencias.precio),
//       iva: 0.0,
//       ice: 0.0,
//       irbpnr: 0.0,
//       cantidad: cantidad,
//     );

//     // Inicializar variables
//     double subtotalProducto = detalle.precio * cantidad;
//     double subtotalSinIVA = 0.0; // Base sin IVA
//     double subtotalConIVA = 0.0; // Base con IVA
//     double impuestoIVA = 0.0;
//     double impuestoICE = 0.0;
//     double impuestoIRBPNR = 0.0;

//     // Determinar si el producto tiene IVA o no
//     bool tieneIVA = false;

//     // Lista para almacenar los detalles de los impuestos
//     List<TotalImpuestoModelo> detallesImpuestos = [];
//     List<ImpuestoModelo> impuestosModel = [];

//     // Calcular impuestos
//     for (final impuesto in producto.impuestos) {
//       double porcentajeImpuesto =
//           double.tryParse(impuesto.valorImpuesto) ?? 0.0;
//       double valorImpuesto = 0.0;

//       // **🔹 Verificar tipo de impuesto**
//       if (impuesto.nombreImpuesto.contains("IVA") && porcentajeImpuesto > 0) {
//         tieneIVA = true;
//         valorImpuesto = subtotalProducto * (porcentajeImpuesto / 100);
//         impuestoIVA += valorImpuesto;
//       } else if (impuesto.nombreImpuesto.contains("ICE")) {
//         valorImpuesto = porcentajeImpuesto * cantidad;
//         impuestoICE += valorImpuesto;
//       } else if (impuesto.nombreImpuesto.contains("IRBPNR")) {
//         valorImpuesto = porcentajeImpuesto * cantidad;
//         impuestoIRBPNR += valorImpuesto;
//       }

//       // Agregar detalles del impuesto
//       detallesImpuestos.add(TotalImpuestoModelo(
//         sriCodigo: impuesto.sriCodigo,
//         codigoPorcentaje: impuesto.sriCodigo,
//         baseImponible: subtotalProducto,
//         valor: valorImpuesto,
//       ));

//       impuestosModel.add(ImpuestoModelo(
//         sriCodigo: impuesto.sriCodigo,
//         tarifa: impuesto.valorImpuesto,
//         codigoPorcentaje: impuesto.sriCodigo,
//         baseImponible: subtotalProducto,
//         valor: valorImpuesto,
//       ));
//     }

//     // Asignar a los subtotales
//     if (tieneIVA) {
//       subtotalConIVA = subtotalProducto;
//     } else {
//       subtotalSinIVA = subtotalProducto;
//     }

//     // Total de impuestos
//     double totalImpuestos = impuestoIVA + impuestoICE + impuestoIRBPNR;

//     // Calcular total del producto
//     double totalProducto = subtotalProducto + totalImpuestos;

//     // Subtotal global (sin impuestos)
//     double subtotalGlobal = subtotalConIVA + subtotalSinIVA;

//     // Actualizar valores en el modelo
//     // **Asignar valores correctos a `detalle`**
//     detalle.subtotalConIVA = subtotalConIVA;
//     detalle.subtotalSinIVA = subtotalSinIVA;
//     detalle.subtotal = subtotalGlobal;
//     detalle.pvpReal = subtotalProducto;
//     detalle.impuestoIVA = impuestoIVA;
//     detalle.impuestoICE = impuestoICE;
//     detalle.impuestoIRBPNR = impuestoIRBPNR;
//     detalle.totalImpuestos = totalImpuestos;
//     detalle.total = totalProducto;

//     detalle.total = totalProducto;
//     print("✅ Asignación Correcta: detalle.total = ${detalle.total}");

//     // Guardar los detalles de los impuestos en un Provider
//     // ref.read(totalImpuestosProvider.notifier).state = detallesImpuestos;
//     // ref.read(impuestosByProductoProvider.notifier).state = impuestosModel;

//     return detalle;
//   }
// }

// class TotalImpuestoModelo {
//   final String sriCodigo;
//   final String codigoPorcentaje;
//   final double baseImponible;
//   final double valor;

//   TotalImpuestoModelo({
//     required this.sriCodigo,
//     required this.codigoPorcentaje,
//     required this.baseImponible,
//     required this.valor,
//   });
// }

// class ImpuestoModelo {
//   final String sriCodigo;
//   final String codigoPorcentaje;
//   final String tarifa;
//   final double baseImponible;
//   final double valor;

//   ImpuestoModelo({
//     required this.sriCodigo,
//     required this.codigoPorcentaje,
//     required this.tarifa,
//     required this.baseImponible,
//     required this.valor,
//   });
// }
