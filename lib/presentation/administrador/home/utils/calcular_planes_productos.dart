
  import '../models/plan_comercial_api_model.dart';
import '../models/product_order.dart';
import '../models/producto_api_model.dart';
import '../service/plan_comercial_service.dart';

ProductOrder calcularPlanesProductos({required int cantidad, required ProductoApiModel producto, required List<PlanInfo> planInfos}) {
  // if (cartItem.quantity < 0) return;

    // final product = cartItem.product;
    // Si no hay precio seleccionado, usar cantidad divisible como 1
    // Verificar si companiesProducts tiene elementos y controlar nulos
  final cantidadDivisible = (producto.cantidadDivisible.isNotEmpty
          ? double.parse(producto.cantidadDivisible ?? '1')
          : 1.0); // Usar 1.0 como valor predeterminado si no hay datos

  // Verificar si productsPricesAgencies tiene elementos y controlar nulos en precioFarma
  final precioFarma = (producto.preciosAgencias.isNotEmpty && _parsePrice(producto.preciosAgencias[0].precioFarma) > 0)
          ? _parsePrice(producto.preciosAgencias[0].precioFarma) * cantidadDivisible
          : 0.0; // Usar 0.0 si no hay precioFarma válido
    //final precioFarma = double.parse(product.productsPricesAgencies[0].precioFarma ?? '0');
    //final precioFarma = cartItem.precioSeleccionado ?? double.parse(product.productsPricesAgencies[0].precioFarma ?? '0'); // Utiliza selectedPrice si se proporciona

    final precioFarmaFinal = precioFarma ;
    final precioPvp = producto.preciosAgencias.isNotEmpty
      ? _parsePrice(producto.preciosAgencias[0].precioFarma)
      : 0.0; // Usar 0.0 si no hay pvf válido
    

    double bonificacion = 0.0;
    double porcentajeDescuentoPromo = 0.0;
    double precioPromocionProducto = precioFarmaFinal;

    PromocionProductoModel? promocionSeleccionada;
    
    final promociones = planInfos.first.promociones;
    if (promociones != null && promociones.isNotEmpty) {
      // Ordenamos las promociones de mayor a menor basándonos en la cantidad de la promoción
      final sortedPromociones = promociones
          .where((promo) => int.tryParse(promo.cantidadPromocionProducto.toString() ?? '0') != null)
          .toList()
        ..sort((a, b) => -int.parse(a.cantidadPromocionProducto.toString()).compareTo(int.parse(b.cantidadPromocionProducto.toString())));

      // Buscamos la promoción que mejor se ajuste a la cantidad del carrito
      for (var promo in sortedPromociones) {
        final cantidadPromocion = int.parse(promo.cantidadPromocionProducto.toString() ?? '0');
        if (cantidadPromocion <= cantidad) {
          promocionSeleccionada = promo;
          break;
        }
      }
    } 

    if (promocionSeleccionada != null) {
      final cantidadBonificacionPromocion = double.parse(promocionSeleccionada.cantidadBonificacionPromocionProducto.toString() ?? '0');
      final vecesPromocionAplica = (cantidad / int.parse(promocionSeleccionada.cantidadPromocionProducto.toString() ?? '1')).floor();

      if (promocionSeleccionada.tipoPromocionProducto != "P") {
        bonificacion = vecesPromocionAplica * cantidadBonificacionPromocion * precioFarmaFinal;
      }
      
      porcentajeDescuentoPromo = double.parse(promocionSeleccionada.porcentajeDescuentoPromocionProducto.toString() ?? '0');
      precioPromocionProducto =  double.parse(promocionSeleccionada.precioPromocionProducto.toString() ?? '0');
    }

    final pfinal = precioFarmaFinal - (precioFarmaFinal * porcentajeDescuentoPromo)/100;
    final pvpReal = (precioFarma * cantidad).toString();
    final totalProductos = precioFarmaFinal * cantidad;
    final descuento = (bonificacion + totalProductos) * (porcentajeDescuentoPromo / 100);
    final subtotal = (bonificacion + totalProductos) - descuento;
    final impuesto = subtotal * (double.parse(producto.impuestos[0].valorImpuesto.toString() ?? '0') / 100);
    final total = subtotal + impuesto;

    final productOrder = ProductOrder(
      pvpr: pvpReal,
      codigo: producto.codigoFranquicia,
      producto: producto.nombre,
      cantidadCaja: cantidad.toString(),
      bonificacionCaja: (bonificacion / precioFarmaFinal).toString(),
      precioCaja: precioFarmaFinal.toString(),
      precioFinal: (pfinal).toString(),
      desc: porcentajeDescuentoPromo.toString(),
      descVal: descuento.toString(),
      impuestos: impuesto.toString(),
      subtotal: subtotal.toString(),
      total: total.toString(),
      costo: producto.preciosAgencias.isNotEmpty ? producto.preciosAgencias[0].costoCaja ?? '' : '',
      utilidad: producto.preciosAgencias.isNotEmpty ? producto.preciosAgencias[0].utilidad ?? '' : '',
      div: cantidadDivisible.toString(),
    );

    return productOrder;
  }


  double _parsePrice(dynamic value) {
    if (value is String) {
      return double.tryParse(value) ?? 0.0;
    } else if (value is double || value is int) {
      return value.toDouble();
    } else {
      return 0.0;
    }
  }
