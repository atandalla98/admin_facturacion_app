
// import 'dart:developer';

// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../state/login_state.dart';

// class OTPEmpleadoScreen extends ConsumerStatefulWidget {
//   const OTPEmpleadoScreen({super.key, required this.verificationId});
//   final String verificationId;

//   @override
//   OTPEmpleadoScreenState createState() => OTPEmpleadoScreenState();
// }

// class OTPEmpleadoScreenState extends ConsumerState<OTPEmpleadoScreen> {
//   final otpController = TextEditingController();

//   bool isLoading = false;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         body: Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 30),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const Text(
//             "Hemos enviado un código OTP a su teléfono. Por favor ingreselo.",
//             textAlign: TextAlign.center,
//             style: TextStyle(fontSize: 18),
//           ),
//           const SizedBox(height: 40),
//           TextField(
//             controller: otpController,
//             keyboardType: TextInputType.phone,
//             decoration: InputDecoration(
//                 fillColor: Colors.grey.withOpacity(0.25),
//                 filled: true,
//                 hintText: "Ingresa el Código OTP",
//                 border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(30),
//                     borderSide: BorderSide.none)),
//           ),
//           const SizedBox(height: 20),
//           isLoading
//               ? const CircularProgressIndicator()
//               : 
              
//               GestureDetector(
//                     onTap: () async {
//                       setState(() {
//                       isLoading = true;
//                     });

//                     try {
//                       ref.read(loginStateProvider.notifier).loginWithPhoneEmpleado(otpController.text, widget.verificationId);
//                     } catch (e) {
//                       log(e.toString());
//                     }
//                     setState(() {
//                       isLoading = false;
//                     });
//                     },
//                     child: Container(
//                       height: 40,
//                       width: double.infinity,
//                       decoration: BoxDecoration(
//                         gradient: const LinearGradient(
//                           colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
//                           begin: Alignment.topLeft,
//                           end: Alignment.bottomRight,
//                         ),
//                         borderRadius: BorderRadius.circular(30),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.2),
//                             blurRadius: 8,
//                             offset: const Offset(2, 4),
//                           ),
//                         ],
//                       ),
//                       child: const Center(
//                         child: Text(
//                           "Verificar",
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             letterSpacing: 1.2,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
            
//         ],
//       ),
//     ));
//   }
// }