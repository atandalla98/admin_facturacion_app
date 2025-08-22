import 'package:intl/intl.dart';

String obtenerFechaFormatoDDMMAAAA() {
  final DateTime now = DateTime.now();
  final DateFormat formatter = DateFormat('ddMMyyyy');
  return formatter.format(now);
}

String obtenerFechaFormatoNormal() {
  final DateTime now = DateTime.now();
  final DateFormat formatter = DateFormat('dd/MM/yyyy');
  return formatter.format(now);
}

String obtenerFechaFormatoCompleto(DateTime timestamp) {
  final DateFormat formatter = DateFormat('dd/MM/yyyy hh:mm a');
  return formatter.format(timestamp);
}