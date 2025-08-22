
class OrderTotal {
  String subtotalConIVA;
  String subtotalSinIVA;
  String pvpReal;
  String impuestoIVA;
  String impuestoICE;
  String impuestoIRBPNR;
  String subtotal;
  String totalImpuestos;
  String descuento;
  String total;

  OrderTotal({
     this.subtotalConIVA = '0.0', 
     this.subtotalSinIVA = '0.0', 
     this.pvpReal = '0.0', 
     this.impuestoIVA = '0.0', 
     this.impuestoICE = '0.0', 
     this.impuestoIRBPNR = '0.0', 
     this.subtotal = '0.0', 
     this.totalImpuestos = '0.0', 
     this.descuento = '0.0', 
     this.total = '0.0'
  });
}