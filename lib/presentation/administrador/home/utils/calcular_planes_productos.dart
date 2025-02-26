import 'package:intl/intl.dart';

import '../models/plan_comercial_api_model.dart';
import '../../../../data/models/order/producto_detalle_order.dart';
import '../models/producto_api_model.dart';
import '../service/plan_comercial_service.dart';

ProductoDetalleOrder calcularPlanesProductos(
    {required int cantidad,
    required ProductoApiModel producto,
    required List<PlanInfo> planInfos}) {
  final cantidadDivisible =
      producto.cantidadDivisible > 0 ? producto.cantidadDivisible : 1.0;
  final precio = (producto.preciosAgencias.precio.isNotEmpty &&
          _parsePrice(producto.preciosAgencias.precio) > 0)
      ? _parsePrice(producto.preciosAgencias.precio)
      : 0.0;
  final precioPvp = precio;

  double bonificacion = 0.0;
  double porcentajeDescuentoPromo = 0.0;
  PromocionProductoModel? promocionSeleccionada;
  double precioPromocionProducto = precio;

  DateTime now = DateTime.now();
  DateFormat dateFormat = DateFormat("dd/MM/yyyy");
  PlanInfo? planSeleccionado;

  // Filtrar planes con fecha válida
  List<PlanInfo> planesConFecha = planInfos
      .where((plan) =>
          plan.fechaInicio != null &&
          plan.fechaFin != null &&
          plan.fechaInicio!.isNotEmpty &&
          plan.fechaFin!.isNotEmpty)
      .toList();

  List<PlanInfo> planesValidos = planesConFecha.where((plan) {
    try {
      DateTime fechaInicio = dateFormat.parse(plan.fechaInicio);
      DateTime fechaFin = dateFormat.parse(plan.fechaFin);
      return now.isAfter(fechaInicio) && now.isBefore(fechaFin);
    } catch (e) {
      return false;
    }
  }).toList();

  if (planesValidos.isNotEmpty) {
    planesValidos.sort((a, b) {
      DateTime fechaInicioA = dateFormat.parse(a.fechaInicio!);
      DateTime fechaInicioB = dateFormat.parse(b.fechaInicio!);
      return fechaInicioB.compareTo(fechaInicioA);
    });
    planSeleccionado = planesValidos.first;
  } else {
    // Si no hay planes válidos, usar el plan fijo (sin fecha o con strings vacíos)
    planSeleccionado = planInfos.firstWhere((plan) =>
        (plan.fechaInicio == null || plan.fechaInicio!.isEmpty) &&
        (plan.fechaFin == null || plan.fechaFin!.isEmpty));
  }

  if (planSeleccionado != null &&
      planSeleccionado.promociones != null &&
      planSeleccionado.promociones!.isNotEmpty) {
    final promociones = planSeleccionado.promociones!;
    final sortedPromociones = promociones
        .where((promo) =>
            int.tryParse(promo.cantidadPromocionProducto.toString()) != null)
        .toList()
      ..sort((a, b) => -int.parse(a.cantidadPromocionProducto.toString())
          .compareTo(int.parse(b.cantidadPromocionProducto.toString())));

    for (var promo in sortedPromociones) {
      final cantidadPromocion =
          int.parse(promo.cantidadPromocionProducto.toString());
      if (cantidadPromocion <= cantidad) {
        promocionSeleccionada = promo;
        break;
      }
    }
  }

  if (promocionSeleccionada != null) {
    final cantidadBonificacionPromocion = double.parse(
        promocionSeleccionada.cantidadBonificacionPromocionProducto.toString());
    final vecesPromocionAplica = (cantidad /
            int.parse(
                promocionSeleccionada.cantidadPromocionProducto.toString()))
        .floor();

    if (promocionSeleccionada.tipoPromocionProducto != "P") {
      bonificacion =
          vecesPromocionAplica * cantidadBonificacionPromocion * precio;
    }

    porcentajeDescuentoPromo = double.parse(
        promocionSeleccionada.porcentajeDescuentoPromocionProducto.toString());
    precioPromocionProducto =
        double.parse(promocionSeleccionada.precioPromocionProducto.toString());
  }

  final pfinal = precio - (precio * porcentajeDescuentoPromo) / 100;
  final pvpReal = (precio * cantidad).toString();
  final totalProductos = precio * cantidad;
  final descuento =
      (bonificacion + totalProductos) * (porcentajeDescuentoPromo / 100);
  final subtotal = (bonificacion + totalProductos) - descuento;
  final impuesto = subtotal *
      (double.parse(producto.impuestos.valorImpuesto.toString()) / 100);
  final total = subtotal + impuesto;

  return ProductoDetalleOrder(
    pvpr: pvpReal,
    codigo: producto.codigoFranquicia,
    producto: producto.nombre,
    cantidadCaja: cantidad.toString(),
    bonificacionCaja: (bonificacion / precio).toString(),
    precioCaja: precio.toString(),
    precioFinal: pfinal.toString(),
    desc: porcentajeDescuentoPromo.toString(),
    descVal: descuento.toString(),
    impuestos: impuesto.toString(),
    subtotal: subtotal.toString(),
    total: total.toString(),
    costo: '',
    utilidad: '',
    div: cantidadDivisible.toString(),
  );
}

// ProductoDetalleOrder calcularPlanesProductos(
//     {required int cantidad,
//     required ProductoApiModel producto,
//     required List<PlanInfo> planInfos}) {
//   final cantidadDivisible = (producto.cantidadDivisible.toString().isNotEmpty
//       ? producto.cantidadDivisible
//       : 1.0); // Usar 1.0 como valor predeterminado si no hay datos

//   // Verificar si productsPricesAgencies tiene elementos y controlar nulos en precioFarma
//   final precio = (producto.preciosAgencias.precio.isNotEmpty &&
//           _parsePrice(producto.preciosAgencias.precio) > 0)
//       ? _parsePrice(producto.preciosAgencias.precio)
//       : 0.0; // Usar 0.0 si no hay precioFarma válid

//   final precioPvp = producto.preciosAgencias.precio.isNotEmpty
//       ? _parsePrice(producto.preciosAgencias.precio)
//       : 0.0; // Usar 0.0 si no hay pvf válido

//   double bonificacion = 0.0;
//   double porcentajeDescuentoPromo = 0.0;
//   PromocionProductoModel? promocionSeleccionada;
//   double precioPromocionProducto = precio;
//   // Aplicar promociones solo si hay planes disponibles

//   if (planInfos.isNotEmpty) {
//     final promociones = planInfos.first.promociones;

//     if (promociones != null && promociones.isNotEmpty) {
//       // Ordenamos las promociones de mayor a menor basándonos en la cantidad de la promoción
//       final sortedPromociones = promociones
//           .where((promo) =>
//               int.tryParse(promo.cantidadPromocionProducto.toString()) !=
//               null)
//           .toList()
//         ..sort((a, b) => -int.parse(a.cantidadPromocionProducto.toString())
//             .compareTo(int.parse(b.cantidadPromocionProducto.toString())));

//       // Buscamos la promoción que mejor se ajuste a la cantidad del carrito
//       for (var promo in sortedPromociones) {
//         final cantidadPromocion =
//             int.parse(promo.cantidadPromocionProducto.toString());
//         if (cantidadPromocion <= cantidad) {
//           promocionSeleccionada = promo;
//           break;
//         }
//       }
//     }
//   }

//   if (promocionSeleccionada != null) {
//     final cantidadBonificacionPromocion = double.parse(promocionSeleccionada
//             .cantidadBonificacionPromocionProducto
//             .toString());
//     final vecesPromocionAplica = (cantidad /
//             int.parse(
//                 promocionSeleccionada.cantidadPromocionProducto.toString()))
//         .floor();

//     if (promocionSeleccionada.tipoPromocionProducto != "P") {
//       bonificacion =
//           vecesPromocionAplica * cantidadBonificacionPromocion * precio;
//     }

//     porcentajeDescuentoPromo = double.parse(
//         promocionSeleccionada.porcentajeDescuentoPromocionProducto.toString());
//     precioPromocionProducto = double.parse(
//         promocionSeleccionada.precioPromocionProducto.toString());
//   }

//   final pfinal = precio - (precio * porcentajeDescuentoPromo) / 100;
//   final pvpReal = (precio * cantidad).toString();
//   final totalProductos = precio * cantidad;
//   final descuento =
//       (bonificacion + totalProductos) * (porcentajeDescuentoPromo / 100);
//   final subtotal = (bonificacion + totalProductos) - descuento;
//   final impuesto = subtotal *
//       (double.parse(producto.impuestos.valorImpuesto.toString()) /
//           100);
//   final total = subtotal + impuesto;

//   final productOrder = ProductoDetalleOrder(
//     pvpr: pvpReal,
//     codigo: producto.codigoFranquicia,
//     producto: producto.nombre,
//     cantidadCaja: cantidad.toString(),
//     bonificacionCaja: (bonificacion / precio).toString(),
//     precioCaja: precio.toString(),
//     precioFinal: (pfinal).toString(),
//     desc: porcentajeDescuentoPromo.toString(),
//     descVal: descuento.toString(),
//     impuestos: impuesto.toString(),
//     subtotal: subtotal.toString(),
//     total: total.toString(),
//     costo: '',
//     utilidad: '',
//     div: cantidadDivisible.toString(),
//   );

//   return productOrder;
// }

double _parsePrice(dynamic value) {
  if (value is String) {
    return double.tryParse(value) ?? 0.0;
  } else if (value is double || value is int) {
    return value.toDouble();
  } else {
    return 0.0;
  }
}
