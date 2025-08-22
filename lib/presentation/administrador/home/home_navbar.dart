
// import 'package:flutter/material.dart';

// class HomeBavbar extends StatelessWidget {
//   static const name = 'admin-home-screen';
//   final int pageIndex;

//   const HomeBavbar({super.key, required this.pageIndex});

//   final viewRoutes = const [
//     HomePageScreen(),
//     FranquiciadoScreen(), 
//     PremiosScreen(),
//     EquiposScreen(),
//     LocalScreen()
//   ];

//    @override
//   Widget build(BuildContext context) {
//     final scaffoldKey = GlobalKey<ScaffoldState>();
//     final textStyles = Theme.of(context).textTheme;
//     final colors = Theme.of(context).colorScheme;
//     final appBarTheme = Theme.of(context).appBarTheme;

//     return Scaffold(
//       drawer: SideMenu(scaffoldKey: scaffoldKey),
//       appBar: AppBar(
//         backgroundColor: colors.primary,
//         toolbarHeight: 60.0,
//         centerTitle: true,
//         title: Column(
//           children: [
//             Text(
//               "Café al Paso",
//               style: appBarTheme.titleTextStyle ??
//                   textStyles.titleMedium!.copyWith(
//                       fontWeight: FontWeight.bold, color: colors.primary),
//             ),
//             // Text(
//             //   "Administración",
//             //   style: appBarTheme.titleTextStyle!.copyWith(fontSize: 12),
//             // ),
//           ],
//         ),
//         actions: [

//           IconButton(
//               onPressed: () {
//                 context.push('/configuraciones');
//                 //GoRouter.of(context).push('/configuraciones');
//               },
//               icon: const Icon(Icons.settings_rounded)
//           ),
//           IconButton(
//               onPressed: () {
//                 context.push('/franquiciado/0');
//                 //GoRouter.of(context).push('/configuraciones');
//               },
//               icon: const Icon(Icons.blinds_outlined)
//           ),
//           IconButton(
//               onPressed: () {
//                 context.push('/admin_usuarios');
//                 //GoRouter.of(context).push('/configuraciones');
//               },
//               icon: const Icon(Icons.person)
//           ),
//         ],
//         iconTheme: appBarTheme.iconTheme,
//       ),
//       body: DoubleBackToCloseApp(
//         snackBar: SnackBar( 
//             content: Text('Toca nuevamente para salir de la aplicación 🥲', style: textStyles.labelSmall!.copyWith(color: Colors.white,),),
//           ),
//         child: IndexedStack(
//           index: pageIndex,
//           children: viewRoutes,
//         ),
//       ),
//       //bottomNavigationBar: CustomBottomNavigation( currentIndex: pageIndex ),
//     );
//   }
// }