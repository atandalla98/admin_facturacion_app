import 'package:admin_facturacion_app/data/data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/promotion.dart';
import '../provider/producto_provider.dart';
import '../provider/promocion_provider.dart';

class AddPromotionScreen extends ConsumerStatefulWidget {
  const AddPromotionScreen({super.key});

  @override
  _AddPromotionScreenState createState() => _AddPromotionScreenState();
}

class _AddPromotionScreenState extends ConsumerState<AddPromotionScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _discountController = TextEditingController();
  List<ProductoDataModel> _selectedProducts = [];

  @override
  Widget build(BuildContext context) {
    final products = ref.watch(productsComboProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Crear Promoción')),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(labelText: 'Nombre de la Promoción'),
              validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
            ),
            TextFormField(
              controller: _descriptionController,
              decoration: InputDecoration(labelText: 'Descripción'),
              validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
            ),
            TextFormField(
              controller: _discountController,
              decoration: InputDecoration(labelText: 'Descuento (%)'),
              keyboardType: TextInputType.number,
              validator: (value) => value!.isEmpty ? 'Campo requerido' : null,
            ),
            Expanded(
              child: products.isEmpty
                  ? Center(child: Text('Cargando productos...'))
                  : ListView.builder(
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        final product = products[index];
                        return CheckboxListTile(
                          title: Text(product.nombre),
                          subtitle: Text('\$${product.precio}'),
                          value: _selectedProducts.contains(product),
                          onChanged: (isSelected) {
                            setState(() {
                              if (isSelected ?? false) {
                                _selectedProducts.add(product);
                              } else {
                                _selectedProducts.remove(product);
                              }
                            });
                          },
                        );
                      },
                    ),
            ),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  final newPromotion = Promotion(
                    id: '',
                    name: _nameController.text,
                    description: _descriptionController.text,
                    discount: double.parse(_discountController.text),
                    products: _selectedProducts.map((p) => p.uid).toList(),
                    validFrom: DateTime.now(),
                    validTo: DateTime.now().add(Duration(days: 30)),
                    isActive: true,
                    type: 'Combo',
                    imageUrl: 'https://via.placeholder.com/150',
                  );
                  ref.read(promotionsProvider.notifier).addPromotion(newPromotion);
                  Navigator.pop(context);
                }
              },
              child: Text('Guardar Promoción'),
            ),
          ],
        ),
      ),
    );
  }
}