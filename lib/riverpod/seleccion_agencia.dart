import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:async';

import 'campo_identificacion.dart';
import 'persona/identificacion_persona_screen.dart';
import 'persona_encargada.dart';

// Modelo de Agencia
class Agency {
  final String id;
  final String establecimientoSri;
  final String nombreAgencia;
  final String sriPunto;

  Agency({
    required this.id,
    required this.establecimientoSri,
    required this.nombreAgencia,
    required this.sriPunto,
  });

  factory Agency.fromJson(String key, Map<String, dynamic> json) {
    return Agency(
      id: key,
      establecimientoSri: json['establecimientoSri'],
      nombreAgencia: json['nombreAgencia'],
      sriPunto: json['puntoEmision']['sriPunto'],
    );
  }
}

// Simulación de un servicio que obtiene agencias


class AgencyService {
  final DatabaseReference _database = FirebaseDatabase.instance.ref();

  Future<List<Agency>> fetchAgencies() async {
    final snapshot = await _database.child('informacion/agencias').get();
    if (snapshot.exists) {
      final data = Map<String, dynamic>.from(snapshot.value as Map);
      return data.entries.map((entry) => Agency.fromJson(entry.key, Map<String, dynamic>.from(entry.value))).toList();
    } else {
      return [];
    }
  }
}




// Provider del servicio de agencias
final agencyServiceProvider = Provider((ref) => AgencyService());

// Provider para obtener la lista de agencias
final agencyListProvider = FutureProvider<List<Agency>>((ref) async {
  final service = ref.read(agencyServiceProvider);
  return service.fetchAgencies();
});

// Provider para la agencia seleccionada
final selectedAgencyProvider = StateProvider<Agency?>((ref) => null);

class SelectAgencyScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final agenciesAsync = ref.watch(agencyListProvider);
    final selectedAgency = ref.watch(selectedAgencyProvider);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(title: const Text('Selecciona una Agencia')),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.1, vertical: 20),
        child: Column(
          children: [
            const Text(
              'Selecciona una agencia',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: agenciesAsync.when(
                data: (agencies) => Center(
                  child: GridView.builder(
                    shrinkWrap: true,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1.5,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                    ),
                    itemCount: agencies.length,
                    itemBuilder: (context, index) {
                      final agency = agencies[index];
                      final isSelected = selectedAgency == agency;
                      return GestureDetector(
                        onTap: () {
                          ref.read(selectedAgencyProvider.notifier).state = agency;
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => IdentificacionPersonaScreen(),
                            ),
                          );
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeInOut,
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.blueAccent : Colors.grey[300],
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: isSelected
                                ? [BoxShadow(color: Colors.blueAccent.withOpacity(0.5), blurRadius: 10, spreadRadius: 2)]
                                : [],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.business, size: size.width * 0.08, color: isSelected ? Colors.white : Colors.black54),
                              const SizedBox(height: 10),
                              Text(
                                agency.nombreAgencia,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: size.width * 0.025,
                                  fontWeight: FontWeight.bold,
                                  color: isSelected ? Colors.white : Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(child: Text('Error: $error')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
