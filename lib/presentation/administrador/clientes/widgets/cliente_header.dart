import 'package:admin_facturacion_app/core/design/context_helper.dart';
import 'package:flutter/material.dart';

import '../../../../domain/domain.dart';

class ClienteHeader extends StatelessWidget {
  const ClienteHeader({
    super.key,
    required this.cliente,
    this.onDelete,
    this.showEstado = true
  });

  final Cliente cliente;
  final VoidCallback? onDelete;
  final bool showEstado;

  @override
  Widget build(BuildContext context) {
    
    // final theme = Theme.of(context);

    return Row(
      children: [
        // Nombre Comercial del Cliente
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${cliente.nombre} ${cliente.apellido}',
                style: context.typography.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 14
                ),
              ),
              
            
              Text(
                cliente.correo.isNotEmpty ? cliente.correo : 'Ingresa un correo',
                style: context.typography.bodyMedium?.copyWith(
                  fontSize: 12,
                  color: Colors.grey,
                  fontWeight: FontWeight.w400,
                ),
              ),
            
            ],
          ),
        ),
        // Icono de Cliente Internacional
        if(showEstado)
        if (cliente.isEnabled)
        Container(
          decoration: BoxDecoration(
            color: cliente.isEnabled ? const Color.fromARGB(255, 56, 146, 59): const Color.fromARGB(255, 171, 31, 21),
            borderRadius: const BorderRadius.all(Radius.circular(10))
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(cliente.isEnabled ? 'A' : 'I', style: context.typography.bodyMedium?.copyWith(fontWeight: FontWeight.bold, fontSize: 12),),
          ),
        )
          
      ],
    );
  }
}
