import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/producto_provider.dart';
import '../provider/promocion_provider.dart'; // Ajusta el path según tu proyecto

class PromotionListScreen extends ConsumerWidget {
  const PromotionListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final promotions = ref.watch(promotionsProvider);
    final productos = ref.watch(productsComboProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Promociones'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              AppRouter.go(context, RouterNames.promocionPage);

            },
          ),
        ],
      ),
      body: promotions.isEmpty
          ? const Center(child: Text('No hay promociones disponibles'))
          : ListView.builder(
              itemCount: promotions.length,
              itemBuilder: (context, index) {
                final promotion = promotions[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(promotion.imageUrl),
                      onBackgroundImageError: (_, __) =>
                          const Icon(Icons.local_offer),
                    ),
                    title: Text(promotion.name),
                    subtitle: Text(promotion.description),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        ref
                            .read(promotionsProvider.notifier)
                            .deletePromotion(promotion.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Promoción eliminada')),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
