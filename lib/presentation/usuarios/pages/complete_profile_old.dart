// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../../core/core.dart';
// import '../../administrador/profile/state/profile_state.dart';


// class CompleteProfilePage extends ConsumerWidget {
//   CompleteProfilePage({
//     super.key,
//   });
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _firstNameController = TextEditingController();
//   final TextEditingController _lastNameController = TextEditingController();
//   final TextEditingController _celularController = TextEditingController();
//   final TextEditingController _cedulaRucController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     // final mediaQuery = MediaQuery.of(context).size;
//     final theme = Theme.of(context);
//     final isDarkMode = theme.brightness == Brightness.dark;
//     final user = ref.watch(currentUserStateProvider);

//     return user.when(
//       data: (user) => CommonPageScaffold(
//         title: 'Completar Perfil',
//         child: SingleChildScrollView(
//           child: Form(  // AÑADIMOS EL FORM
//             key: _formKey,  // ASIGNAMOS LA CLAVE DEL FORMULARIO
//             child: Column(
//               children: [
//                 // First Name
//                 TextFormField(
//                   controller: _firstNameController,
//                   decoration: InputDecoration(
//                     labelText: 'First Name',
//                     labelStyle: TextStyle(
//                       color: isDarkMode ? Colors.white70 : Colors.black54,
//                     ),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Please enter your first name';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 16),

//                 // Last Name
//                 TextFormField(
//                   controller: _lastNameController,
//                   decoration: InputDecoration(
//                     labelText: 'Last Name',
//                     labelStyle: TextStyle(
//                       color: isDarkMode ? Colors.white70 : Colors.black54,
//                     ),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Please enter your last name';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 16),

//                 // Celular
//                 TextFormField(
//                   controller: _celularController,
//                   keyboardType: TextInputType.phone,
//                   decoration: InputDecoration(
//                     labelText: 'Celular',
//                     labelStyle: TextStyle(
//                       color: isDarkMode ? Colors.white70 : Colors.black54,
//                     ),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Please enter your celular number';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 16),

//                 // Cedula RUC
//                 TextFormField(
//                   controller: _cedulaRucController,
//                   keyboardType: TextInputType.number,
//                   decoration: InputDecoration(
//                     labelText: 'Cédula RUC',
//                     labelStyle: TextStyle(
//                       color: isDarkMode ? Colors.white70 : Colors.black54,
//                     ),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Please enter your Cédula or RUC';
//                     }
//                     return null;
//                   },
//                 ),
//                 const SizedBox(height: 16),

//                 // Email
//                 // TextFormField(
//                 //   controller: _emailController,
//                 //   keyboardType: TextInputType.emailAddress,
//                 //   decoration: InputDecoration(
//                 //     labelText: 'Email',
//                 //     labelStyle: TextStyle(
//                 //       color: isDarkMode ? Colors.white70 : Colors.black54,
//                 //     ),
//                 //     border: OutlineInputBorder(
//                 //       borderRadius: BorderRadius.circular(12),
//                 //     ),
//                 //   ),
//                 //   validator: (value) {
//                 //     if (value == null || value.isEmpty) {
//                 //       return 'Please enter your Email';
//                 //     }
//                 //     return null;
//                 //   },
//                 // ),
//                 const SizedBox(height: 32),

//                 // Submit Button
//                 ElevatedButton(
//                   onPressed: () {
//                     if (_formKey.currentState != null && _formKey.currentState!.validate()) {
//                       // Guardar los datos del usuario
//                       ref.read(
//                         editProfileStateProvider(
//                           EditProfileData(
//                             uid: user.uid,
//                             firstName: _firstNameController.text,
//                             lastName: _lastNameController.text,
//                             bio: '',
//                             cedulaRuc: _cedulaRucController.text,
//                             celular: _celularController.text,
//                             email: _emailController.text,
//                             idEmpresa: '',
//                             idSucursal: '',
//                             idRol: 'Admin',
//                             idPuntoEmision: '',
//                             isActivated: true
//                           ),
//                         ),
//                       );
//                       AppRouter.pop(context);
//                     }
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: theme.primaryColor,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                   ),
//                   child: const Text('Save Profile'),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//       error: (_, __) {
//         return const CommonPageScaffold(
//           title: 'Error',
//           child: Text('Error Loading User!'),
//         );
//       },
//       loading: () {
//         return const CommonPageScaffold(
//           title: 'Loading...',
//           child: Center(
//             child: CircularProgressIndicator(),
//           ),
//         );
//       },
//     );
//   }
// }
