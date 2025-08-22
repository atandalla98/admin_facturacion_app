import 'package:flutter/material.dart';
import '../../../../core/core.dart';
import '../../settings/model/menu_config.dart';

final List<MenuConfig> menuItemsConfigSRI = [
  MenuConfig(
    label: 'Tipo Emisión',
    icon: Icons.verified_rounded,
    route: RouterNames
        .tipoEmisionListScreen, // Asegúrate de que esta ruta esté definida en tu router
  ),
  MenuConfig(
    label: 'Tipo Ambiente',
    icon: Icons.verified_rounded,
    route: RouterNames
        .tipoAmbienteListScreen, // Asegúrate de que esta ruta esté definida en tu router
  ),
  MenuConfig(
    label: 'Tipo Comprobante',
    icon: Icons.verified_rounded,
    route: RouterNames
        .tipoComprobanteListScreen, // Asegúrate de que esta ruta esté definida en tu router
  ),
  MenuConfig(
    label: 'Formas Pago',
    icon: Icons.verified_rounded,
    route: RouterNames
        .formaPagoListScreen, // Asegúrate de que esta ruta esté definida en tu router
  ),
    MenuConfig(
    label: 'Comprobantes Eléctronicos',
    icon: Icons.verified_rounded,
    route: RouterNames
        .comprobanteElectronicoCreateScreen, // Asegúrate de que esta ruta esté definida en tu router
  ),
];
