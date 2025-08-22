
import 'package:flutter/material.dart';
import '../../../../../core/core.dart';

class MenuImpuestosProductosPage extends StatelessWidget {
  const MenuImpuestosProductosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonPageScaffold(
      title: 'Selecciona una opción',
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            _buildCard(
              context,
              title: 'Tipo',
              icon: Icons.account_balance_wallet_outlined,
              gradientColors: [context.theme.colorScheme.onPrimary, Colors.cyanAccent.shade700],
              onTap: () {
                // Acción al tocar el card de Impuestos
                AppRouter.go(
                  context,
                  RouterNames.sriImpuestosPage,
                );
              },
            ),
            const SizedBox(width: 20),
            _buildCard(
              context,
              title: 'Impuesto',
              icon: Icons.shopping_cart_outlined,
              gradientColors: [context.theme.colorScheme.onTertiary, Colors.deepPurpleAccent.withOpacity(0.5)],
              onTap: () {
                // Acción al tocar el card de Producto Impuesto
                 AppRouter.go(
                  context,
                  RouterNames.productosImpuestosPage,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required List<Color> gradientColors,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: gradientColors.last.withOpacity(0.6),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: 40,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: context.typography.headlineMedium?.copyWith(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
