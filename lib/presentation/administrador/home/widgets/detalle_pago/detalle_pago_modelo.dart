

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

  double subtotalConIVA;
  double subtotalSinIVA;
  double subtotal;
  double pvpReal;
  double impuestoIVA;
  double impuestoICE;
  double impuestoIRBPNR;
  double totalImpuestos;
  double total;

  DetallePagoModelo({
    required this.uid,
    required this.nombre,
    required this.precio,
    required this.iva,
    required this.ice,
    required this.irbpnr,
    this.cantidad = 1,
    this.subtotalConIVA = 0.0,
    this.subtotalSinIVA = 0.0,
    this.subtotal = 0.0,
    this.pvpReal = 0.0,
    this.impuestoIVA = 0.0,
    this.impuestoICE = 0.0,
    this.impuestoIRBPNR = 0.0,
    this.totalImpuestos = 0.0,
    this.total = 0.0,
  });

  // Método para convertir los datos a Map<String, dynamic>
  Map<String, dynamic> toMap() {
    return {
      'nombre': nombre,
      'precio': precio.toStringAsFixed(2),
      'cantidad': cantidad.toString(),
      'subtotalConIVA': subtotalConIVA.toStringAsFixed(2),
      'subtotalSinIVA': subtotalSinIVA.toStringAsFixed(2),
      'pvpReal': pvpReal.toStringAsFixed(2),
      'impuestoIVA': impuestoIVA.toStringAsFixed(2),
      'impuestoICE': impuestoICE.toStringAsFixed(2),
      'impuestoIRBPNR': impuestoIRBPNR.toStringAsFixed(2),
      'totalImpuestos': totalImpuestos.toStringAsFixed(2),
      'total': total.toStringAsFixed(2),
    };
  }

  factory DetallePagoModelo.fromJson(Map<String, dynamic> json) =>
      _$DetallePagoModeloFromJson(json);

  Map<String, dynamic> toJson() => _$DetallePagoModeloToJson(this);
}
