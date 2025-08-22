import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


import '../../../../domain/domain.dart';
import '../../sucursal/state/sucursal_state.dart';

class HomeSucursalCard extends ConsumerWidget {
  final String sucursalId;

  const HomeSucursalCard({
    super.key,
    required this.sucursalId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sucursalAsyncValue = ref.watch(sucursalDetailStateProvider(sucursalId));

    return sucursalAsyncValue.when(
      data: (sucursal) => _buildSucursalContent(context, sucursal),
      loading: () => _buildLoadingState(context),
      error: (error, stack) => _buildErrorState(context, error),
    );
  }

  // Método para mostrar el contenido de la tarjeta de sucursal
  Widget _buildSucursalContent(BuildContext context, Sucursal sucursal) {

    
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(
          color: context.theme.colorScheme.onTertiary,
          width: 3,
        ),
      ),
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header "EMPRESA" con fondo naranja
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
            decoration:  BoxDecoration(
              color: context.theme.colorScheme.onTertiary,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Text(
              'Sucursal',
              style: context.typography.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white, // Texto blanco
              ),
            ),
          ),
          
          // Contenido del Card
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                  Text(
                    sucursal.nombre,
                    style: context.typography.headlineSmall?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 255, 255, 255),
                    ),
                  ),
              
                  Text(
                    sucursal.direccion,
                    style: context.typography.titleMedium?.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 133, 133, 132),
                    ),
                  ),


                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Método para mostrar cada detalle de la sucursal con un ícono
  Widget _buildSucursalDetail(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey),
          const SizedBox(width: 8),
          Text("$label:", style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(value, overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }

  // Estado de carga con animación de shimmer
  Widget _buildLoadingState(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      color: Theme.of(context).cardColor,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildShimmerBox(width: 150, height: 24),
            const SizedBox(height: 16),
            Divider(color: Theme.of(context).dividerColor),
            const SizedBox(height: 8),
            _buildShimmerBox(width: 250, height: 20),
            const SizedBox(height: 8),
            _buildShimmerBox(width: 200, height: 20),
            const SizedBox(height: 8),
            _buildShimmerBox(width: 180, height: 20),
          ],
        ),
      ),
    );
  }

  // Estado de error
  Widget _buildErrorState(BuildContext context, Object error) {
    return Center(
      child: Text(
        "Error al cargar la sucursal: ${error.toString()}",
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      ),
    );
  }

  // Método helper para construir cajas de shimmer
  Widget _buildShimmerBox({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
