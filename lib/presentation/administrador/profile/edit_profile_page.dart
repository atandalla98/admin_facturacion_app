// import 'package:facturacion_app/core/design/context_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../../common/common.dart';
// import '../../../domain/domain.dart';
// import 'state/profile_state.dart';
// import 'widgets/profile_image.dart';

// class EditProfilePage extends ConsumerWidget {

//   final String userId;

//   EditProfilePage({
//     super.key,
//     required this.userId,
//   });

//   final firstNameController = TextEditingController();
//   final lastNameController = TextEditingController();
//   final emailController = TextEditingController();
//   final celularController = TextEditingController();
//   final cedulaRucController = TextEditingController();
//   final puntoEmisionController = TextEditingController();
//   final nombreComercialController = TextEditingController();
//   final bioController = TextEditingController();

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final mediaQuery = MediaQuery.of(context).size;
//     final user = ref.watch(userProfileProvider(userId));

//     return user.when(
//       data: (user) => CommonPageScaffold(
//         title: 'Editar Perfil',
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Text('Foto Perfíl', style: context.typography.headlineSmall,),
//                     Text('Foto Portada', style: context.typography.headlineSmall,),
//                   ]),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Expanded(
//                     child: Container(
//                       height: mediaQuery.height * 0.2,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           ProfileImageUpdater(
//                             imageUrl: user?.avatar ?? '',
//                             userId: user.uid,
//                             type: ImageType.avatar,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   Expanded(
//                     child: Container(
//                       height: mediaQuery.height * 0.2,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           ProfileImageUpdater(
//                             imageUrl: user.cover,
//                             userId: user.uid,
//                             type: ImageType.cover,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
          
//               GapWidgets.h16,
//               TextField(
//                 controller: firstNameController..text = user.firstName ?? '',
//                 decoration: const InputDecoration(
//                   labelText: 'Tu nombre',
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//               GapWidgets.h16,
//               TextField(
//                 controller: lastNameController..text = user.lastName ?? '',
//                 decoration: const InputDecoration(
//                   labelText: 'Tu apellido',
//                   border: OutlineInputBorder(),
//                 ),
//               ),

//               GapWidgets.h16,
//               TextField(
//                 controller: emailController..text = user.email ?? '',
//                 decoration: const InputDecoration(
//                   labelText: 'Tu Email',
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//               GapWidgets.h16,
//               TextField(
//                 controller: celularController..text = user.celular ?? '',
//                 decoration: const InputDecoration(
//                   labelText: 'Tu Celular',
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//               GapWidgets.h16,
//               TextField(
//                 controller: cedulaRucController..text = user.cedulaRuc ?? '',
//                 decoration: const InputDecoration(
//                   labelText: 'Tu Cédula o RUC',
//                   border: OutlineInputBorder(),
//                 ),
//               ),
       
//               GapWidgets.h16,
//               TextField(
//                 controller: bioController..text = user.bio ?? '',
//                 decoration: const InputDecoration(
//                   labelText: 'Tu Biografía',
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//               GapWidgets.h16,
//               HighlightButton(
//                 onPressed: () {
//                   ref.read(
//                     editProfileStateProvider(
//                       EditProfileData(
//                           uid: user.uid,
//                           firstName: firstNameController.text,
//                           lastName: lastNameController.text,
//                           bio: bioController.text,
//                           cedulaRuc: cedulaRucController.text,
//                           celular: celularController.text,
//                           email: emailController.text,
//                           idEmpresa: '',
//                           idSucursal: '',
//                           idRol: 'Admin'),
//                     ),
//                   );
//                   AppRouter.pop(context);
//                 },
//                 text: 'Guardar Cambios',
//               ),
//             ],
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
