import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/core.dart';
import '../../empresa/state/empresa_state.dart';
import '../../sucursal/state/sucursal_state.dart';

import 'package:animate_do/animate_do.dart';

final selectedEmpresaProvider = StateProvider<String?>((ref) => null);

class EmpresaSelectionPage extends ConsumerStatefulWidget {
  final Function(String) onEmpresaSelected;

  const EmpresaSelectionPage({super.key, required this.onEmpresaSelected});

  @override
  EmpresaSelectionPageState createState() => EmpresaSelectionPageState();
}

class EmpresaSelectionPageState extends ConsumerState<EmpresaSelectionPage> {
  String? temporarySelectedEmpresaId;
  bool showAddSucursalButton = false;

  Future<bool> _hasSucursales(String empresaId) async {
    final sucursales =
        await ref.read(sucursalesByEmpresaStateProvider(empresaId).future);
    return sucursales.isNotEmpty;
  }

  void _onContinue() async {
    if (temporarySelectedEmpresaId == null) return;

    final hasSucursales = await _hasSucursales(temporarySelectedEmpresaId!);
    if (!hasSucursales) {
      setState(() {
        showAddSucursalButton = true;
      });
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'La empresa seleccionada no tiene sucursales asignadas.',
            // ignore: use_build_context_synchronously
            style: TextStyle(color: Theme.of(context).colorScheme.onError),
          ),
          // ignore: use_build_context_synchronously
          backgroundColor: Theme.of(context).colorScheme.error,
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }

    ref.read(selectedEmpresaProvider.notifier).state =
        temporarySelectedEmpresaId;
    await SharedPreferences.getInstance().then((prefs) =>
        prefs.setString('selectedEmpresaId', temporarySelectedEmpresaId!));
    widget.onEmpresaSelected(temporarySelectedEmpresaId!);
  }

  @override
  Widget build(BuildContext context) {
    final empresasAsync = ref.watch(empresasByUserStateProvider);

    return Scaffold(
      body: empresasAsync.when(
        data: (empresas) {
          if (empresas.isEmpty) {
            return const Center(child: Text('No tienes empresas asignadas.'));
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.15),
                FadeInDown(
                  duration: const Duration(milliseconds: 500),
                  child: Text(
                    'Selecciona una empresa',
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
                    itemCount: empresas.length,
                    itemBuilder: (context, index) {
                      final empresa = empresas[index];
                      final isSelected =
                          empresa.uid == temporarySelectedEmpresaId;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            temporarySelectedEmpresaId = empresa.uid;
                            showAddSucursalButton = false;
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
                                empresa.nombreComercial,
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
                                value: empresa.uid,
                                groupValue: temporarySelectedEmpresaId,
                                onChanged: (value) {
                                  setState(() {
                                    temporarySelectedEmpresaId = value;
                                    showAddSucursalButton = false;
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
                // Espacio para el botón "Añadir Sucursal" si es necesario
                if (showAddSucursalButton)
                  FadeIn(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 10.0),
                      child: GestureDetector(
                        onTap: () {
                          // Acción para añadir una nueva sucursal
                          AppRouter.go(
                            context,
                            RouterNames.sucursalPage,
                            pathParameters: {
                              'idSucursal': 'new',
                            },
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 30),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.grey.shade800.withOpacity(0.5),
                                Colors.grey.shade900..withOpacity(0.5),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.4),
                                offset: const Offset(0, 4),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          child: Container(
                            padding: EdgeInsets.zero,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add_rounded),
                                Text(
                                  'Añadir Sucursal',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge!
                                      .copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                // Botón "Continuar"
                FadeInUp(
                  duration: const Duration(milliseconds: 500),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(bottom: 20.0),
                    child: GestureDetector(
                      onTap: _onContinue,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.symmetric(vertical: 15.0),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          gradient: temporarySelectedEmpresaId != null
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
            const Center(child: Text('Error al cargar empresas')),
      ),
    );
  }
}
