

import 'package:json_annotation/json_annotation.dart';

part 'detalle_pago_modelo.g.dart';
@JsonSerializable()
class DetallePagoModelo {
  final String uid; // UID del producto
  final String nombre;
  final double precio;
  final double iva;
  final double ice;
  final double irbpnr;
  int cantidad;

  String subtotalConIVA = '0.0';
  String subtotalSinIVA = '0.0';
  String subtotal = '0.0';
  String pvpReal = '0.0';
  String impuestoIVA = '0.0';
  String impuestoICE = '0.0';
  String impuestoIRBPNR = '0.0';
  String totalImpuestos = '0.0';
  String total = '0.0';

  DetallePagoModelo({
    required this.uid,
    required this.nombre,
    required this.precio,
    required this.iva,
    required this.ice,
    required this.irbpnr,
    this.cantidad = 1,
  });

  // Método para convertir los datos a Map<String, String>
  Map<String, String> toMap() {
    return {
      'nombre': nombre,
      'precio': precio.toStringAsFixed(2),
      'cantidad': cantidad.toString(),
      'subtotalConIVA': subtotalConIVA,
      'subtotalSinIVA': subtotalSinIVA,
      'pvpReal': pvpReal,
      'impuestoIVA': impuestoIVA,
      'impuestoICE': impuestoICE,
      'impuestoIRBPNR': impuestoIRBPNR,
      'totalImpuestos': totalImpuestos,
      'total': total,
    };
  }

  
  factory DetallePagoModelo.fromJson(Map<String, dynamic> json) =>
      _$DetallePagoModeloFromJson(json);

  Map<String, dynamic> toJson() => _$DetallePagoModeloToJson(this);
}
