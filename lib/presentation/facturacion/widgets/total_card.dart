

// import 'package:facturacion_app/core/design/context_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../state/factura_state.dart';


// class TotalCard extends ConsumerWidget {
//   const TotalCard({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     // Obtén el subtotal, IVA, y el total
//     final subtotal = ref.watch(subtotalProvider);
//     final iva = ref.watch(ivaProvider);
//     final totalConIva = ref.watch(totalConIvaProvider);
//     final detallesPagoAsync = ref.watch(detallesPagoProvider);

//     return Card(
//       elevation: 5,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(15),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Detalles del Total',
//               style: context.typography.headlineMedium?.copyWith(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const Divider(),
//             // Detalles correctos del subtotal, IVA y total
//             _buildDetailRow('Total sin IVA', subtotal),
//             _buildDetailRow('IVA (12%)', iva),
//             _buildDetailRow('Descuento (0%)', 0.0),
//             _buildDetailRow('Total a Pagar', totalConIva),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDetailRow(String label, double amount) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 2.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(label),
//           Text('\$${amount.toStringAsFixed(2)}'),
//         ],
//       ),
//     );
//   }
// }
