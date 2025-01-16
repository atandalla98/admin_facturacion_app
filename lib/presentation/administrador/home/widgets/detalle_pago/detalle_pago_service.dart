
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../domain/domain.dart';
import '../../../productos/state/producto_impuesto/producto_impuesto_state.dart';
import '../../../productos/state/producto_impuesto/sri_impuesto_state.dart';
import '../../../../facturacion/state/detalle_factura_state.dart';
import 'detalle_pago_modelo.dart';



class DetallePagoService {
  static Future<DetallePagoModelo> calcularTotales(
      Ref ref, Producto producto, int cantidad) async {
    // Crear la instancia del modelo
    DetallePagoModelo detalle = DetallePagoModelo(
      uid: producto.uid,
      nombre: producto.nombre,
      precio: double.parse(producto.precio),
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
    for (final impuestoId in producto.impuestosIds) {
      final impuesto = await ref
          .read(productoImpuestoDetailStateProvider(impuestoId).future);
      final impuestoSRI = await ref
          .read(sriImpuestoDetailStateProvider(impuesto.sriImpuestoId).future);

      double valorImpuesto = 0.0;

      if (impuestoSRI.nombre == 'IVA' && double.parse(impuesto.valor) > 0) {
        tieneIVA = true; // Producto con IVA
        valorImpuesto = subtotalProducto * (double.parse(impuesto.valor) / 100);
        impuestoIVA += subtotalProducto * (double.parse(impuesto.valor) / 100);
      } else if (impuestoSRI.nombre == 'ICE') {
        valorImpuesto = double.parse(impuesto.valor) * cantidad;
        impuestoICE += double.parse(impuesto.valor) * cantidad;
      } else if (impuestoSRI.nombre == 'IRBPNR') {
        valorImpuesto = double.parse(impuesto.valor) * cantidad;
        impuestoIRBPNR += double.parse(impuesto.valor) * cantidad;
      }

         // Agregar detalles del impuesto
      detallesImpuestos.add(TotalImpuestoModelo(
        sriCodigo: impuestoSRI.codigo,
        codigoPorcentaje: impuesto.sriCodigo,
        baseImponible: subtotalProducto,
        valor: valorImpuesto,
      ));

       impuestosModel.add(ImpuestoModelo(
        sriCodigo: impuestoSRI.codigo,
        tarifa: impuesto.valor,
        codigoPorcentaje: impuesto.sriCodigo,
        baseImponible: subtotalProducto,
        valor: valorImpuesto,
      ));
    }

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
    detalle.subtotalConIVA = subtotalConIVA.toStringAsFixed(2);
    detalle.subtotalSinIVA = subtotalSinIVA.toStringAsFixed(2);
    detalle.subtotal = subtotalGlobal.toStringAsFixed(2);
    detalle.pvpReal = subtotalProducto.toStringAsFixed(2);
    detalle.impuestoIVA = impuestoIVA.toStringAsFixed(2);
    detalle.impuestoICE = impuestoICE.toStringAsFixed(2);
    detalle.impuestoIRBPNR = impuestoIRBPNR.toStringAsFixed(2);
    detalle.totalImpuestos = totalImpuestos.toStringAsFixed(2);
    detalle.total = totalProducto.toStringAsFixed(2);

     // Guardar los detalles de los impuestos en un Provider
    ref.read(totalImpuestosProvider.notifier).state = detallesImpuestos;
    ref.read(impuestosByProductoProvider.notifier).state = impuestosModel;
    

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
//       Ref ref, Producto producto, int cantidad) async {
//     // Crear la instancia de DetallePagoModelo
//     DetallePagoModelo detalle = DetallePagoModelo(
//       nombre: producto.nombre,
//       precio: double.parse(producto.precio),
//       iva: 0.0,  // IVA, ICE e IRBPNR se actualizarán según los impuestos obtenidos
//       ice: 0.0,
//       irbpnr: 0.0,
//       cantidad: cantidad,
//     );

//     // Cálculo del subtotal inicial (precio base sin IVA)
//     double subtotalProducto = detalle.precio * cantidad;
//     double subtotalSinIVA = subtotalProducto;  // El subtotal sin IVA es igual al subtotal base
//     double subtotalConIVA = 0.0;  // Se calculará después de agregar el IVA
//     double impuestoIVA = 0.0;
//     double impuestoICE = 0.0;
//     double impuestoIRBPNR = 0.0;

//     // Calcular impuestos para cada impuesto en el producto
//     for (final impuestoId in producto.impuestosIds) {
//       final impuesto = await ref.read(productoImpuestoDetailStateProvider(impuestoId).future);
//       final impuestoSRI = await ref.read(sriImpuestoDetailStateProvider(impuesto.sriImpuestoId).future);

//       if (impuestoSRI.nombre == 'IVA') {
//         // Calcular el impuesto IVA
//         impuestoIVA += subtotalProducto * (double.parse(impuesto.valor) / 100);
//       } else if (impuestoSRI.nombre == 'ICE') {
//         // Calcular el impuesto ICE
//         impuestoICE += double.parse(impuesto.valor) * cantidad;
//       } else if (impuestoSRI.nombre == 'IRBPNR') {
//         // Calcular el impuesto IRBPNR
//         impuestoIRBPNR += double.parse(impuesto.valor) * cantidad;
//       }
//     }

//     // Calcular el subtotal con IVA: es el subtotalProducto más el IVA
//     subtotalConIVA = subtotalProducto + impuestoIVA;

//     // Sumar todos los impuestos (IVA, ICE, IRBPNR)
//     double totalImpuestos = impuestoIVA + impuestoICE + impuestoIRBPNR;

//     // Calcular el total del producto (con IVA y otros impuestos)
//     double totalProducto = subtotalProducto + totalImpuestos;

//     // Asignar valores calculados al modelo
//     detalle.subtotalConIVA = subtotalConIVA.toStringAsFixed(2);  // Subtotal con IVA
//     detalle.subtotalSinIVA = subtotalSinIVA.toStringAsFixed(2);  // Subtotal sin IVA
//     detalle.pvpReal = subtotalProducto.toStringAsFixed(2);        // Precio base
//     detalle.impuestoIVA = impuestoIVA.toStringAsFixed(2);        // IVA
//     detalle.impuestoICE = impuestoICE.toStringAsFixed(2);        // ICE
//     detalle.impuestoIRBPNR = impuestoIRBPNR.toStringAsFixed(2);    // IRBPNR
//     detalle.totalImpuestos = totalImpuestos.toStringAsFixed(2);  // Total de impuestos
//     detalle.total = totalProducto.toStringAsFixed(2);             // Total con impuestos

//     return detalle;
//   }
// }
