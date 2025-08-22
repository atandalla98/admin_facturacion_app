
import 'package:admin_facturacion_app/data/models/sucursal/sucursal_punto_emision.dart';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../../../core/core.dart';
import '../../../../domain/domain.dart';
import 'dialog_show_phone_detail.dart';

class CardSucursal extends StatelessWidget {
  final Sucursal sucursal;

  const CardSucursal({
    required this.sucursal,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FadeIn(
      child: InkWell(
        onTap: () {
          AppRouter.go(
            context,
            RouterNames.sucursalPage,
            pathParameters: {
              'idSucursal': sucursal.uid,
            },
          );
        },
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          elevation: 8,
          shadowColor: Colors.black45,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                SlideInLeft(
                  child: Text(
                    'Establecimiento: ${sucursal.establecimiento}',
                    style: context.typography.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w300,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                _buildDetailRow(context, Icons.location_on,
                    '${sucursal.direccion}, ${sucursal.ciudad}, ${sucursal.provincia}'),
                const SizedBox(height: 5),
                _buildDetailRow(context, Icons.phone, sucursal.celular),
                const SizedBox(height: 10),
                _buildPuntosEmision(context, sucursal.puntosEmision),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SlideInLeft(
          child: Text(
            sucursal.nombre,
            style: context.typography.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
  
        BounceInDown(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton.filledTonal(
                  style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                    Color.fromARGB(255, 78, 160, 81),
                  )),
                  onPressed: () {
                    dialogShowPhoneDetail(context, sucursal.celular);
                  },
                  icon: const Icon(Icons.perm_phone_msg_rounded)),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildDetailRow(BuildContext context, IconData icon, String detail) {
    return Row(
      children: [
        Icon(
          icon,
          color: Theme.of(context).iconTheme.color,
          size: 20,
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            detail,
            style: context.typography.bodyMedium?.copyWith(
              fontSize: 12,
              color: Theme.of(context).textTheme.headlineMedium?.color,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildPuntosEmision(
      BuildContext context, List<SucursalPuntoEmisionDataModel> puntosEmision) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Puntos de Emisión:',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.headlineMedium?.color,
          ),
        ),
        Wrap(
          spacing: 6,
          children: puntosEmision.map((punto) {
            return ZoomIn(
              child: Chip(
                label: Text(punto.numero.toString(),
                    style: context.typography.bodyMedium?.copyWith()),
                backgroundColor: Theme.of(context).chipTheme.backgroundColor,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // Widget _buildEnabledStatus() {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.end,
  //     children: [
  //       Text(
  //         sucursal.isEnabled ? 'Habilitada' : 'Deshabilitada',
  //         style: TextStyle(
  //           fontWeight: FontWeight.bold,
  //           color: sucursal.isEnabled ? Colors.green : Colors.red,
  //         ),
  //       ),
  //     ],
  //   );
  // }
}
