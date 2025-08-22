
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomBottomNavigation extends StatelessWidget {

  final int currentIndex;

  const CustomBottomNavigation({
    super.key, 
    required this.currentIndex
  });

  void onItemTapped( BuildContext context, int index ) {
    if (currentIndex == index && index == 0) {
    // Si ya estás en HomePageScreen, no hagas nada
    return;
  }
    switch(index) {
      case 0:
        context.go('/home/0');
        break;
      
      case 1:
        context.go('/home/1');
        break;

      case 2:
        context.go('/home/2');
        break;

      case 3:
        context.go('/home/3');
        break;

      case 4:
        context.go('/home/4');
        break;
    }
  }

  
@override
Widget build(BuildContext context) {

final Color primaryColor = Theme.of(context).colorScheme.primary;

BottomNavigationBarItem _createNavItem({
  required IconData icon,
  required String label,
  required bool isSelected,
}) {
  return BottomNavigationBarItem(
    icon: Stack(
      clipBehavior: Clip.none, // Asegúrate de que la barra pueda extenderse fuera del área del ícono
      children: [
        Icon(icon),
        Positioned(
          top: -3, // Ajusta este valor para posicionar la línea en el borde superior
          left: 0,
          right: 0,
          child: Container(
            height: 3,
            color: isSelected ? primaryColor : Colors.grey.shade300, // Color de la línea
          ),
        ),
      ],
    ),
    label: label,
  );
}






  return Theme(
    data: Theme.of(context).copyWith(
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        
        backgroundColor: Colors.white,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        selectedIconTheme: IconThemeData(color: primaryColor),
        unselectedIconTheme: const IconThemeData(color: const Color.fromARGB(255, 103, 103, 103)),
        selectedLabelStyle: TextStyle(
          
          fontWeight: FontWeight.bold,
          fontSize: 10,
          fontFamily: Theme.of(context).textTheme.labelSmall!.fontFamily),
        unselectedLabelStyle: TextStyle(
          color: Colors.black87,
          fontSize: 10,
          fontFamily: Theme.of(context).textTheme.labelSmall!.fontFamily),
      ),
    ),
    child: BottomNavigationBar(
      iconSize: 35,
      type: BottomNavigationBarType.fixed,
      currentIndex: currentIndex,
      onTap: (value) => onItemTapped(context, value),
      elevation: 0,
      items: [
        _createNavItem(
          icon: Icons.home_rounded,
          label: 'Inicio',
          isSelected: currentIndex == 0,
        ),
        _createNavItem(
          icon: Icons.people_alt_rounded,
          label: 'Franquiciado',
          isSelected: currentIndex == 1,
        ),
        _createNavItem(
          icon: Icons.card_giftcard_rounded,
          label: 'Premios',
          isSelected: currentIndex == 2,
        ),
        _createNavItem(
          icon: Icons.coffee_maker_rounded,
          label: 'Equipo',
          isSelected: currentIndex == 3,
        ),
        _createNavItem(
          icon: Icons.store_mall_directory_rounded,
          label: 'Locales',
          isSelected: currentIndex == 4,

        ),
      ],

    ),
  );
}


}



// class CustomBottomNavigation extends StatelessWidget {
//   final int currentIndex;
//   final Function(int) onTap;

//   const CustomBottomNavigation({
//     super.key, 
//     required this.currentIndex,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return CurvedNavigationBar(
//       index: currentIndex,
//       height: 60.0,
//       items: const [
//         Icon(Icons.home_rounded, size: 30, color: Colors.white),
//         Icon(Icons.people_alt_rounded, size: 30, color: Colors.white),
//         Icon(Icons.card_giftcard_rounded, size: 30, color: Colors.white),
//         Icon(Icons.coffee_maker_rounded, size: 30, color: Colors.white),
//         Icon(Icons.store_mall_directory_rounded, size: 30, color: Colors.white),
//       ],
//       color: theme.colorScheme.primary,
//       buttonBackgroundColor: theme.colorScheme.primary,
//       backgroundColor: theme.colorScheme.background,
//       animationCurve: Curves.easeInOut,
//       animationDuration: const Duration(milliseconds: 300),
//       onTap: onTap,
//       letIndexChange: (index) => true,
//     );
//   }
// }



// class CustomBottomNavigation extends StatelessWidget {
//   final int currentIndex;
//   final Function(int) onTap;

//   const CustomBottomNavigation({
//     super.key, 
//     required this.currentIndex,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return BottomNavigationBar(
//       selectedFontSize: 16,
//       selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, fontFamily: theme.textTheme.labelSmall!.fontFamily),
//       unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w500, fontSize: 14, fontFamily: theme.textTheme.labelSmall!.fontFamily),
      
//       currentIndex: currentIndex,
//       onTap: onTap,
//       elevation: 5,
//       selectedItemColor: theme.colorScheme.primary,
//       unselectedItemColor: theme.disabledColor,
//       backgroundColor: theme.colorScheme.background,
//       useLegacyColorScheme: true,

//       type: BottomNavigationBarType.fixed,
//       showUnselectedLabels: true,
//       items: const [
//         BottomNavigationBarItem(
//           icon: Icon(Icons.home_max),
//           activeIcon: Icon(Icons.home),
//           label: 'Home',
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.label_outline),
//           activeIcon: Icon(Icons.label),
//           label: 'Regalos',
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.favorite_outline),
//           activeIcon: Icon(Icons.favorite),
//           label: 'Favoritos',
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.favorite_outline),
//           activeIcon: Icon(Icons.favorite),
//           label: 'Favoritos',
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.favorite_outline),
//           activeIcon: Icon(Icons.favorite),
//           label: 'Favoritos',
//         ),
//       ],
//     );
//   }
// }
