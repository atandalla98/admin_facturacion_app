import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../sucursal/state/sucursal_state.dart';

final selectedSucursalProvider = StateProvider<String?>((ref) => null);


class SucursalSelectionPage extends ConsumerStatefulWidget {
  final Function(String) onSucursalSelected;
  final String empresaId; // Id de la empresa seleccionada

  const SucursalSelectionPage({
    super.key,
    required this.onSucursalSelected,
    required this.empresaId,
  });

  @override
  SucursalSelectionPageState createState() => SucursalSelectionPageState();
}

class SucursalSelectionPageState extends ConsumerState<SucursalSelectionPage> {
  String? temporarySelectedSucursalId;

  @override
  Widget build(BuildContext context) {
    final sucursalesAsync = ref.watch(sucursalesByEmpresaStateProvider(widget.empresaId));
    final selectedSucursalId = ref.watch(selectedSucursalProvider);

    return Scaffold(
      body: sucursalesAsync.when(
        data: (sucursales) {
          if (sucursales.isEmpty) {
            return Center(child: Text('No hay sucursales disponibles.'));
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.15),
                FadeInDown(
                  duration: const Duration(milliseconds: 500),
                  child: Text(
                    'Selecciona una sucursal',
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
                    itemCount: sucursales.length,
                    itemBuilder: (context, index) {
                      final sucursal = sucursales[index];
                      final isSelected = sucursal.uid == temporarySelectedSucursalId;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            temporarySelectedSucursalId = sucursal.uid;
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
                                      Theme.of(context).colorScheme.onTertiary.withOpacity(0.6),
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
                                  ? Theme.of(context).colorScheme.onSurface.withOpacity(0.8)
                                  : Colors.grey.shade800,
                              width: 2.0,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: isSelected ? 10 : 5,
                                offset: Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                sucursal.nombre,
                                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                                      color: Theme.of(context).colorScheme.onSurface,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                              ),
                              Radio<String>(
                                value: sucursal.uid,
                                groupValue: temporarySelectedSucursalId,
                                onChanged: (value) {
                                  setState(() {
                                    temporarySelectedSucursalId = value;
                                  });
                                },
                                activeColor: Theme.of(context).colorScheme.onSurface,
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
                      onTap: temporarySelectedSucursalId == null
                          ? null
                          : () async {
                              ref.read(selectedSucursalProvider.notifier).state = temporarySelectedSucursalId;
                              await SharedPreferences.getInstance().then(
                                  (prefs) => prefs.setString(
                                      'selectedSucursalId', temporarySelectedSucursalId!));
                              widget.onSucursalSelected(temporarySelectedSucursalId!);
                            },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.symmetric(vertical: 15.0),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          gradient: temporarySelectedSucursalId != null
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
                              offset: Offset(0, 5),
                              blurRadius: 15,
                              spreadRadius: 1,
                            ),
                          ],
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Text(
                          'Continuar',
                          style: Theme.of(context).textTheme.labelLarge!.copyWith(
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
        error: (error, _) => const Center(child: Text('Error al cargar sucursales')),
      ),
    );
  }
}
