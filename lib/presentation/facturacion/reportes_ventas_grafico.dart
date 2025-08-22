import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/data.dart';
import 'state/factura_state.dart';

import 'package:syncfusion_flutter_charts/charts.dart';

class ReportesVentasGrafico extends ConsumerWidget {
  final String idEmpresa;

  const ReportesVentasGrafico({super.key, required this.idEmpresa});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final facturasAsync = ref.watch(facturasStateProvider(idEmpresa));

    return facturasAsync.when(
      data: (facturas) {
        final ventasPorDia = _procesarFacturas(facturas);

        if (ventasPorDia.isEmpty) {
          return const Center(child: Padding(
            padding: EdgeInsets.all(8.0),
            child: Text('No hay datos para mostrar'),
          ));
        }

        final data = ventasPorDia.entries
            .map((entry) => _VentasPorDia(dia: entry.key, total: entry.value))
            .toList()
          ..sort((a, b) => a.dia.compareTo(b.dia)); // Asegura que los días estén ordenados.

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: SfCartesianChart(
            primaryXAxis: CategoryAxis(
              title: const AxisTitle(text: 'Fecha (Día del mes)'),
              interval: 1,
            ),
            primaryYAxis: const NumericAxis(
              title: AxisTitle(text: 'Ventas Totales'),
            ),
            title: const ChartTitle(text: 'Reporte de Ventas por Día'),
            tooltipBehavior: TooltipBehavior(enable: true),
            series: <CartesianSeries<dynamic, dynamic>>[
              ColumnSeries<dynamic, dynamic>(
                dataSource: data,
                xValueMapper: (dynamic ventas, _) => ventas.dia,
                yValueMapper: (dynamic ventas, _) => ventas.total,
                dataLabelSettings: const DataLabelSettings(isVisible: true),
                name: 'Ventas',
                color: Colors.blue,
              ),
            ],
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(child: Text('Error: $error')),
    );
  }

  Map<String, double> _procesarFacturas(List<FacturaDataModel> facturas) {
    final ventasPorDia = <String, double>{};

    for (var factura in facturas) {
      // Formatea la fecha como "día/mes" para evitar errores de redondeo.
      final fecha = factura.timestamp != null
          ? "${factura.timestamp!.day}/${factura.timestamp!.month}"
          : "Desconocido";

      final total = double.tryParse(factura.total ?? '0.0') ?? 0.0;

      if (ventasPorDia.containsKey(fecha)) {
        ventasPorDia[fecha] = ventasPorDia[fecha]! + total;
      } else {
        ventasPorDia[fecha] = total;
      }
    }

    return ventasPorDia;
  }
}

class _VentasPorDia {
  final String dia;
  final double total;

  _VentasPorDia({required this.dia, required this.total});
}