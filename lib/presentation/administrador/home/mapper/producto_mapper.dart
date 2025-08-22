// import '../models/producto_api_model.dart';
// import '../models/producto_api_response.dart';

// class ProductoMapper {
//   static ProductoApiModel fromDatum(Datum datum) {
//     return ProductoApiModel(
//       uid: '',
//       cantidadDivisible: datum.cantidadDivisible,
//       idProducto: datum.idProducto.toString(),
//       codigoFranquicia: datum.codigoFranquicia ?? '',
//       nombre: datum.nombre,
//       observacion: datum.observacion ?? '',
//       tipoProducto:
//           datum.productType.descripcion.name, // Maneja enums correctamente
//       preciosAgencias: datum.productsPricesAgencies
//           .map((e) => ProductPriceAgency(
//               idPrecio: e.idProductoPrecioAgencia.toString(),
//               idProducto: datum.idProducto.toString(),
//               idAgencia: e.idAgencia.toString(),
//               costoUnitario: e.costoUnitario,
//               precio: e.precio,
//               pvp: e.pvp,
//               costoCaja: e.costoCaja,
//               precioFarma: e.precioFarma,
//               utilidad: e.utilidad))
//           .first,
//       stockAgencias: datum.productsStocksAgencies
//           .map((e) => ProductStockAgency(
//                 idStock: e.idProductoStockAgencia.toString(),
//                 idProducto: datum.idProducto.toString(),
//                 idAgencia: e.idAgencia.toString(),
//                 stockDisponible: e.stockDisponible,
//               ))
//           .first,
//       impuestos: datum.productsTaxes
//           .map((e) => ProductTax(
//                 idImpuestoProducto: e.idProductoImpuesto.toString(),
//                 idImpuesto: e.idImpuesto.toString(),
//                 aplicaCompra: e.aplicaCompra,
//                 aplicaVenta: e.aplicaVenta,
//                 nombreImpuesto: e.tax.nombre,
//                 valorImpuesto: e.tax.valor,
//                 sriCodigo: e.tax.sriCodigo,
//               ))
//           .first,
//     );
//   }
// }
