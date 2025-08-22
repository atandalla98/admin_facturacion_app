import 'package:json_annotation/json_annotation.dart';
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';

part 'producto_api_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ProductoApiModel {
  @JsonKey(includeToJson: false)
  final String? uid;
  final int idProducto;
  final String codigoFranquicia;
  final String nombre;
  final String observacion;
  final int cantidadDivisible;
  final ProductPriceAgency preciosAgencias;
  final ProductStockAgency stockAgencias;
  final ProductTax impuestos;
  final String tipoProducto;
  final String estadoProducto;

  ProductoApiModel(
      {this.uid,
      required this.idProducto,
      required this.codigoFranquicia,
      required this.nombre,
      required this.observacion,
      required this.preciosAgencias,
      required this.stockAgencias,
      required this.impuestos,
      required this.tipoProducto,
      required this.cantidadDivisible,
      required this.estadoProducto});

  factory ProductoApiModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
    _,
  ) {
    final data = snapshot.data()!;
    return ProductoApiModel.fromJson({
      ...data,
      'uid': snapshot.id,
    });
  }

  // factory ProductoApiModel.fromJson(Map<String, dynamic> json) =>
  //     _$ProductoApiModelFromJson(json);

factory ProductoApiModel.fromJson(Map<String, dynamic> json) {
  return ProductoApiModel(
    
    idProducto: json['idProducto'] as int,
    codigoFranquicia: json['codigoFranquicia'] as String,
    nombre: json['nombre'] as String,
    observacion: json['observacion'] as String,
    cantidadDivisible: json['cantidadDivisible'] as int,
    estadoProducto: json['estadoProducto'] as String,
    // ✅ Convertimos a Map<String, dynamic> si viene en un formato incorrecto
    preciosAgencias: json['preciosAgencias'] != null
        ? ProductPriceAgency.fromJson(
            Map<String, dynamic>.from(json['preciosAgencias'] as Map))
        : throw Exception("preciosAgencias es null"),
    stockAgencias: json['stockAgencias'] != null
        ? ProductStockAgency.fromJson(
            Map<String, dynamic>.from(json['stockAgencias'] as Map))
        : throw Exception("stockAgencias es null"),
    impuestos: json['impuestos'] != null
        ? ProductTax.fromJson(
            Map<String, dynamic>.from(json['impuestos'] as Map))
        : throw Exception("impuestos es null"),

    tipoProducto: json['tipoProducto'] as String,
  );
}


  Map<String, dynamic> toJson() => _$ProductoApiModelToJson(this);

  static List<ProductoApiModel> fromJsonArray(List objects) {
    return objects.map((object) => ProductoApiModel.fromJson(object)).toList()
      ..sort();
  }
}

@JsonSerializable()
class ProductPriceAgency {
  final int idAgencia;
  final int idProducto;
  final String precio;
  final String pvp;

  ProductPriceAgency({
    required this.idAgencia,
    required this.idProducto,
    required this.precio,
    required this.pvp,
  });

  factory ProductPriceAgency.fromJson(Map<String, dynamic> json) =>
      _$ProductPriceAgencyFromJson(json);

  Map<String, dynamic> toJson() => _$ProductPriceAgencyToJson(this);

  static List<ProductPriceAgency> fromJsonArray(List<dynamic> jsonList) {
    return jsonList.map((json) => ProductPriceAgency.fromJson(json)).toList();
  }
}

@JsonSerializable()
class ProductStockAgency {
  final int idAgencia;
  final int idProducto;
  final int stockDisponible;

  ProductStockAgency({
    required this.idProducto,
    required this.idAgencia,
    required this.stockDisponible,
  });

  factory ProductStockAgency.fromJson(Map<String, dynamic> json) =>
      _$ProductStockAgencyFromJson(json);

  Map<String, dynamic> toJson() => _$ProductStockAgencyToJson(this);

  static List<ProductStockAgency> fromJsonArray(List<dynamic> jsonList) {
    return jsonList.map((json) => ProductStockAgency.fromJson(json)).toList();
  }
}

@JsonSerializable()
class ProductTax {
  final int idImpuesto;
  final String aplicaCompra;
  final String aplicaVenta;
  final String nombreImpuesto;
  final String sriCodigo;
  final String valorImpuesto;

  ProductTax({
    required this.idImpuesto,
    required this.aplicaCompra,
    required this.aplicaVenta,
    required this.nombreImpuesto,
    required this.valorImpuesto,
    required this.sriCodigo,
  });

  factory ProductTax.fromJson(Map<String, dynamic> json) =>
      _$ProductTaxFromJson(json);

  Map<String, dynamic> toJson() => _$ProductTaxToJson(this);

  static List<ProductTax> fromJsonArray(List<dynamic> jsonList) {
    return jsonList.map((json) => ProductTax.fromJson(json)).toList();
  }
}

/// **Conversor para `Timestamp` de Firestore**
class TimestampConverter {
  static DateTime fromJson(Timestamp timestamp) => timestamp.toDate();
  static Timestamp toJson(DateTime date) => Timestamp.fromDate(date);
}

// class ProductoInfoApi {
//   final String idProducto;
//   final String codigoFranquicia;
//   final String nombre;
//   final String observacion;
//   final List<ProductPriceAgency> preciosAgencias;
//   final List<ProductStockAgency> stockAgencias;
//   final List<ProductTax> impuestos;
//   final String tipoProducto;

//   ProductoInfoApi({
//     required this.idProducto,
//     required this.codigoFranquicia,
//     required this.nombre,
//     required this.observacion,
//     required this.preciosAgencias,
//     required this.stockAgencias,
//     required this.impuestos,
//     required this.tipoProducto,
//   });

//   /// **✅ Mantener la estructura original del JSON**
//   Map<String, dynamic> toJson() => {
//         "id_producto": idProducto,
//         "codigo_franquicia": codigoFranquicia,
//         "nombre": nombre,
//         "observacion": observacion,
//         "products_prices_agencies":
//             preciosAgencias.map((e) => e.toJson()).toList(),
//         "products_stocks_agencies":
//             stockAgencias.map((e) => e.toJson()).toList(),
//         "products_taxes": impuestos.map((e) => e.toJson()).toList(),
//       };

// /// **🔹 Convertir desde JSON**
//   factory ProductoInfoApi.fromJson(Map<String, dynamic> json) {
//     return ProductoInfoApi(
//       idProducto: json['id_producto']?.toString() ?? '',
//       codigoFranquicia: json['codigo_franquicia']?.toString() ?? '',
//       nombre: json['nombre']?.toString() ?? '',
//       observacion: json['observacion']?.toString() ?? '',
//       tipoProducto: json['tipo_producto']?.toString() ?? '',

//  preciosAgencias: (json['products_prices_agencies'] as List<dynamic>?)
//               ?.where((e) => e != null) // 🔹 Evitar `null`
//               .map((e) => ProductPriceAgency.fromJson(Map<String, dynamic>.from(e)))
//               .toList() ??
//           [],

//       stockAgencias: (json['products_stocks_agencies'] as List<dynamic>?)
//               ?.where((e) => e != null) // 🔹 Evitar `null`
//               .map((e) => ProductStockAgency.fromJson(Map<String, dynamic>.from(e)))
//               .toList() ??
//           [],

//       impuestos: (json['products_taxes'] as List<dynamic>?)
//               ?.where((e) => e != null) // 🔹 Evitar `null`
//               .map((e) => ProductTax.fromJson(Map<String, dynamic>.from(e)))
//               .toList() ??
//           [],
//     );
//   }


//    /// **🔹 Convertir desde un `Map<String, dynamic>` sin estructura anidada**
//   factory ProductoInfoApi.fromDataModel(Map<String, dynamic> data) {
//     return ProductoInfoApi(
//       idProducto: data['idProducto']?.toString() ?? '',
//       codigoFranquicia: data['codigoFranquicia']?.toString() ?? '',
//       nombre: data['nombre']?.toString() ?? '',
//       observacion: data['observacion']?.toString() ?? '',
//       tipoProducto: data['tipoProducto']?.toString() ?? '',

//       preciosAgencias: (data['preciosAgencias'] as List<dynamic>? ?? [])
//           .map((e) => ProductPriceAgency.fromJson(e as Map<String, dynamic>))
//           .toList(),

//       stockAgencias: (data['stockAgencias'] as List<dynamic>? ?? [])
//           .map((e) => ProductStockAgency.fromJson(e as Map<String, dynamic>))
//           .toList(),

//       impuestos: (data['impuestos'] as List<dynamic>? ?? [])
//           .map((e) => ProductTax.fromJson(e as Map<String, dynamic>))
//           .toList(),
//     );
//   }


//   /// **✅ Convertir un String JSON en un objeto `ProductoInfoApi`**
//   static ProductoInfoApi? fromSharedPreferences(String? jsonString) {
//     if (jsonString == null) return null;
//     return ProductoInfoApi.fromJson(jsonDecode(jsonString));
//   }

//   /// **✅ Convertir el objeto a JSON String para `SharedPreferences`**
//   String toSharedPreferences() => jsonEncode(toJson());
// }

// /// **Modelo para Precios por Agencia**
// class ProductPriceAgency {
//   final String idPrecio;
//   final String idProducto;
//   final String idAgencia;
//   final String costoUnitario;
//   final String precio;
//   final String pvp;

//   ProductPriceAgency({
//     required this.idPrecio,
//     required this.idProducto,
//     required this.idAgencia,
//     required this.costoUnitario,
//     required this.precio,
//     required this.pvp,
//   });

//   factory ProductPriceAgency.fromJson(Map<String, dynamic> json) {
//     return ProductPriceAgency(
//       idPrecio: json['id_producto_precio_agencia']?.toString() ?? '0',
//       idProducto: json['id_producto']?.toString() ?? '0',
//       idAgencia: json['id_agencia']?.toString() ?? '0',
//       costoUnitario: json['costo_unitario']?.toString() ?? '0.0',
//       precio: json['precio']?.toString() ?? '0.0',
//       pvp: json['pvp']?.toString() ?? '0.0',
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         "id_producto_precio_agencia": idPrecio,
//         "id_producto": idProducto,
//         "id_agencia": idAgencia,
//         "costo_unitario": costoUnitario,
//         "precio": precio,
//         "pvp": pvp,
//       };
// }

// /// **Modelo para Stock por Agencia**
// class ProductStockAgency {
//   final String idStock;
//   final String idProducto;
//   final String idAgencia;
//   final String stockDisponible;

//   ProductStockAgency({
//     required this.idStock,
//     required this.idProducto,
//     required this.idAgencia,
//     required this.stockDisponible,
//   });

//   factory ProductStockAgency.fromJson(Map<String, dynamic> json) {
//     return ProductStockAgency(
//       idStock: json['id_producto_stock_agencia']?.toString() ?? '0',
//       idProducto: json['id_producto']?.toString() ?? '0',
//       idAgencia: json['id_agencia']?.toString() ?? '0',
//       stockDisponible: json['stock_disponible']?.toString() ?? '0',
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         "id_producto_stock_agencia": idStock,
//         "id_producto": idProducto,
//         "id_agencia": idAgencia,
//         "stock_disponible": stockDisponible,
//       };
// }

// /// **Modelo para Impuestos del Producto**
// class ProductTax {
//   final String idImpuestoProducto;
//   final String idImpuesto;
//   final String aplicaCompra;
//   final String aplicaVenta;
//   final String nombreImpuesto;
//   final String valorImpuesto;
//   final String sriCodigo;

//   ProductTax({
//     required this.idImpuestoProducto,
//     required this.idImpuesto,
//     required this.aplicaCompra,
//     required this.aplicaVenta,
//     required this.nombreImpuesto,
//     required this.valorImpuesto,
//     required this.sriCodigo,
//   });

//   factory ProductTax.fromJson(Map<String, dynamic> json) {
//     return ProductTax(
//       idImpuestoProducto: json['id_producto_impuesto']?.toString() ?? '0',
//       idImpuesto: json['id_impuesto']?.toString() ?? '0',
//       aplicaCompra: json['aplica_compra']?.toString() ?? 'false',
//       aplicaVenta: json['aplica_venta']?.toString() ?? 'false',
//       nombreImpuesto: json['tax']?['nombre']?.toString() ?? 'Desconocido',
//       valorImpuesto: json['tax']?['valor']?.toString() ?? '0.0',
//       sriCodigo: json['tax']?['sri_codigo']?.toString() ?? 'N/A',
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         "id_producto_impuesto": idImpuestoProducto,
//         "id_impuesto": idImpuesto,
//         "aplica_compra": aplicaCompra,
//         "aplica_venta": aplicaVenta,
//         "nombre_impuesto": nombreImpuesto,
//         "valor_impuesto": valorImpuesto,
//         "sri_codigo": sriCodigo,
//       };
// }
