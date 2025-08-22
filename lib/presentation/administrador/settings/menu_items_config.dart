import 'package:flutter/material.dart';

import '../../../core/core.dart';
import 'model/menu_config.dart';

final List<MenuConfig> menuItemsConfig = [
  MenuConfig(
    label: 'Clientes',
    icon: Icons.person_rounded,
    route: RouterNames
        .clientesPage, // Asegúrate de que esta ruta esté definida en tu router
  ),

  MenuConfig(
    label: 'Productos',
    icon: Icons.shopping_bag_rounded,
    route: RouterNames
        .productosPage, // Asegúrate de que esta ruta esté definida en tu router
  ),

  MenuConfig(
    label: 'Promociones',
    icon: Icons.card_giftcard_rounded,
    route: RouterNames
        .promocionesPage, // Asegúrate de que esta ruta esté definida en tu router
  ),

  // MenuConfig(
  //   label: 'Impuestos',
  //   icon: Icons.calculate_rounded,
  //   route: RouterNames.menuProductoImpuestoPage, // Asegúrate de que esta ruta esté definida en tu router
  // ),

  MenuConfig(
    label: 'Sucursales',
    icon: Icons.blinds_closed_outlined,
    route: RouterNames.sucursalesPage,
  ),

  MenuConfig(
    label: 'Identificaciones',
    icon: Icons.assignment_ind_rounded,
    route: RouterNames.identificacionesPage,
  ),

  MenuConfig(
    label: 'Provincias',
    icon: Icons.location_city_rounded,
    route: RouterNames.provinciasPage,
  ),

  MenuConfig(
    label: 'Usuarios',
    icon: Icons.groups_2_rounded,
    route: RouterNames.usuariosPage,
  ),

  MenuConfig(
    label: 'Roles',
    icon: Icons.security_rounded,
    route: RouterNames.usuarioRolesPage,
  ),

  MenuConfig(
    label: 'Configuracion SRI',
    icon: Icons.security_rounded,
    route: RouterNames.menuConfigScreenSRI,
  ),

  MenuConfig(
    label: 'Impresoras',
    icon: Icons.print_rounded,
    route: RouterNames
        .impresoraSettingPage, // Asegúrate de que esta ruta esté definida en tu router
  ),
];
