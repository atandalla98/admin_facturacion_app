// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../data/producto_stock_real_database.dart';

// /// **Widget para mostrar el stock en tiempo real**

// class StockProductoText extends ConsumerWidget {
//   final String agenciaId;
//   final String productoId;

//   const StockProductoText({
//     required this.agenciaId,
//     required this.productoId,
//     Key? key,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final stockAsync = ref.watch(stockRealTimeProvider(
//         {"agenciaId": agenciaId, "productoId": productoId}));

//     return stockAsync.when(
//       data: (stock) => Text(
//         stock > 0 ? 'Stock: $stock' : 'Sin Stock',
//         style: TextStyle(
//           color: stock > 0 ? Colors.green : Colors.red,
//           fontWeight: FontWeight.bold,
//           fontSize: MediaQuery.of(context).size.height * 0.012,
//         ),
//       ),
//       loading: () => Text(
//         'Stock: 0',  // Muestra 0 en lugar de CircularProgressIndicator
//         style: TextStyle(
//           color: Colors.grey,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//       error: (error, _) => Text(
//         'Stock: 0',  // También muestra 0 en caso de error
//         style: TextStyle(
//           color: Colors.grey,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//   }
// }