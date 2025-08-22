import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../sucursal/state/sucursal_state.dart';

// Nuevo provider para el punto de emisión seleccionado
final selectedPuntoEmisionProvider =
    StateProvider<String?>((ref) => null);

final modoAppProvider = StateProvider<String?>((ref) => null);

class PuntoEmisionSelectionPage extends ConsumerStatefulWidget {
  final Function(String) onPuntoEmisionSelected;
  final String sucursalId;

  const PuntoEmisionSelectionPage({super.key, 
    required this.onPuntoEmisionSelected,
    required this.sucursalId,
  });

  @override
  PuntoEmisionSelectionPageState createState() =>
      PuntoEmisionSelectionPageState();
}

class PuntoEmisionSelectionPageState
    extends ConsumerState<PuntoEmisionSelectionPage> {
  String? temporarySelectedPuntoEmisionId;

  @override
  Widget build(BuildContext context) {
    final puntosEmisionAsync =
        ref.watch(puntosEmisionBySucursalProvider(widget.sucursalId));

    return Scaffold(
      body: puntosEmisionAsync.when(
        data: (puntosEmision) {
          if (puntosEmision.isEmpty) {
            return const Center(child: Text('No hay puntos de emisión disponibles.'));
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.15),
                FadeInDown(
                  duration: const Duration(milliseconds: 500),
                  child: Text(
                    'Selecciona un Punto de Emisión',
                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onSurface,
                          fontSize: 18,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: ListView.builder(
                    itemCount: puntosEmision.length,
                    itemBuilder: (context, index) {
                      final sucursal = puntosEmision[index];
                      final isSelected =
                          sucursal.uid == temporarySelectedPuntoEmisionId;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            temporarySelectedPuntoEmisionId = sucursal.uid;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(vertical: 10),
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            gradient: isSelected
                                ? LinearGradient(
                                    colors: [
                                      Theme.of(context)
                                          .colorScheme
                                          .onTertiary
                                          .withOpacity(0.6),
                                      Theme.of(context).colorScheme.onTertiary,
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  )
                                : null,
                            color: isSelected
                                ? Theme.of(context).colorScheme.primaryContainer
                                : Theme.of(context).colorScheme.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected
                                  ? Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withOpacity(0.8)
                                  : Colors.grey.shade800,
                              width: 2.0,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: isSelected ? 10 : 5,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                sucursal.numero,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                              ),
                              Radio<String>(
                                value: sucursal.uid,
                                groupValue: temporarySelectedPuntoEmisionId,
                                onChanged: (value) {
                                  setState(() {
                                    temporarySelectedPuntoEmisionId = value;
                                  });
                                },
                                activeColor:
                                    Theme.of(context).colorScheme.onSurface,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                FadeInUp(
                  duration: const Duration(milliseconds: 500),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(bottom: 20.0),
                    child: GestureDetector(
                      onTap: temporarySelectedPuntoEmisionId == null
                          ? null
                          : () async {
                              await SharedPreferences.getInstance().then(
                                  (prefs) => prefs.setString(
                                      'selectedPuntoEmisionId',
                                      temporarySelectedPuntoEmisionId!));
                              widget.onPuntoEmisionSelected(temporarySelectedPuntoEmisionId!);
                              ref.read(selectedPuntoEmisionProvider.notifier).state = temporarySelectedPuntoEmisionId;


              //                   final prefs = await SharedPreferences.getInstance();
              //   widget.onPuntoEmisionSelected(temporarySelectedPuntoEmisionId!);
              //     prefs.setString('selectedPuntoEmisionId', temporarySelectedPuntoEmisionId!);
              // ref.read(selectedPuntoEmisionProvider.notifier).state = temporarySelectedPuntoEmisionId;

                            },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.symmetric(vertical: 15.0),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          gradient: temporarySelectedPuntoEmisionId != null
                              ? LinearGradient(
                                  colors: [
                                    Colors.amber.shade700.withOpacity(0.8),
                                    Colors.amber.shade600.withOpacity(0.8),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                )
                              : LinearGradient(
                                  colors: [
                                    Colors.amber.shade700.withOpacity(0.5),
                                    Colors.amber.shade600.withOpacity(0.5),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.amber.shade800.withOpacity(0.4),
                              offset: const Offset(0, 5),
                              blurRadius: 15,
                              spreadRadius: 1,
                            ),
                          ],
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Text(
                          'Continuar',
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge!
                              .copyWith(
                                color: Theme.of(context).colorScheme.onSurface,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) =>
            const Center(child: Text('Error al cargar puntos de emisión')),
      ),
   
    );
  }
}
