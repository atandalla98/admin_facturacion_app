// To parse this JSON data, do
//
//     final productosApiResponse = productosApiResponseFromJson(jsonString);

import 'dart:convert';

ProductosApiResponse productosApiResponseFromJson(String str) => ProductosApiResponse.fromJson(json.decode(str));

String productosApiResponseToJson(ProductosApiResponse data) => json.encode(data.toJson());

class ProductosApiResponse {
    List<Datum> data;
    String status;
    String message;

    ProductosApiResponse({
        required this.data,
        required this.status,
        required this.message,
    });

    ProductosApiResponse copyWith({
        List<Datum>? data,
        String? status,
        String? message,
    }) => 
        ProductosApiResponse(
            data: data ?? this.data,
            status: status ?? this.status,
            message: message ?? this.message,
        );

    factory ProductosApiResponse.fromJson(Map<String, dynamic> json) => ProductosApiResponse(
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
        status: json["status"],
        message: json["message"],
    );

    Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
        "status": status,
        "message": message,
    };
}

class Datum {
    int idProducto;
    String? idSubnivelProducto;
    int idLaboratorio;
    String? codigoFranquicia;
    String nombre;
    int idTipoProducto;
    dynamic idTipoUnidad;
    String? fechaDesde;
    String? fechaHasta;
    int costoReferencia;
    int precioReferencia;
    int divisibleReferencia;
    String cantidadDivisible;
    CadenaFrio cadenaFrio;
    String registroSanitario;
    CadenaFrio psicotropico;
    String observacion;
    Estado estado;
    ProductSublevel? productSublevel;
    ProductLaboratory? productLaboratory;
    ProductType productType;
    List<ProductsTax> productsTaxes;
    List<dynamic> productsDiscountsAgencies;
    List<ProductsPricesAgency> productsPricesAgencies;
    List<ProductsStocksAgency> productsStocksAgencies;
    List<ProductsCode> productsCodes;
    List<CombosDetail> combosDetails;
    List<ProductsExpirationsAgency> productsExpirationsAgencies;
    List<Kardex> kardex;
    List<CompaniesProduct> companiesProducts;
    List<dynamic> relatedHeaders;
    List<ProductsHangersTray> productsHangersTrays;
    List<ProvidersProduct> providersProducts;
    List<ReplicatedAgenciesProduct> replicatedAgenciesProducts;
    dynamic unitType;

    Datum({
        required this.idProducto,
        required this.idSubnivelProducto,
        required this.idLaboratorio,
        required this.codigoFranquicia,
        required this.nombre,
        required this.idTipoProducto,
        required this.idTipoUnidad,
        required this.fechaDesde,
        required this.fechaHasta,
        required this.costoReferencia,
        required this.precioReferencia,
        required this.divisibleReferencia,
        required this.cantidadDivisible,
        required this.cadenaFrio,
        required this.registroSanitario,
        required this.psicotropico,
        required this.observacion,
        required this.estado,
        required this.productSublevel,
        required this.productLaboratory,
        required this.productType,
        required this.productsTaxes,
        required this.productsDiscountsAgencies,
        required this.productsPricesAgencies,
        required this.productsStocksAgencies,
        required this.productsCodes,
        required this.combosDetails,
        required this.productsExpirationsAgencies,
        required this.kardex,
        required this.companiesProducts,
        required this.relatedHeaders,
        required this.productsHangersTrays,
        required this.providersProducts,
        required this.replicatedAgenciesProducts,
        required this.unitType,
    });

    Datum copyWith({
        int? idProducto,
        String? idSubnivelProducto,
        int? idLaboratorio,
        String? codigoFranquicia,
        String? nombre,
        int? idTipoProducto,
        dynamic idTipoUnidad,
        String? fechaDesde,
        String? fechaHasta,
        int? costoReferencia,
        int? precioReferencia,
        int? divisibleReferencia,
        String? cantidadDivisible,
        CadenaFrio? cadenaFrio,
        String? registroSanitario,
        CadenaFrio? psicotropico,
        String? observacion,
        Estado? estado,
        ProductSublevel? productSublevel,
        ProductLaboratory? productLaboratory,
        ProductType? productType,
        List<ProductsTax>? productsTaxes,
        List<dynamic>? productsDiscountsAgencies,
        List<ProductsPricesAgency>? productsPricesAgencies,
        List<ProductsStocksAgency>? productsStocksAgencies,
        List<ProductsCode>? productsCodes,
        List<CombosDetail>? combosDetails,
        List<ProductsExpirationsAgency>? productsExpirationsAgencies,
        List<Kardex>? kardex,
        List<CompaniesProduct>? companiesProducts,
        List<dynamic>? relatedHeaders,
        List<ProductsHangersTray>? productsHangersTrays,
        List<ProvidersProduct>? providersProducts,
        List<ReplicatedAgenciesProduct>? replicatedAgenciesProducts,
        dynamic unitType,
    }) => 
        Datum(
            idProducto: idProducto ?? this.idProducto,
            idSubnivelProducto: idSubnivelProducto ?? this.idSubnivelProducto,
            idLaboratorio: idLaboratorio ?? this.idLaboratorio,
            codigoFranquicia: codigoFranquicia ?? this.codigoFranquicia,
            nombre: nombre ?? this.nombre,
            idTipoProducto: idTipoProducto ?? this.idTipoProducto,
            idTipoUnidad: idTipoUnidad ?? this.idTipoUnidad,
            fechaDesde: fechaDesde ?? this.fechaDesde,
            fechaHasta: fechaHasta ?? this.fechaHasta,
            costoReferencia: costoReferencia ?? this.costoReferencia,
            precioReferencia: precioReferencia ?? this.precioReferencia,
            divisibleReferencia: divisibleReferencia ?? this.divisibleReferencia,
            cantidadDivisible: cantidadDivisible ?? this.cantidadDivisible,
            cadenaFrio: cadenaFrio ?? this.cadenaFrio,
            registroSanitario: registroSanitario ?? this.registroSanitario,
            psicotropico: psicotropico ?? this.psicotropico,
            observacion: observacion ?? this.observacion,
            estado: estado ?? this.estado,
            productSublevel: productSublevel ?? this.productSublevel,
            productLaboratory: productLaboratory ?? this.productLaboratory,
            productType: productType ?? this.productType,
            productsTaxes: productsTaxes ?? this.productsTaxes,
            productsDiscountsAgencies: productsDiscountsAgencies ?? this.productsDiscountsAgencies,
            productsPricesAgencies: productsPricesAgencies ?? this.productsPricesAgencies,
            productsStocksAgencies: productsStocksAgencies ?? this.productsStocksAgencies,
            productsCodes: productsCodes ?? this.productsCodes,
            combosDetails: combosDetails ?? this.combosDetails,
            productsExpirationsAgencies: productsExpirationsAgencies ?? this.productsExpirationsAgencies,
            kardex: kardex ?? this.kardex,
            companiesProducts: companiesProducts ?? this.companiesProducts,
            relatedHeaders: relatedHeaders ?? this.relatedHeaders,
            productsHangersTrays: productsHangersTrays ?? this.productsHangersTrays,
            providersProducts: providersProducts ?? this.providersProducts,
            replicatedAgenciesProducts: replicatedAgenciesProducts ?? this.replicatedAgenciesProducts,
            unitType: unitType ?? this.unitType,
        );

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        idProducto: json["id_producto"],
        idSubnivelProducto: json["id_subnivel_producto"],
        idLaboratorio: json["id_laboratorio"],
        codigoFranquicia: json["codigo_franquicia"],
        nombre: json["nombre"],
        idTipoProducto: json["id_tipo_producto"],
        idTipoUnidad: json["id_tipo_unidad"],
        fechaDesde: json["fecha_desde"],
        fechaHasta: json["fecha_hasta"],
        costoReferencia: json["costo_referencia"],
        precioReferencia: json["precio_referencia"],
        divisibleReferencia: json["divisible_referencia"],
        cantidadDivisible: json["cantidad_divisible"],
        cadenaFrio: cadenaFrioValues.map[json["cadena_frio"]] ?? CadenaFrio.N,
        registroSanitario: json["registro_sanitario"],
        psicotropico: cadenaFrioValues.map[json["psicotropico"]] ?? CadenaFrio.N,
        observacion: json["observacion"],
        estado: estadoValues.map[json["estado"]]!,
        productSublevel: json["product_sublevel"] == null ? null : ProductSublevel.fromJson(json["product_sublevel"]),
        productLaboratory: json["product_laboratory"] == null ? null : ProductLaboratory.fromJson(json["product_laboratory"]),
        productType: ProductType.fromJson(json["product_type"]),
        productsTaxes: List<ProductsTax>.from(json["products_taxes"].map((x) => ProductsTax.fromJson(x))),
        productsDiscountsAgencies: List<dynamic>.from(json["products_discounts_agencies"].map((x) => x)),
        productsPricesAgencies: List<ProductsPricesAgency>.from(json["products_prices_agencies"].map((x) => ProductsPricesAgency.fromJson(x))),
        productsStocksAgencies: List<ProductsStocksAgency>.from(json["products_stocks_agencies"].map((x) => ProductsStocksAgency.fromJson(x))),
        productsCodes: List<ProductsCode>.from(json["products_codes"].map((x) => ProductsCode.fromJson(x))),
        combosDetails: List<CombosDetail>.from(json["combos_details"].map((x) => CombosDetail.fromJson(x))),
        productsExpirationsAgencies: List<ProductsExpirationsAgency>.from(json["products_expirations_agencies"].map((x) => ProductsExpirationsAgency.fromJson(x))),
        kardex: List<Kardex>.from(json["kardex"].map((x) => Kardex.fromJson(x))),
        companiesProducts: List<CompaniesProduct>.from(json["companies_products"].map((x) => CompaniesProduct.fromJson(x))),
        relatedHeaders: List<dynamic>.from(json["related_headers"].map((x) => x)),
        productsHangersTrays: List<ProductsHangersTray>.from(json["products_hangers_trays"].map((x) => ProductsHangersTray.fromJson(x))),
        providersProducts: List<ProvidersProduct>.from(json["providers_products"].map((x) => ProvidersProduct.fromJson(x))),
        replicatedAgenciesProducts: List<ReplicatedAgenciesProduct>.from(json["replicated_agencies_products"].map((x) => ReplicatedAgenciesProduct.fromJson(x))),
        unitType: json["unit_type"],
    );

    Map<String, dynamic> toJson() => {
        "id_producto": idProducto,
        "id_subnivel_producto": idSubnivelProducto,
        "id_laboratorio": idLaboratorio,
        "codigo_franquicia": codigoFranquicia,
        "nombre": nombre,
        "id_tipo_producto": idTipoProducto,
        "id_tipo_unidad": idTipoUnidad,
        "fecha_desde": fechaDesde,
        "fecha_hasta": fechaHasta,
        "costo_referencia": costoReferencia,
        "precio_referencia": precioReferencia,
        "divisible_referencia": divisibleReferencia,
        "cantidad_divisible": cantidadDivisible,
        "cadena_frio": cadenaFrioValues.reverse[cadenaFrio],
        "registro_sanitario": registroSanitario,
        "psicotropico": cadenaFrioValues.reverse[psicotropico],
        "observacion": observacion,
        "estado": estadoValues.reverse[estado],
        "product_sublevel": productSublevel?.toJson(),
        "product_laboratory": productLaboratory?.toJson(),
        "product_type": productType.toJson(),
        "products_taxes": List<dynamic>.from(productsTaxes.map((x) => x.toJson())),
        "products_discounts_agencies": List<dynamic>.from(productsDiscountsAgencies.map((x) => x)),
        "products_prices_agencies": List<dynamic>.from(productsPricesAgencies.map((x) => x.toJson())),
        "products_stocks_agencies": List<dynamic>.from(productsStocksAgencies.map((x) => x.toJson())),
        "products_codes": List<dynamic>.from(productsCodes.map((x) => x.toJson())),
        "combos_details": List<dynamic>.from(combosDetails.map((x) => x.toJson())),
        "products_expirations_agencies": List<dynamic>.from(productsExpirationsAgencies.map((x) => x.toJson())),
        "kardex": List<dynamic>.from(kardex.map((x) => x.toJson())),
        "companies_products": List<dynamic>.from(companiesProducts.map((x) => x.toJson())),
        "related_headers": List<dynamic>.from(relatedHeaders.map((x) => x)),
        "products_hangers_trays": List<dynamic>.from(productsHangersTrays.map((x) => x.toJson())),
        "providers_products": List<dynamic>.from(providersProducts.map((x) => x.toJson())),
        "replicated_agencies_products": List<dynamic>.from(replicatedAgenciesProducts.map((x) => x.toJson())),
        "unit_type": unitType,
    };
}

enum CadenaFrio {
    N
}

final cadenaFrioValues = EnumValues({
    "N": CadenaFrio.N
});

class CombosDetail {
    int idDetalleCombo;
    int idCabeceraCombo;
    int idProducto;
    int cantidad;
    String costo;
    String totalCosto;
    String precio;
    String totalPrecio;
    Estado estado;
    String valorIva;
    String totalPvp;
    String porcentajeDescuento;
    String valorDescuento;
    int orden;
    String totalPvpAnterior;
    String pvpAnterior;
    String precioAnterior;
    String cantidadDivisible;
    Product product;

    CombosDetail({
        required this.idDetalleCombo,
        required this.idCabeceraCombo,
        required this.idProducto,
        required this.cantidad,
        required this.costo,
        required this.totalCosto,
        required this.precio,
        required this.totalPrecio,
        required this.estado,
        required this.valorIva,
        required this.totalPvp,
        required this.porcentajeDescuento,
        required this.valorDescuento,
        required this.orden,
        required this.totalPvpAnterior,
        required this.pvpAnterior,
        required this.precioAnterior,
        required this.cantidadDivisible,
        required this.product,
    });

    CombosDetail copyWith({
        int? idDetalleCombo,
        int? idCabeceraCombo,
        int? idProducto,
        int? cantidad,
        String? costo,
        String? totalCosto,
        String? precio,
        String? totalPrecio,
        Estado? estado,
        String? valorIva,
        String? totalPvp,
        String? porcentajeDescuento,
        String? valorDescuento,
        int? orden,
        String? totalPvpAnterior,
        String? pvpAnterior,
        String? precioAnterior,
        String? cantidadDivisible,
        Product? product,
    }) => 
        CombosDetail(
            idDetalleCombo: idDetalleCombo ?? this.idDetalleCombo,
            idCabeceraCombo: idCabeceraCombo ?? this.idCabeceraCombo,
            idProducto: idProducto ?? this.idProducto,
            cantidad: cantidad ?? this.cantidad,
            costo: costo ?? this.costo,
            totalCosto: totalCosto ?? this.totalCosto,
            precio: precio ?? this.precio,
            totalPrecio: totalPrecio ?? this.totalPrecio,
            estado: estado ?? this.estado,
            valorIva: valorIva ?? this.valorIva,
            totalPvp: totalPvp ?? this.totalPvp,
            porcentajeDescuento: porcentajeDescuento ?? this.porcentajeDescuento,
            valorDescuento: valorDescuento ?? this.valorDescuento,
            orden: orden ?? this.orden,
            totalPvpAnterior: totalPvpAnterior ?? this.totalPvpAnterior,
            pvpAnterior: pvpAnterior ?? this.pvpAnterior,
            precioAnterior: precioAnterior ?? this.precioAnterior,
            cantidadDivisible: cantidadDivisible ?? this.cantidadDivisible,
            product: product ?? this.product,
        );

    factory CombosDetail.fromJson(Map<String, dynamic> json) => CombosDetail(
        idDetalleCombo: json["id_detalle_combo"],
        idCabeceraCombo: json["id_cabecera_combo"],
        idProducto: json["id_producto"],
        cantidad: json["cantidad"],
        costo: json["costo"],
        totalCosto: json["total_costo"],
        precio: json["precio"],
        totalPrecio: json["total_precio"],
        estado: estadoValues.map[json["estado"]]!,
        valorIva: json["valor_iva"],
        totalPvp: json["total_pvp"],
        porcentajeDescuento: json["porcentaje_descuento"],
        valorDescuento: json["valor_descuento"],
        orden: json["orden"],
        totalPvpAnterior: json["total_pvp_anterior"],
        pvpAnterior: json["pvp_anterior"],
        precioAnterior: json["precio_anterior"],
        cantidadDivisible: json["cantidad_divisible"],
        product: Product.fromJson(json["product"]),
    );

    Map<String, dynamic> toJson() => {
        "id_detalle_combo": idDetalleCombo,
        "id_cabecera_combo": idCabeceraCombo,
        "id_producto": idProducto,
        "cantidad": cantidad,
        "costo": costo,
        "total_costo": totalCosto,
        "precio": precio,
        "total_precio": totalPrecio,
        "estado": estadoValues.reverse[estado],
        "valor_iva": valorIva,
        "total_pvp": totalPvp,
        "porcentaje_descuento": porcentajeDescuento,
        "valor_descuento": valorDescuento,
        "orden": orden,
        "total_pvp_anterior": totalPvpAnterior,
        "pvp_anterior": pvpAnterior,
        "precio_anterior": precioAnterior,
        "cantidad_divisible": cantidadDivisible,
        "product": product.toJson(),
    };
}

enum Estado {
    A,
    I
}

final estadoValues = EnumValues({
    "A": Estado.A,
    "I": Estado.I
});

class Product {
    int idProducto;
    int idLaboratorio;
    dynamic idSubnivelProducto;
    int idTipoProducto;
    int idClaseProducto;
    dynamic idCabeceraAreaFiscal;
    String codigoFranquicia;
    String nombre;
    int costoReferencia;
    int precioReferencia;
    int divisibleReferencia;
    String registroSanitario;
    String observacion;
    dynamic fechaDesde;
    dynamic fechaHasta;
    Estado estado;
    CadenaFrio psicotropico;
    dynamic imagen;
    String tomarInventario;
    CadenaFrio cadenaFrio;
    dynamic idMarcaProducto;
    String nombreWeb;
    String descripcionWeb;
    String comboPublicado;
    String tipoCombo;
    String codigoPrincipal;
    dynamic idTipoUnidad;
    List<ProductsCode> productsCodes;

    Product({
        required this.idProducto,
        required this.idLaboratorio,
        required this.idSubnivelProducto,
        required this.idTipoProducto,
        required this.idClaseProducto,
        required this.idCabeceraAreaFiscal,
        required this.codigoFranquicia,
        required this.nombre,
        required this.costoReferencia,
        required this.precioReferencia,
        required this.divisibleReferencia,
        required this.registroSanitario,
        required this.observacion,
        required this.fechaDesde,
        required this.fechaHasta,
        required this.estado,
        required this.psicotropico,
        required this.imagen,
        required this.tomarInventario,
        required this.cadenaFrio,
        required this.idMarcaProducto,
        required this.nombreWeb,
        required this.descripcionWeb,
        required this.comboPublicado,
        required this.tipoCombo,
        required this.codigoPrincipal,
        required this.idTipoUnidad,
        required this.productsCodes,
    });

    Product copyWith({
        int? idProducto,
        int? idLaboratorio,
        dynamic idSubnivelProducto,
        int? idTipoProducto,
        int? idClaseProducto,
        dynamic idCabeceraAreaFiscal,
        String? codigoFranquicia,
        String? nombre,
        int? costoReferencia,
        int? precioReferencia,
        int? divisibleReferencia,
        String? registroSanitario,
        String? observacion,
        dynamic fechaDesde,
        dynamic fechaHasta,
        Estado? estado,
        CadenaFrio? psicotropico,
        dynamic imagen,
        String? tomarInventario,
        CadenaFrio? cadenaFrio,
        dynamic idMarcaProducto,
        String? nombreWeb,
        String? descripcionWeb,
        String? comboPublicado,
        String? tipoCombo,
        String? codigoPrincipal,
        dynamic idTipoUnidad,
        List<ProductsCode>? productsCodes,
    }) => 
        Product(
            idProducto: idProducto ?? this.idProducto,
            idLaboratorio: idLaboratorio ?? this.idLaboratorio,
            idSubnivelProducto: idSubnivelProducto ?? this.idSubnivelProducto,
            idTipoProducto: idTipoProducto ?? this.idTipoProducto,
            idClaseProducto: idClaseProducto ?? this.idClaseProducto,
            idCabeceraAreaFiscal: idCabeceraAreaFiscal ?? this.idCabeceraAreaFiscal,
            codigoFranquicia: codigoFranquicia ?? this.codigoFranquicia,
            nombre: nombre ?? this.nombre,
            costoReferencia: costoReferencia ?? this.costoReferencia,
            precioReferencia: precioReferencia ?? this.precioReferencia,
            divisibleReferencia: divisibleReferencia ?? this.divisibleReferencia,
            registroSanitario: registroSanitario ?? this.registroSanitario,
            observacion: observacion ?? this.observacion,
            fechaDesde: fechaDesde ?? this.fechaDesde,
            fechaHasta: fechaHasta ?? this.fechaHasta,
            estado: estado ?? this.estado,
            psicotropico: psicotropico ?? this.psicotropico,
            imagen: imagen ?? this.imagen,
            tomarInventario: tomarInventario ?? this.tomarInventario,
            cadenaFrio: cadenaFrio ?? this.cadenaFrio,
            idMarcaProducto: idMarcaProducto ?? this.idMarcaProducto,
            nombreWeb: nombreWeb ?? this.nombreWeb,
            descripcionWeb: descripcionWeb ?? this.descripcionWeb,
            comboPublicado: comboPublicado ?? this.comboPublicado,
            tipoCombo: tipoCombo ?? this.tipoCombo,
            codigoPrincipal: codigoPrincipal ?? this.codigoPrincipal,
            idTipoUnidad: idTipoUnidad ?? this.idTipoUnidad,
            productsCodes: productsCodes ?? this.productsCodes,
        );

    factory Product.fromJson(Map<String, dynamic> json) => Product(
        idProducto: json["id_producto"],
        idLaboratorio: json["id_laboratorio"],
        idSubnivelProducto: json["id_subnivel_producto"],
        idTipoProducto: json["id_tipo_producto"],
        idClaseProducto: json["id_clase_producto"],
        idCabeceraAreaFiscal: json["id_cabecera_area_fiscal"],
        codigoFranquicia: json["codigo_franquicia"],
        nombre: json["nombre"],
        costoReferencia: json["costo_referencia"],
        precioReferencia: json["precio_referencia"],
        divisibleReferencia: json["divisible_referencia"],
        registroSanitario: json["registro_sanitario"],
        observacion: json["observacion"],
        fechaDesde: json["fecha_desde"],
        fechaHasta: json["fecha_hasta"],
        estado: estadoValues.map[json["estado"]]!,
        psicotropico: cadenaFrioValues.map[json["psicotropico"]]!,
        imagen: json["imagen"],
        tomarInventario: json["tomar_inventario"],
        cadenaFrio: cadenaFrioValues.map[json["cadena_frio"]]!,
        idMarcaProducto: json["id_marca_producto"],
        nombreWeb: json["nombre_web"] ?? '',
        descripcionWeb: json["descripcion_web"] ?? '',
        comboPublicado: json["combo_publicado"],
        tipoCombo: json["tipo_combo"],
        codigoPrincipal: json["codigo_principal"],
        idTipoUnidad: json["id_tipo_unidad"],
        productsCodes: List<ProductsCode>.from(json["products_codes"].map((x) => ProductsCode.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id_producto": idProducto,
        "id_laboratorio": idLaboratorio,
        "id_subnivel_producto": idSubnivelProducto,
        "id_tipo_producto": idTipoProducto,
        "id_clase_producto": idClaseProducto,
        "id_cabecera_area_fiscal": idCabeceraAreaFiscal,
        "codigo_franquicia": codigoFranquicia,
        "nombre": nombre,
        "costo_referencia": costoReferencia,
        "precio_referencia": precioReferencia,
        "divisible_referencia": divisibleReferencia,
        "registro_sanitario": registroSanitario,
        "observacion": observacion,
        "fecha_desde": fechaDesde,
        "fecha_hasta": fechaHasta,
        "estado": estadoValues.reverse[estado],
        "psicotropico": cadenaFrioValues.reverse[psicotropico],
        "imagen": imagen,
        "tomar_inventario": tomarInventario,
        "cadena_frio": cadenaFrioValues.reverse[cadenaFrio],
        "id_marca_producto": idMarcaProducto,
        "nombre_web": nombreWeb,
        "descripcion_web": descripcionWeb,
        "combo_publicado": comboPublicado,
        "tipo_combo": tipoCombo,
        "codigo_principal": codigoPrincipal,
        "id_tipo_unidad": idTipoUnidad,
        "products_codes": List<dynamic>.from(productsCodes.map((x) => x.toJson())),
    };
}

class ProductsCode {
    int idProductoCodigo;
    int idProducto;
    String codigoPrincipal;
    int idAgencia;
    DateTime fechaCreacion;
    int usuarioCreacion;
    Estado estado;

    ProductsCode({
        required this.idProductoCodigo,
        required this.idProducto,
        required this.codigoPrincipal,
        required this.idAgencia,
        required this.fechaCreacion,
        required this.usuarioCreacion,
        required this.estado,
    });

    ProductsCode copyWith({
        int? idProductoCodigo,
        int? idProducto,
        String? codigoPrincipal,
        int? idAgencia,
        DateTime? fechaCreacion,
        int? usuarioCreacion,
        Estado? estado,
    }) => 
        ProductsCode(
            idProductoCodigo: idProductoCodigo ?? this.idProductoCodigo,
            idProducto: idProducto ?? this.idProducto,
            codigoPrincipal: codigoPrincipal ?? this.codigoPrincipal,
            idAgencia: idAgencia ?? this.idAgencia,
            fechaCreacion: fechaCreacion ?? this.fechaCreacion,
            usuarioCreacion: usuarioCreacion ?? this.usuarioCreacion,
            estado: estado ?? this.estado,
        );

    factory ProductsCode.fromJson(Map<String, dynamic> json) => ProductsCode(
        idProductoCodigo: json["id_producto_codigo"],
        idProducto: json["id_producto"],
        codigoPrincipal: json["codigo_principal"],
        idAgencia: json["id_agencia"],
        fechaCreacion: DateTime.parse(json["fecha_creacion"]),
        usuarioCreacion: json["usuario_creacion"],
        estado: estadoValues.map[json["estado"]]!,
    );

    Map<String, dynamic> toJson() => {
        "id_producto_codigo": idProductoCodigo,
        "id_producto": idProducto,
        "codigo_principal": codigoPrincipal,
        "id_agencia": idAgencia,
        "fecha_creacion": fechaCreacion.toIso8601String(),
        "usuario_creacion": usuarioCreacion,
        "estado": estadoValues.reverse[estado],
    };
}

class CompaniesProduct {
    int idProductoEmpresa;
    int idProducto;
    int cantidadDivisible;

    CompaniesProduct({
        required this.idProductoEmpresa,
        required this.idProducto,
        required this.cantidadDivisible,
    });

    CompaniesProduct copyWith({
        int? idProductoEmpresa,
        int? idProducto,
        int? cantidadDivisible,
    }) => 
        CompaniesProduct(
            idProductoEmpresa: idProductoEmpresa ?? this.idProductoEmpresa,
            idProducto: idProducto ?? this.idProducto,
            cantidadDivisible: cantidadDivisible ?? this.cantidadDivisible,
        );

    factory CompaniesProduct.fromJson(Map<String, dynamic> json) => CompaniesProduct(
        idProductoEmpresa: json["id_producto_empresa"],
        idProducto: json["id_producto"],
        cantidadDivisible: json["cantidad_divisible"],
    );

    Map<String, dynamic> toJson() => {
        "id_producto_empresa": idProductoEmpresa,
        "id_producto": idProducto,
        "cantidad_divisible": cantidadDivisible,
    };
}

class Kardex {
    String idKardex;
    int idAgencia;
    int idProducto;
    int idUsuario;
    int idTipoDocumento;
    String idDocumento;
    String detalle;
    int cantidadEntrada;
    int cantidadSalida;
    Estado tipo;
    String descripcion;
    String costo;
    String costoPonderado;
    String precio;
    String fecha;
    String usuarioCreacionPunto;
    Estado estado;
    CadenaFrio replica;
    String costoPonderadoAnterior;
    String cantidadDivisible;
    int idEmpresa;
    DocumentType documentType;
    User user;

    Kardex({
        required this.idKardex,
        required this.idAgencia,
        required this.idProducto,
        required this.idUsuario,
        required this.idTipoDocumento,
        required this.idDocumento,
        required this.detalle,
        required this.cantidadEntrada,
        required this.cantidadSalida,
        required this.tipo,
        required this.descripcion,
        required this.costo,
        required this.costoPonderado,
        required this.precio,
        required this.fecha,
        required this.usuarioCreacionPunto,
        required this.estado,
        required this.replica,
        required this.costoPonderadoAnterior,
        required this.cantidadDivisible,
        required this.idEmpresa,
        required this.documentType,
        required this.user,
    });

    Kardex copyWith({
        String? idKardex,
        int? idAgencia,
        int? idProducto,
        int? idUsuario,
        int? idTipoDocumento,
        String? idDocumento,
        String? detalle,
        int? cantidadEntrada,
        int? cantidadSalida,
        Estado? tipo,
        String? descripcion,
        String? costo,
        String? costoPonderado,
        String? precio,
        String? fecha,
        String? usuarioCreacionPunto,
        Estado? estado,
        CadenaFrio? replica,
        String? costoPonderadoAnterior,
        String? cantidadDivisible,
        int? idEmpresa,
        DocumentType? documentType,
        User? user,
    }) => 
        Kardex(
            idKardex: idKardex ?? this.idKardex,
            idAgencia: idAgencia ?? this.idAgencia,
            idProducto: idProducto ?? this.idProducto,
            idUsuario: idUsuario ?? this.idUsuario,
            idTipoDocumento: idTipoDocumento ?? this.idTipoDocumento,
            idDocumento: idDocumento ?? this.idDocumento,
            detalle: detalle ?? this.detalle,
            cantidadEntrada: cantidadEntrada ?? this.cantidadEntrada,
            cantidadSalida: cantidadSalida ?? this.cantidadSalida,
            tipo: tipo ?? this.tipo,
            descripcion: descripcion ?? this.descripcion,
            costo: costo ?? this.costo,
            costoPonderado: costoPonderado ?? this.costoPonderado,
            precio: precio ?? this.precio,
            fecha: fecha ?? this.fecha,
            usuarioCreacionPunto: usuarioCreacionPunto ?? this.usuarioCreacionPunto,
            estado: estado ?? this.estado,
            replica: replica ?? this.replica,
            costoPonderadoAnterior: costoPonderadoAnterior ?? this.costoPonderadoAnterior,
            cantidadDivisible: cantidadDivisible ?? this.cantidadDivisible,
            idEmpresa: idEmpresa ?? this.idEmpresa,
            documentType: documentType ?? this.documentType,
            user: user ?? this.user,
        );

    factory Kardex.fromJson(Map<String, dynamic> json) => Kardex(
        idKardex: json["id_kardex"],
        idAgencia: json["id_agencia"],
        idProducto: json["id_producto"],
        idUsuario: json["id_usuario"],
        idTipoDocumento: json["id_tipo_documento"],
        idDocumento: json["id_documento"],
        detalle: json["detalle"],
        cantidadEntrada: json["cantidad_entrada"],
        cantidadSalida: json["cantidad_salida"],
        tipo: estadoValues.map[json["tipo"]] ?? Estado.A,
        descripcion: json["descripcion"],
        costo: json["costo"],
        costoPonderado: json["costo_ponderado"],
        precio: json["precio"],
        fecha: json["fecha"],
        usuarioCreacionPunto: json["usuario_creacion_punto"],
        estado: estadoValues.map[json["estado"]] ?? Estado.A,
        replica: cadenaFrioValues.map[json["replica"]] ?? CadenaFrio.N,
        costoPonderadoAnterior: json["costo_ponderado_anterior"],
        cantidadDivisible: json["cantidad_divisible"],
        idEmpresa: json["id_empresa"],
        documentType: DocumentType.fromJson(json["document_type"]),
        user: User.fromJson(json["user"]),
    );

    Map<String, dynamic> toJson() => {
        "id_kardex": idKardex,
        "id_agencia": idAgencia,
        "id_producto": idProducto,
        "id_usuario": idUsuario,
        "id_tipo_documento": idTipoDocumento,
        "id_documento": idDocumento,
        "detalle": detalle,
        "cantidad_entrada": cantidadEntrada,
        "cantidad_salida": cantidadSalida,
        "tipo": estadoValues.reverse[tipo],
        "descripcion": descripcion,
        "costo": costo,
        "costo_ponderado": costoPonderado,
        "precio": precio,
        "fecha": fecha,
        "usuario_creacion_punto": usuarioCreacionPunto,
        "estado": estadoValues.reverse[estado],
        "replica": cadenaFrioValues.reverse[replica],
        "costo_ponderado_anterior": costoPonderadoAnterior,
        "cantidad_divisible": cantidadDivisible,
        "id_empresa": idEmpresa,
        "document_type": documentType.toJson(),
        "user": user.toJson(),
    };
}

class DocumentType {
    int idTipoDocumento;
    String descripcion;
    String sriDocumento;
    String tipoEmision;
    Estado estado;

    DocumentType({
        required this.idTipoDocumento,
        required this.descripcion,
        required this.sriDocumento,
        required this.tipoEmision,
        required this.estado,
    });

    DocumentType copyWith({
        int? idTipoDocumento,
        String? descripcion,
        String? sriDocumento,
        String? tipoEmision,
        Estado? estado,
    }) => 
        DocumentType(
            idTipoDocumento: idTipoDocumento ?? this.idTipoDocumento,
            descripcion: descripcion ?? this.descripcion,
            sriDocumento: sriDocumento ?? this.sriDocumento,
            tipoEmision: tipoEmision ?? this.tipoEmision,
            estado: estado ?? this.estado,
        );

    factory DocumentType.fromJson(Map<String, dynamic> json) => DocumentType(
        idTipoDocumento: json["id_tipo_documento"],
        descripcion: json["descripcion"],
        sriDocumento: json["sri_documento"],
        tipoEmision: json["tipo_emision"],
        estado: estadoValues.map[json["estado"]]!,
    );

    Map<String, dynamic> toJson() => {
        "id_tipo_documento": idTipoDocumento,
        "descripcion": descripcion,
        "sri_documento": sriDocumento,
        "tipo_emision": tipoEmision,
        "estado": estadoValues.reverse[estado],
    };
}

class User {
    int idUsuario;
    int idRol;
    int idCiudad;
    String nombre;
    String apellido;
    String nombreUsuario;
    String cedulaRuc;
    String email;
    dynamic passwordPunto;
    String telefono;
    String direccion;
    CadenaFrio descuentoVenta;
    CadenaFrio cierreCaja;
    dynamic image;
    CadenaFrio anularFactura;
    CadenaFrio reimprimirFactura;
    CadenaFrio tipo;
    String terminoCondicion;
    CadenaFrio verKardex;

    User({
        required this.idUsuario,
        required this.idRol,
        required this.idCiudad,
        required this.nombre,
        required this.apellido,
        required this.nombreUsuario,
        required this.cedulaRuc,
        required this.email,
        required this.passwordPunto,
        required this.telefono,
        required this.direccion,
        required this.descuentoVenta,
        required this.cierreCaja,
        required this.image,
        required this.anularFactura,
        required this.reimprimirFactura,
        required this.tipo,
        required this.terminoCondicion,
        required this.verKardex,
    });

    User copyWith({
        int? idUsuario,
        int? idRol,
        int? idCiudad,
        String? nombre,
        String? apellido,
        String? nombreUsuario,
        String? cedulaRuc,
        String? email,
        dynamic passwordPunto,
        String? telefono,
        String? direccion,
        CadenaFrio? descuentoVenta,
        CadenaFrio? cierreCaja,
        dynamic image,
        CadenaFrio? anularFactura,
        CadenaFrio? reimprimirFactura,
        CadenaFrio? tipo,
        String? terminoCondicion,
        CadenaFrio? verKardex,
    }) => 
        User(
            idUsuario: idUsuario ?? this.idUsuario,
            idRol: idRol ?? this.idRol,
            idCiudad: idCiudad ?? this.idCiudad,
            nombre: nombre ?? this.nombre,
            apellido: apellido ?? this.apellido,
            nombreUsuario: nombreUsuario ?? this.nombreUsuario,
            cedulaRuc: cedulaRuc ?? this.cedulaRuc,
            email: email ?? this.email,
            passwordPunto: passwordPunto ?? this.passwordPunto,
            telefono: telefono ?? this.telefono,
            direccion: direccion ?? this.direccion,
            descuentoVenta: descuentoVenta ?? this.descuentoVenta,
            cierreCaja: cierreCaja ?? this.cierreCaja,
            image: image ?? this.image,
            anularFactura: anularFactura ?? this.anularFactura,
            reimprimirFactura: reimprimirFactura ?? this.reimprimirFactura,
            tipo: tipo ?? this.tipo,
            terminoCondicion: terminoCondicion ?? this.terminoCondicion,
            verKardex: verKardex ?? this.verKardex,
        );

    factory User.fromJson(Map<String, dynamic> json) => User(
        idUsuario: json["id_usuario"],
        idRol: json["id_rol"],
        idCiudad: json["id_ciudad"],
        nombre: json["nombre"],
        apellido: json["apellido"],
        nombreUsuario: json["nombre_usuario"],
        cedulaRuc: json["cedula_ruc"],
        email: json["email"],
        passwordPunto: json["password_punto"],
        telefono: json["telefono"],
        direccion: json["direccion"],
        descuentoVenta: cadenaFrioValues.map[json["descuento_venta"]]!,
        cierreCaja: cadenaFrioValues.map[json["cierre_caja"]]!,
        image: json["image"],
        anularFactura: cadenaFrioValues.map[json["anular_factura"]]!,
        reimprimirFactura: cadenaFrioValues.map[json["reimprimir_factura"]]!,
        tipo: cadenaFrioValues.map[json["tipo"]]!,
        terminoCondicion: json["termino_condicion"],
        verKardex: cadenaFrioValues.map[json["ver_kardex"]]!,
    );

    Map<String, dynamic> toJson() => {
        "id_usuario": idUsuario,
        "id_rol": idRol,
        "id_ciudad": idCiudad,
        "nombre": nombre,
        "apellido": apellido,
        "nombre_usuario": nombreUsuario,
        "cedula_ruc": cedulaRuc,
        "email": email,
        "password_punto": passwordPunto,
        "telefono": telefono,
        "direccion": direccion,
        "descuento_venta": cadenaFrioValues.reverse[descuentoVenta],
        "cierre_caja": cadenaFrioValues.reverse[cierreCaja],
        "image": image,
        "anular_factura": cadenaFrioValues.reverse[anularFactura],
        "reimprimir_factura": cadenaFrioValues.reverse[reimprimirFactura],
        "tipo": cadenaFrioValues.reverse[tipo],
        "termino_condicion": terminoCondicion,
        "ver_kardex": cadenaFrioValues.reverse[verKardex],
    };
}

class ProductLaboratory {
    int idLaboratorio;
    String descripcion;
    Estado estado;

    ProductLaboratory({
        required this.idLaboratorio,
        required this.descripcion,
        required this.estado,
    });

    ProductLaboratory copyWith({
        int? idLaboratorio,
        String? descripcion,
        Estado? estado,
    }) => 
        ProductLaboratory(
            idLaboratorio: idLaboratorio ?? this.idLaboratorio,
            descripcion: descripcion ?? this.descripcion,
            estado: estado ?? this.estado,
        );

    factory ProductLaboratory.fromJson(Map<String, dynamic> json) => ProductLaboratory(
        idLaboratorio: json["id_laboratorio"],
        descripcion: json["descripcion"],
        estado: estadoValues.map[json["estado"]]!,
    );

    Map<String, dynamic> toJson() => {
        "id_laboratorio": idLaboratorio,
        "descripcion": descripcion,
        "estado": estadoValues.reverse[estado],
    };
}

class ProductSublevel {
    String idSubnivelProducto;
    String idSubcategoria;
    String descripcion;
    Estado estado;
    String nombre;
    dynamic imagen;
    ProductSubcategory productSubcategory;

    ProductSublevel({
        required this.idSubnivelProducto,
        required this.idSubcategoria,
        required this.descripcion,
        required this.estado,
        required this.nombre,
        required this.imagen,
        required this.productSubcategory,
    });

    ProductSublevel copyWith({
        String? idSubnivelProducto,
        String? idSubcategoria,
        String? descripcion,
        Estado? estado,
        String? nombre,
        dynamic imagen,
        ProductSubcategory? productSubcategory,
    }) => 
        ProductSublevel(
            idSubnivelProducto: idSubnivelProducto ?? this.idSubnivelProducto,
            idSubcategoria: idSubcategoria ?? this.idSubcategoria,
            descripcion: descripcion ?? this.descripcion,
            estado: estado ?? this.estado,
            nombre: nombre ?? this.nombre,
            imagen: imagen ?? this.imagen,
            productSubcategory: productSubcategory ?? this.productSubcategory,
        );

    factory ProductSublevel.fromJson(Map<String, dynamic> json) => ProductSublevel(
        idSubnivelProducto: json["id_subnivel_producto"],
        idSubcategoria: json["id_subcategoria"],
        descripcion: json["descripcion"],
        estado: estadoValues.map[json["estado"]]!,
        nombre: json["nombre"],
        imagen: json["imagen"],
        productSubcategory: ProductSubcategory.fromJson(json["product_subcategory"]),
    );

    Map<String, dynamic> toJson() => {
        "id_subnivel_producto": idSubnivelProducto,
        "id_subcategoria": idSubcategoria,
        "descripcion": descripcion,
        "estado": estadoValues.reverse[estado],
        "nombre": nombre,
        "imagen": imagen,
        "product_subcategory": productSubcategory.toJson(),
    };
}

class ProductSubcategory {
    String idSubcategoria;
    String idCategoria;
    String descripcion;
    Estado estado;
    String nombre;
    dynamic imagen;
    ProductCategory productCategory;

    ProductSubcategory({
        required this.idSubcategoria,
        required this.idCategoria,
        required this.descripcion,
        required this.estado,
        required this.nombre,
        required this.imagen,
        required this.productCategory,
    });

    ProductSubcategory copyWith({
        String? idSubcategoria,
        String? idCategoria,
        String? descripcion,
        Estado? estado,
        String? nombre,
        dynamic imagen,
        ProductCategory? productCategory,
    }) => 
        ProductSubcategory(
            idSubcategoria: idSubcategoria ?? this.idSubcategoria,
            idCategoria: idCategoria ?? this.idCategoria,
            descripcion: descripcion ?? this.descripcion,
            estado: estado ?? this.estado,
            nombre: nombre ?? this.nombre,
            imagen: imagen ?? this.imagen,
            productCategory: productCategory ?? this.productCategory,
        );

    factory ProductSubcategory.fromJson(Map<String, dynamic> json) => ProductSubcategory(
        idSubcategoria: json["id_subcategoria"],
        idCategoria: json["id_categoria"],
        descripcion: json["descripcion"],
        estado: estadoValues.map[json["estado"]]!,
        nombre: json["nombre"],
        imagen: json["imagen"],
        productCategory: ProductCategory.fromJson(json["product_category"]),
    );

    Map<String, dynamic> toJson() => {
        "id_subcategoria": idSubcategoria,
        "id_categoria": idCategoria,
        "descripcion": descripcion,
        "estado": estadoValues.reverse[estado],
        "nombre": nombre,
        "imagen": imagen,
        "product_category": productCategory.toJson(),
    };
}

class ProductCategory {
    String idCategoria;
    String descripcion;
    Estado estado;
    String nombre;
    dynamic imagen;

    ProductCategory({
        required this.idCategoria,
        required this.descripcion,
        required this.estado,
        required this.nombre,
        required this.imagen,
    });

    ProductCategory copyWith({
        String? idCategoria,
        String? descripcion,
        Estado? estado,
        String? nombre,
        dynamic imagen,
    }) => 
        ProductCategory(
            idCategoria: idCategoria ?? this.idCategoria,
            descripcion: descripcion ?? this.descripcion,
            estado: estado ?? this.estado,
            nombre: nombre ?? this.nombre,
            imagen: imagen ?? this.imagen,
        );

    factory ProductCategory.fromJson(Map<String, dynamic> json) => ProductCategory(
        idCategoria: json["id_categoria"],
        descripcion: json["descripcion"],
        estado: estadoValues.map[json["estado"]]!,
        nombre: json["nombre"],
        imagen: json["imagen"],
    );

    Map<String, dynamic> toJson() => {
        "id_categoria": idCategoria,
        "descripcion": descripcion,
        "estado": estadoValues.reverse[estado],
        "nombre": nombre,
        "imagen": imagen,
    };
}

class ProductType {
    int idTipoProducto;
    Descripcion descripcion;
    Estado estado;

    ProductType({
        required this.idTipoProducto,
        required this.descripcion,
        required this.estado,
    });

    ProductType copyWith({
        int? idTipoProducto,
        Descripcion? descripcion,
        Estado? estado,
    }) => 
        ProductType(
            idTipoProducto: idTipoProducto ?? this.idTipoProducto,
            descripcion: descripcion ?? this.descripcion,
            estado: estado ?? this.estado,
        );

    factory ProductType.fromJson(Map<String, dynamic> json) => ProductType(
        idTipoProducto: json["id_tipo_producto"],
        descripcion: descripcionValues.map[json["descripcion"]] ?? Descripcion.PRODUCTO,
        estado: estadoValues.map[json["estado"]]!,
    );

    Map<String, dynamic> toJson() => {
        "id_tipo_producto": idTipoProducto,
        "descripcion": descripcionValues.reverse[descripcion],
        "estado": estadoValues.reverse[estado],
    };
}

enum Descripcion {
    COMBO,
    PRODUCTO
}

final descripcionValues = EnumValues({
    "COMBO": Descripcion.COMBO,
    "PRODUCTO": Descripcion.PRODUCTO
});

class ProductsExpirationsAgency {
    int idProductoCaducidadAgencia;
    int idAgencia;
    int idProducto;
    int cantidad;
    String fechaCaducidad;
    String lote;
    Estado estado;
    int cantidadReserva;
    int cantidadDisponible;

    ProductsExpirationsAgency({
        required this.idProductoCaducidadAgencia,
        required this.idAgencia,
        required this.idProducto,
        required this.cantidad,
        required this.fechaCaducidad,
        required this.lote,
        required this.estado,
        required this.cantidadReserva,
        required this.cantidadDisponible,
    });

    ProductsExpirationsAgency copyWith({
        int? idProductoCaducidadAgencia,
        int? idAgencia,
        int? idProducto,
        int? cantidad,
        String? fechaCaducidad,
        String? lote,
        Estado? estado,
        int? cantidadReserva,
        int? cantidadDisponible,
    }) => 
        ProductsExpirationsAgency(
            idProductoCaducidadAgencia: idProductoCaducidadAgencia ?? this.idProductoCaducidadAgencia,
            idAgencia: idAgencia ?? this.idAgencia,
            idProducto: idProducto ?? this.idProducto,
            cantidad: cantidad ?? this.cantidad,
            fechaCaducidad: fechaCaducidad ?? this.fechaCaducidad,
            lote: lote ?? this.lote,
            estado: estado ?? this.estado,
            cantidadReserva: cantidadReserva ?? this.cantidadReserva,
            cantidadDisponible: cantidadDisponible ?? this.cantidadDisponible,
        );

    factory ProductsExpirationsAgency.fromJson(Map<String, dynamic> json) => ProductsExpirationsAgency(
        idProductoCaducidadAgencia: json["id_producto_caducidad_agencia"],
        idAgencia: json["id_agencia"],
        idProducto: json["id_producto"],
        cantidad: json["cantidad"],
        fechaCaducidad: json["fecha_caducidad"],
        lote: json["lote"],
        estado: estadoValues.map[json["estado"]]!,
        cantidadReserva: json["cantidad_reserva"],
        cantidadDisponible: json["cantidad_disponible"],
    );

    Map<String, dynamic> toJson() => {
        "id_producto_caducidad_agencia": idProductoCaducidadAgencia,
        "id_agencia": idAgencia,
        "id_producto": idProducto,
        "cantidad": cantidad,
        "fecha_caducidad": fechaCaducidad,
        "lote": lote,
        "estado": estadoValues.reverse[estado],
        "cantidad_reserva": cantidadReserva,
        "cantidad_disponible": cantidadDisponible,
    };
}

class ProductsHangersTray {
    int idProductoPerchaBandeja;
    int idProducto;
    int idAgenciaPercha;
    String bandeja;
    int idAgencia;
    String descripcion;
    Estado estado;
    HangerAgency hangerAgency;

    ProductsHangersTray({
        required this.idProductoPerchaBandeja,
        required this.idProducto,
        required this.idAgenciaPercha,
        required this.bandeja,
        required this.idAgencia,
        required this.descripcion,
        required this.estado,
        required this.hangerAgency,
    });

    ProductsHangersTray copyWith({
        int? idProductoPerchaBandeja,
        int? idProducto,
        int? idAgenciaPercha,
        String? bandeja,
        int? idAgencia,
        String? descripcion,
        Estado? estado,
        HangerAgency? hangerAgency,
    }) => 
        ProductsHangersTray(
            idProductoPerchaBandeja: idProductoPerchaBandeja ?? this.idProductoPerchaBandeja,
            idProducto: idProducto ?? this.idProducto,
            idAgenciaPercha: idAgenciaPercha ?? this.idAgenciaPercha,
            bandeja: bandeja ?? this.bandeja,
            idAgencia: idAgencia ?? this.idAgencia,
            descripcion: descripcion ?? this.descripcion,
            estado: estado ?? this.estado,
            hangerAgency: hangerAgency ?? this.hangerAgency,
        );

    factory ProductsHangersTray.fromJson(Map<String, dynamic> json) => ProductsHangersTray(
        idProductoPerchaBandeja: json["id_producto_percha_bandeja"],
        idProducto: json["id_producto"],
        idAgenciaPercha: json["id_agencia_percha"],
        bandeja: json["bandeja"],
        idAgencia: json["id_agencia"],
        descripcion: json["descripcion"],
        estado: estadoValues.map[json["estado"]]!,
        hangerAgency: HangerAgency.fromJson(json["hanger_agency"]),
    );

    Map<String, dynamic> toJson() => {
        "id_producto_percha_bandeja": idProductoPerchaBandeja,
        "id_producto": idProducto,
        "id_agencia_percha": idAgenciaPercha,
        "bandeja": bandeja,
        "id_agencia": idAgencia,
        "descripcion": descripcion,
        "estado": estadoValues.reverse[estado],
        "hanger_agency": hangerAgency.toJson(),
    };
}

class HangerAgency {
    int idAgenciaPercha;
    int idAgencia;
    String descripcion;
    Estado estado;

    HangerAgency({
        required this.idAgenciaPercha,
        required this.idAgencia,
        required this.descripcion,
        required this.estado,
    });

    HangerAgency copyWith({
        int? idAgenciaPercha,
        int? idAgencia,
        String? descripcion,
        Estado? estado,
    }) => 
        HangerAgency(
            idAgenciaPercha: idAgenciaPercha ?? this.idAgenciaPercha,
            idAgencia: idAgencia ?? this.idAgencia,
            descripcion: descripcion ?? this.descripcion,
            estado: estado ?? this.estado,
        );

    factory HangerAgency.fromJson(Map<String, dynamic> json) => HangerAgency(
        idAgenciaPercha: json["id_agencia_percha"],
        idAgencia: json["id_agencia"],
        descripcion: json["descripcion"],
        estado: estadoValues.map[json["estado"]]!,
    );

    Map<String, dynamic> toJson() => {
        "id_agencia_percha": idAgenciaPercha,
        "id_agencia": idAgencia,
        "descripcion": descripcion,
        "estado": estadoValues.reverse[estado],
    };
}

class ProductsPricesAgency {
    int idProductoPrecioAgencia;
    int idProducto;
    int idAgencia;
    String costoInicial;
    String costoUnitario;
    String costoPonderado;
    String costoCaja;
    String precio;
    String pvf;
    String pvp;
    String utilidad;
    String precioFarma;
    String valorConIva;
    String valorSinIva;
    String valorIva;
    String valorDescuento;
    String? pvfRespaldo;
    String? pvpRespaldo;

    ProductsPricesAgency({
        required this.idProductoPrecioAgencia,
        required this.idProducto,
        required this.idAgencia,
        required this.costoInicial,
        required this.costoUnitario,
        required this.costoPonderado,
        required this.costoCaja,
        required this.precio,
        required this.pvf,
        required this.pvp,
        required this.utilidad,
        required this.precioFarma,
        required this.valorConIva,
        required this.valorSinIva,
        required this.valorIva,
        required this.valorDescuento,
        required this.pvfRespaldo,
        required this.pvpRespaldo,
    });

    ProductsPricesAgency copyWith({
        int? idProductoPrecioAgencia,
        int? idProducto,
        int? idAgencia,
        String? costoInicial,
        String? costoUnitario,
        String? costoPonderado,
        String? costoCaja,
        String? precio,
        String? pvf,
        String? pvp,
        String? utilidad,
        String? precioFarma,
        String? valorConIva,
        String? valorSinIva,
        String? valorIva,
        String? valorDescuento,
        String? pvfRespaldo,
        String? pvpRespaldo,
    }) => 
        ProductsPricesAgency(
            idProductoPrecioAgencia: idProductoPrecioAgencia ?? this.idProductoPrecioAgencia,
            idProducto: idProducto ?? this.idProducto,
            idAgencia: idAgencia ?? this.idAgencia,
            costoInicial: costoInicial ?? this.costoInicial,
            costoUnitario: costoUnitario ?? this.costoUnitario,
            costoPonderado: costoPonderado ?? this.costoPonderado,
            costoCaja: costoCaja ?? this.costoCaja,
            precio: precio ?? this.precio,
            pvf: pvf ?? this.pvf,
            pvp: pvp ?? this.pvp,
            utilidad: utilidad ?? this.utilidad,
            precioFarma: precioFarma ?? this.precioFarma,
            valorConIva: valorConIva ?? this.valorConIva,
            valorSinIva: valorSinIva ?? this.valorSinIva,
            valorIva: valorIva ?? this.valorIva,
            valorDescuento: valorDescuento ?? this.valorDescuento,
            pvfRespaldo: pvfRespaldo ?? this.pvfRespaldo,
            pvpRespaldo: pvpRespaldo ?? this.pvpRespaldo,
        );

    factory ProductsPricesAgency.fromJson(Map<String, dynamic> json) => ProductsPricesAgency(
        idProductoPrecioAgencia: json["id_producto_precio_agencia"],
        idProducto: json["id_producto"],
        idAgencia: json["id_agencia"],
        costoInicial: json["costo_inicial"],
        costoUnitario: json["costo_unitario"],
        costoPonderado: json["costo_ponderado"],
        costoCaja: json["costo_caja"],
        precio: json["precio"],
        pvf: json["pvf"],
        pvp: json["pvp"],
        utilidad: json["utilidad"],
        precioFarma: json["precio_farma"],
        valorConIva: json["valor_con_iva"],
        valorSinIva: json["valor_sin_iva"],
        valorIva: json["valor_iva"],
        valorDescuento: json["valor_descuento"],
        pvfRespaldo: json["pvf_respaldo"],
        pvpRespaldo: json["pvp_respaldo"],
    );

    Map<String, dynamic> toJson() => {
        "id_producto_precio_agencia": idProductoPrecioAgencia,
        "id_producto": idProducto,
        "id_agencia": idAgencia,
        "costo_inicial": costoInicial,
        "costo_unitario": costoUnitario,
        "costo_ponderado": costoPonderado,
        "costo_caja": costoCaja,
        "precio": precio,
        "pvf": pvf,
        "pvp": pvp,
        "utilidad": utilidad,
        "precio_farma": precioFarma,
        "valor_con_iva": valorConIva,
        "valor_sin_iva": valorSinIva,
        "valor_iva": valorIva,
        "valor_descuento": valorDescuento,
        "pvf_respaldo": pvfRespaldo,
        "pvp_respaldo": pvpRespaldo,
    };
}

class ProductsStocksAgency {
    int idProductoStockAgencia;
    int idProducto;
    int idAgencia;
    String stockProducto;
    String stockDisponible;
    String stockFarmaenlace;
    String stockReserva;
    String? clasificacionAbc;
    String? mediana;
    String? stockMinimo;
    String? stockMaximo;
    String? acumulado;
    String? porcentajeAcumulado;
    String? calculoAgeAbcManual;

    ProductsStocksAgency({
        required this.idProductoStockAgencia,
        required this.idProducto,
        required this.idAgencia,
        required this.stockProducto,
        required this.stockDisponible,
        required this.stockFarmaenlace,
        required this.stockReserva,
        required this.clasificacionAbc,
        required this.mediana,
        required this.stockMinimo,
        required this.stockMaximo,
        required this.acumulado,
        required this.porcentajeAcumulado,
        required this.calculoAgeAbcManual,
    });

    ProductsStocksAgency copyWith({
        int? idProductoStockAgencia,
        int? idProducto,
        int? idAgencia,
        String? stockProducto,
        String? stockDisponible,
        String? stockFarmaenlace,
        String? stockReserva,
        String? clasificacionAbc,
        String? mediana,
        String? stockMinimo,
        String? stockMaximo,
        String? acumulado,
        String? porcentajeAcumulado,
        String? calculoAgeAbcManual,
    }) => 
        ProductsStocksAgency(
            idProductoStockAgencia: idProductoStockAgencia ?? this.idProductoStockAgencia,
            idProducto: idProducto ?? this.idProducto,
            idAgencia: idAgencia ?? this.idAgencia,
            stockProducto: stockProducto ?? this.stockProducto,
            stockDisponible: stockDisponible ?? this.stockDisponible,
            stockFarmaenlace: stockFarmaenlace ?? this.stockFarmaenlace,
            stockReserva: stockReserva ?? this.stockReserva,
            clasificacionAbc: clasificacionAbc ?? this.clasificacionAbc,
            mediana: mediana ?? this.mediana,
            stockMinimo: stockMinimo ?? this.stockMinimo,
            stockMaximo: stockMaximo ?? this.stockMaximo,
            acumulado: acumulado ?? this.acumulado,
            porcentajeAcumulado: porcentajeAcumulado ?? this.porcentajeAcumulado,
            calculoAgeAbcManual: calculoAgeAbcManual ?? this.calculoAgeAbcManual,
        );

    factory ProductsStocksAgency.fromJson(Map<String, dynamic> json) => ProductsStocksAgency(
        idProductoStockAgencia: json["id_producto_stock_agencia"],
        idProducto: json["id_producto"],
        idAgencia: json["id_agencia"],
        stockProducto: json["stock_producto"],
        stockDisponible: json["stock_disponible"],
        stockFarmaenlace: json["stock_farmaenlace"],
        stockReserva: json["stock_reserva"],
        clasificacionAbc: json["clasificacion_abc"],
        mediana: json["mediana"],
        stockMinimo: json["stock_minimo"],
        stockMaximo: json["stock_maximo"],
        acumulado: json["acumulado"],
        porcentajeAcumulado: json["porcentaje_acumulado"],
        calculoAgeAbcManual: json["calculo_age_abc_manual"],
    );

    Map<String, dynamic> toJson() => {
        "id_producto_stock_agencia": idProductoStockAgencia,
        "id_producto": idProducto,
        "id_agencia": idAgencia,
        "stock_producto": stockProducto,
        "stock_disponible": stockDisponible,
        "stock_farmaenlace": stockFarmaenlace,
        "stock_reserva": stockReserva,
        "clasificacion_abc": clasificacionAbc,
        "mediana": mediana,
        "stock_minimo": stockMinimo,
        "stock_maximo": stockMaximo,
        "acumulado": acumulado,
        "porcentaje_acumulado": porcentajeAcumulado,
        "calculo_age_abc_manual": calculoAgeAbcManual,
    };
}

class ProductsTax {
    int idProductoImpuesto;
    int idProducto;
    int idImpuesto;
    String aplicaCompra;
    String aplicaVenta;
    Estado estado;
    Tax tax;

    ProductsTax({
        required this.idProductoImpuesto,
        required this.idProducto,
        required this.idImpuesto,
        required this.aplicaCompra,
        required this.aplicaVenta,
        required this.estado,
        required this.tax,
    });

    ProductsTax copyWith({
        int? idProductoImpuesto,
        int? idProducto,
        int? idImpuesto,
        String? aplicaCompra,
        String? aplicaVenta,
        Estado? estado,
        Tax? tax,
    }) => 
        ProductsTax(
            idProductoImpuesto: idProductoImpuesto ?? this.idProductoImpuesto,
            idProducto: idProducto ?? this.idProducto,
            idImpuesto: idImpuesto ?? this.idImpuesto,
            aplicaCompra: aplicaCompra ?? this.aplicaCompra,
            aplicaVenta: aplicaVenta ?? this.aplicaVenta,
            estado: estado ?? this.estado,
            tax: tax ?? this.tax,
        );

    factory ProductsTax.fromJson(Map<String, dynamic> json) => ProductsTax(
        idProductoImpuesto: json["id_producto_impuesto"],
        idProducto: json["id_producto"],
        idImpuesto: json["id_impuesto"],
        aplicaCompra: json["aplica_compra"],
        aplicaVenta: json["aplica_venta"],
        estado: estadoValues.map[json["estado"]]!,
        tax: Tax.fromJson(json["tax"]),
    );

    Map<String, dynamic> toJson() => {
        "id_producto_impuesto": idProductoImpuesto,
        "id_producto": idProducto,
        "id_impuesto": idImpuesto,
        "aplica_compra": aplicaCompra,
        "aplica_venta": aplicaVenta,
        "estado": estadoValues.reverse[estado],
        "tax": tax.toJson(),
    };
}

class Tax {
    int idImpuesto;
    int idPais;
    String nombre;
    String valor;
    String sriImpuesto;
    String sriCodigo;
    String tipo;
    Estado estado;
    dynamic tipoImpuesto;

    Tax({
        required this.idImpuesto,
        required this.idPais,
        required this.nombre,
        required this.valor,
        required this.sriImpuesto,
        required this.sriCodigo,
        required this.tipo,
        required this.estado,
        required this.tipoImpuesto,
    });

    Tax copyWith({
        int? idImpuesto,
        int? idPais,
        String? nombre,
        String? valor,
        String? sriImpuesto,
        String? sriCodigo,
        String? tipo,
        Estado? estado,
        dynamic tipoImpuesto,
    }) => 
        Tax(
            idImpuesto: idImpuesto ?? this.idImpuesto,
            idPais: idPais ?? this.idPais,
            nombre: nombre ?? this.nombre,
            valor: valor ?? this.valor,
            sriImpuesto: sriImpuesto ?? this.sriImpuesto,
            sriCodigo: sriCodigo ?? this.sriCodigo,
            tipo: tipo ?? this.tipo,
            estado: estado ?? this.estado,
            tipoImpuesto: tipoImpuesto ?? this.tipoImpuesto,
        );

    factory Tax.fromJson(Map<String, dynamic> json) => Tax(
        idImpuesto: json["id_impuesto"],
        idPais: json["id_pais"],
        nombre: json["nombre"],
        valor: json["valor"],
        sriImpuesto: json["sri_impuesto"],
        sriCodigo: json["sri_codigo"],
        tipo: json["tipo"],
        estado: estadoValues.map[json["estado"]]!,
        tipoImpuesto: json["tipo_impuesto"],
    );

    Map<String, dynamic> toJson() => {
        "id_impuesto": idImpuesto,
        "id_pais": idPais,
        "nombre": nombre,
        "valor": valor,
        "sri_impuesto": sriImpuesto,
        "sri_codigo": sriCodigo,
        "tipo": tipo,
        "estado": estadoValues.reverse[estado],
        "tipo_impuesto": tipoImpuesto,
    };
}

class ProvidersProduct {
    int idProductoProveedor;
    int idProducto;
    int idProveedor;
    String codigoProveedor;
    ProviderApi provider;

    ProvidersProduct({
        required this.idProductoProveedor,
        required this.idProducto,
        required this.idProveedor,
        required this.codigoProveedor,
        required this.provider,
    });

    ProvidersProduct copyWith({
        int? idProductoProveedor,
        int? idProducto,
        int? idProveedor,
        String? codigoProveedor,
        ProviderApi? provider,
    }) => 
        ProvidersProduct(
            idProductoProveedor: idProductoProveedor ?? this.idProductoProveedor,
            idProducto: idProducto ?? this.idProducto,
            idProveedor: idProveedor ?? this.idProveedor,
            codigoProveedor: codigoProveedor ?? this.codigoProveedor,
            provider: provider ?? this.provider,
        );

    factory ProvidersProduct.fromJson(Map<String, dynamic> json) => ProvidersProduct(
        idProductoProveedor: json["id_producto_proveedor"],
        idProducto: json["id_producto"],
        idProveedor: json["id_proveedor"],
        codigoProveedor: json["codigo_proveedor"],
        provider: ProviderApi.fromJson(json["provider"]),
    );

    Map<String, dynamic> toJson() => {
        "id_producto_proveedor": idProductoProveedor,
        "id_producto": idProducto,
        "id_proveedor": idProveedor,
        "codigo_proveedor": codigoProveedor,
        "provider": provider.toJson(),
    };
}

class ProviderApi {
    int idProveedor;
    String nombre;
    String rucEmpresa;

    ProviderApi({
        required this.idProveedor,
        required this.nombre,
        required this.rucEmpresa,
    });

    ProviderApi copyWith({
        int? idProveedor,
        String? nombre,
        String? rucEmpresa,
    }) => 
        ProviderApi(
            idProveedor: idProveedor ?? this.idProveedor,
            nombre: nombre ?? this.nombre,
            rucEmpresa: rucEmpresa ?? this.rucEmpresa,
        );

    factory ProviderApi.fromJson(Map<String, dynamic> json) => ProviderApi(
        idProveedor: json["id_proveedor"],
        nombre: json["nombre"],
        rucEmpresa: json["ruc_empresa"],
    );

    Map<String, dynamic> toJson() => {
        "id_proveedor": idProveedor,
        "nombre": nombre,
        "ruc_empresa": rucEmpresa,
    };
}

class ReplicatedAgenciesProduct {
    String idReplicaProductoAgencia;
    int idProducto;
    Estado estadoComboAgencia;

    ReplicatedAgenciesProduct({
        required this.idReplicaProductoAgencia,
        required this.idProducto,
        required this.estadoComboAgencia,
    });

    ReplicatedAgenciesProduct copyWith({
        String? idReplicaProductoAgencia,
        int? idProducto,
        Estado? estadoComboAgencia,
    }) => 
        ReplicatedAgenciesProduct(
            idReplicaProductoAgencia: idReplicaProductoAgencia ?? this.idReplicaProductoAgencia,
            idProducto: idProducto ?? this.idProducto,
            estadoComboAgencia: estadoComboAgencia ?? this.estadoComboAgencia,
        );

    factory ReplicatedAgenciesProduct.fromJson(Map<String, dynamic> json) => ReplicatedAgenciesProduct(
        idReplicaProductoAgencia: json["id_replica_producto_agencia"],
        idProducto: json["id_producto"],
        estadoComboAgencia: estadoValues.map[json["estado_combo_agencia"]]!,
    );

    Map<String, dynamic> toJson() => {
        "id_replica_producto_agencia": idReplicaProductoAgencia,
        "id_producto": idProducto,
        "estado_combo_agencia": estadoValues.reverse[estadoComboAgencia],
    };
}

class EnumValues<T> {
    Map<String, T> map;
    late Map<T, String> reverseMap;

    EnumValues(this.map);

    Map<T, String> get reverse {
            reverseMap = map.map((k, v) => MapEntry(v, k));
            return reverseMap;
    }
}
