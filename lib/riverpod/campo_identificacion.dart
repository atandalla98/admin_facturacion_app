// import 'package:animate_do/animate_do.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:http/http.dart' as http;
// import '../core/common/widgets/widgets.dart';
// import '../presentation/administrador/home/widgets/home_card_empresa.dart';
// import '../presentation/administrador/home/widgets/home_container_precio_vacio.dart';

// class EnterIdentificationScreen extends ConsumerStatefulWidget {
//   const EnterIdentificationScreen({super.key});

//   @override
//   EnterIdentificationScreenState createState() =>
//       EnterIdentificationScreenState();
// }

// class EnterIdentificationScreenState
//     extends ConsumerState<EnterIdentificationScreen> {
//   String identificationNumber = "";

//   @override
//   void initState() {
//     super.initState();
//     _listenToScanner();
//   }

//   void _listenToScanner() {
//     RawKeyboard.instance.addListener((event) async {
//       if (event is RawKeyDownEvent) {
//         final key = event.logicalKey.keyLabel;
//         if (key.length == 1 && RegExp(r'\d').hasMatch(key)) {
//           if (identificationNumber.length < 10) {
//             setState(() {
//               identificationNumber += key;
//             });

//             // Verificar con la API cuando se complete el número
//             if (identificationNumber.length == 10) {
//               _verifyIdentification(context, identificationNumber);
//             }
//           }
//         } else if (event.logicalKey == LogicalKeyboardKey.backspace) {
//           if (identificationNumber.isNotEmpty) {
//             setState(() {
//               identificationNumber = identificationNumber.substring(
//                   0, identificationNumber.length - 1);
//             });
//           }
//         }
//       }
//     });
//   }

// /// **Función para verificar la identificación con la API**
//   Future<void> _verifyIdentification(
//       BuildContext context, String idNumber) async { 
//     try {
//       final isValid = await _callApiForValidation(idNumber);

//       if (isValid) {
//         _showSnackbar(context, "✅ Identificación válida", Colors.green);
//       } else {
//         _showSnackbar(context, "❌ Identificación inválida", Colors.red);
//       }
//     } catch (e) {
//       _showSnackbar(context, "❌ Error al verificar: ${e.toString()}", Colors.red);
//     }
//   }

//   /// **Función simulada para llamar a la API**
//   Future<bool> _callApiForValidation(String idNumber) async {
//     final axios = http.Client();
//     await Future.delayed(const Duration(seconds: 1)); // Simulación de llamada a API
//     return idNumber == "1234567890"; // Simulación: solo este número es válido
//   }

//   /// **Función para mostrar un Snackbar**
//   void _showSnackbar(BuildContext context, String message, Color color) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: color,
//         duration: const Duration(seconds: 2),
//       ),
//     );
//   }
  
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;

//     return CommonPageScaffold(
//       automaticallyImplyLeading: false,
//       withPadding: false,
//       title: 'Autorización de acceso',
//       child: Padding(
//         padding:
//             EdgeInsets.symmetric(horizontal: size.width * 0.06, vertical: 10),
//         child: Column(
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Row(
//                   children: [
//                     Expanded(
//                       flex: 3,
//                       child: BounceInLeft(
//                         child: const HomeEmpresaCard(),
//                       ),
//                     ),
//                     Expanded(
//                       flex: 3,
//                       child: BounceInRight(
//                         child: const HomeContainerPrecioVacio(),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//             const Text(
//               textAlign: TextAlign.center,
//               'Ingrese el número de identificación o escanealo para continuar',
//               style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 20),

//             /// **Campo de entrada de identificación**
//             Container(
//               margin: const EdgeInsets.all(20),
//               padding: const EdgeInsets.all(12),
//               // decoration: BoxDecoration(
//               //   borderRadius: BorderRadius.circular(12),
//               //   border: Border.all(color: Colors.black54, width: 2),
//               // ),
//               child: Text(
//                 identificationNumber.isNotEmpty
//                     ? identificationNumber
//                     : "__________",
//                 style: Theme.of(context).textTheme.headlineMedium?.copyWith(
//                       fontWeight: FontWeight.bold,
//                       fontSize: size.height * 0.035,
//                     ),
//                 textAlign: TextAlign.center,
//               ),
//             ),
//             const SizedBox(height: 15),

//             /// **Teclado numérico**
//             GridView.builder(
//               padding: const EdgeInsets.all(40),
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 3,
//                 crossAxisSpacing: 10,
//                 mainAxisSpacing: 10,
//                 childAspectRatio: 1.2,
//               ),
//               itemCount: 11, // Ahora correctamente ajustado
//               itemBuilder: (context, index) {
//                 if (index == 9) {
//                   // Número 0 en la última fila
//                   return _buildNumberButton(context, "0");
//                 } else if (index == 10) {
//                   // Botón de borrar (⌫)
//                   return GestureDetector(
//                     onTap: identificationNumber.isNotEmpty
//                         ? () {
//                             setState(() {
//                               if (identificationNumber.isNotEmpty) {
//                                 identificationNumber =
//                                     identificationNumber.substring(
//                                         0, identificationNumber.length - 1);
//                               }
//                             });
//                           }
//                         : null,
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: identificationNumber.isNotEmpty
//                             ? Colors.redAccent.withOpacity(0.5)
//                             : Colors.grey[300],
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Center(
//                         child: Icon(
//                           Icons.backspace_outlined,
//                           color: identificationNumber.isNotEmpty
//                               ? Colors.redAccent
//                               : Colors.grey[500],
//                           size: 50,
//                         ),
//                       ),
//                     ),
//                   );
//                 }

//                 // Números del 1 al 9 (index de 0 a 8)
//                 int numero = index + 1;

//                 return _buildNumberButton(context, numero.toString());
//               },
//             ),
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   /// Método helper para construir botones numéricos
//   Widget _buildNumberButton(BuildContext context, String numero) {
//     bool esSeleccionable = (numero != "0" || identificationNumber.isNotEmpty) &&
//         identificationNumber.length < 10;

//     return GestureDetector(
//       onTap: esSeleccionable
//           ? () {
//               setState(() {
//                 identificationNumber += numero;
//               });
//             }
//           : null,
//       child: Container(
//         decoration: BoxDecoration(
//           color: esSeleccionable
//               ? Theme.of(context).colorScheme.primary.withOpacity(0.2)
//               : Colors.grey[300],
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Center(
//           child: Text(
//             numero,
//             style: TextStyle(
//               fontSize: 50,
//               fontWeight: FontWeight.bold,
//               color: esSeleccionable ? Colors.black : Colors.grey[500],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
