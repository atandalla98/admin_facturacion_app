class ImpuestoDetalle {
  final String sriCodigo;
  final String codigoPorcentaje;
  final double baseImponible;
  final double valor;

  ImpuestoDetalle({
    required this.sriCodigo,
    required this.codigoPorcentaje,
    required this.baseImponible,
    required this.valor,
  });
}
