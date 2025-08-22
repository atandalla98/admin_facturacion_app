
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core.dart';
import 'model/provincia.dart';
import 'provincias_ciudades.dart';
import 'state/provincia_state.dart';


class ProvinciasPage extends ConsumerWidget {
  const ProvinciasPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provinciasAsyncValue = ref.watch(provinciasStreamProvider);

    return CommonPageScaffold(
      title: 'Provincias y Ciudades',
      actions: const [
        GuardarProvinciasButton()
      ],
      child: provinciasAsyncValue.when(
        data: (provincias) {
          return ListView.builder(
            itemCount: provincias.length,
            itemBuilder: (context, index) {
              final provincia = provincias[index];
              return ProvinciaCard(provincia: provincia);
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            const Center(child: Text('Error al cargar datos')),
      ),
    );
  }
}

class ProvinciaCard extends StatefulWidget {
  final Provincia provincia;

  const ProvinciaCard({super.key, required this.provincia});

  @override
  ProvinciaCardState createState() => ProvinciaCardState();
}

class ProvinciaCardState extends State<ProvinciaCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 8.0),
      elevation: 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: ExpansionTile(
        
        title: Row(
          children: [
            const Icon(Icons.location_city, color: Colors.teal),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                widget.provincia.nombre,
                style: context.typography.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        initiallyExpanded: isExpanded,
        onExpansionChanged: (expanded) {
          setState(() {
            isExpanded = expanded;
          });
        },
        children: widget.provincia.ciudades
            .map((ciudad) => ListTile(
                  leading: const Icon(Icons.location_on, color: Colors.grey),
                  title: Text(ciudad, style: context.typography.headlineMedium?.copyWith(fontSize: 14),), // Quitamos el Expanded aquí
                ))
            .toList(),
      ),
    );
  }
}