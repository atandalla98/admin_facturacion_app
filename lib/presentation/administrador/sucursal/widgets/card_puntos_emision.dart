import 'package:admin_facturacion_app/core/design/context_helper.dart';
import 'package:admin_facturacion_app/presentation/shared/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../data/data.dart';
import '../../../../domain/domain.dart';
import '../state/form/sucursal_form_provider.dart';

class CardPuntosEmision extends ConsumerStatefulWidget {
  final Sucursal sucursal;

  const CardPuntosEmision({super.key, required this.sucursal});

  @override
  CardPuntosEmisionState createState() => CardPuntosEmisionState();
}

class CardPuntosEmisionState extends ConsumerState<CardPuntosEmision> {
  late TextEditingController numeroController;
  final Map<String, bool> editModeMap = {};
  @override
  void initState() {
    super.initState();
    numeroController = TextEditingController();

    // Verifica si existen puntos de emisión y agrega el predeterminado si no hay ninguno
    final sucursalFormNotifier =
        ref.read(sucursalFormProvider(widget.sucursal).notifier);
    final puntosEmision =
        ref.read(sucursalFormProvider(widget.sucursal)).puntosEmision;

    if (puntosEmision.isEmpty) {
      final puntoEmisionDefault = SucursalPuntoEmisionDataModel(
        uid: const Uuid().v4(),
        modoApp: 'Movil',
        numero: '001', // Número predeterminado
        secuencial: '1', // Secuencia inicial predeterminada
        isEnabled: true, // Puedes ajustar si quieres que esté habilitado o no
        timestamp: DateTime.now(),
      );
      sucursalFormNotifier.agregarPuntoEmision(puntoEmisionDefault);
    }
  }

  @override
  void dispose() {
    numeroController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sucursalFormNotifier =
        ref.watch(sucursalFormProvider(widget.sucursal).notifier);
    final puntosEmision =
        ref.watch(sucursalFormProvider(widget.sucursal)).puntosEmision;
    final isReadyForPuntosEmision =
        ref.watch(isReadyForPuntosEmisionProvider(widget.sucursal));
    final sucursalForm = ref.watch(sucursalFormProvider(widget.sucursal));
    final isEditingMap = ref.watch(editModeProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isReadyForPuntosEmision) ...[
          Card(
            child: Column(
              children: puntosEmision.map((puntoEmision) {
                final isEditing = isEditingMap[puntoEmision.uid] ?? false;

                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        flex: 6,
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                'Punto de emisión (${puntoEmision.modoApp == 'Movil' ? 'Movil)' : 'POS)'}',
                                                style: context
                                                    .typography.headlineMedium
                                                    ?.copyWith(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.bold),
                                              ),
                                            ],
                                          ),
                                          Text(
                                            'Modo: ${puntoEmision.modoApp == 'Movil' ? 'Movil' : 'POS'}',
                                            style:
                                                context.typography.bodyMedium,
                                          ),
                                          Text(
                                            'Secuencial ${puntoEmision.secuencial}',
                                            style:
                                                context.typography.bodyMedium,
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      Text(
                                        puntoEmision.numero,
                                        style: context.typography.headlineMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                  if (isEditing)
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 8.0),
                                          child: Text(
                                            'Seleccione un modo de aplicación para el punto de venta:',
                                            style: context.typography.bodyMedium
                                                ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onSurface,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            // Botón para 'Movil'
                                            GestureDetector(
                                              onTap: () {
                                                if (puntoEmision.modoApp !=
                                                    'Movil') {
                                                  sucursalFormNotifier
                                                      .editarPuntoEmision(
                                                    puntoEmision.copyWith(
                                                        modoApp: 'Movil'),
                                                  );
                                                }
                                              },
                                              child: AnimatedContainer(
                                                duration: const Duration(
                                                    milliseconds: 300),
                                                curve: Curves.easeInOut,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  gradient: puntoEmision
                                                              .modoApp ==
                                                          'Movil'
                                                      ? LinearGradient(
                                                          colors: [
                                                            Colors
                                                                .blue.shade400,
                                                            Colors.purple
                                                                .shade400,
                                                          ],
                                                          begin:
                                                              Alignment.topLeft,
                                                          end: Alignment
                                                              .bottomRight,
                                                        )
                                                      : LinearGradient(
                                                          colors: [
                                                            Colors
                                                                .grey.shade300,
                                                            Colors
                                                                .grey.shade400,
                                                          ],
                                                          begin:
                                                              Alignment.topLeft,
                                                          end: Alignment
                                                              .bottomRight,
                                                        ),
                                                  boxShadow: puntoEmision
                                                              .modoApp ==
                                                          'Movil'
                                                      ? [
                                                          BoxShadow(
                                                            color: Colors.blue
                                                                .withOpacity(
                                                                    0.3),
                                                            offset:
                                                                const Offset(
                                                                    0, 4),
                                                            blurRadius: 10.0,
                                                          )
                                                        ]
                                                      : [],
                                                ),
                                                padding:
                                                    const EdgeInsets.all(12),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Icon(
                                                      Icons
                                                          .phone_android_rounded,
                                                      size: 30,
                                                      color: puntoEmision
                                                                  .modoApp ==
                                                              'Movil'
                                                          ? Colors.white
                                                          : Colors.black54,
                                                    ),
                                                    const SizedBox(height: 4),
                                                    Text(
                                                      'Movil',
                                                      style: TextStyle(
                                                        color: puntoEmision
                                                                    .modoApp ==
                                                                'Movil'
                                                            ? Colors.white
                                                            : Colors.black54,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 16),
                                            // Botón para 'POS'
                                            GestureDetector(
                                              onTap: () {
                                                if (puntoEmision.modoApp !=
                                                    'POS') {
                                                  sucursalFormNotifier
                                                      .editarPuntoEmision(
                                                    puntoEmision.copyWith(
                                                        modoApp: 'POS'),
                                                  );
                                                }
                                              },
                                              child: AnimatedContainer(
                                                duration: const Duration(
                                                    milliseconds: 300),
                                                curve: Curves.easeInOut,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  gradient: puntoEmision
                                                              .modoApp ==
                                                          'POS'
                                                      ? LinearGradient(
                                                          colors: [
                                                            Colors
                                                                .green.shade400,
                                                            Colors.orange
                                                                .shade400,
                                                          ],
                                                          begin:
                                                              Alignment.topLeft,
                                                          end: Alignment
                                                              .bottomRight,
                                                        )
                                                      : LinearGradient(
                                                          colors: [
                                                            Colors
                                                                .grey.shade300,
                                                            Colors
                                                                .grey.shade400,
                                                          ],
                                                          begin:
                                                              Alignment.topLeft,
                                                          end: Alignment
                                                              .bottomRight,
                                                        ),
                                                  boxShadow: puntoEmision
                                                              .modoApp ==
                                                          'POS'
                                                      ? [
                                                          BoxShadow(
                                                            color: Colors.green
                                                                .withOpacity(
                                                                    0.3),
                                                            offset:
                                                                const Offset(
                                                                    0, 4),
                                                            blurRadius: 10.0,
                                                          )
                                                        ]
                                                      : [],
                                                ),
                                                padding:
                                                    const EdgeInsets.all(12),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Icon(
                                                      Icons.point_of_sale,
                                                      size: 30,
                                                      color: puntoEmision
                                                                  .modoApp ==
                                                              'POS'
                                                          ? Colors.white
                                                          : Colors.black54,
                                                    ),
                                                    const SizedBox(height: 4),
                                                    Text(
                                                      'POS',
                                                      style: TextStyle(
                                                        color: puntoEmision
                                                                    .modoApp ==
                                                                'POS'
                                                            ? Colors.white
                                                            : Colors.black54,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 16),
                                            Expanded(
                                              child: TextField(
                                                controller: numeroController
                                                  ..text = puntoEmision.numero,
                                                style: context
                                                    .typography.bodyMedium,
                                                maxLength: 3,
                                                keyboardType:
                                                    TextInputType.number,
                                                decoration: InputDecoration(
                                                  hintText: 'Número',
                                                  errorText: numeroController
                                                              .text.length !=
                                                          3
                                                      ? 'Debe tener 3 dígitos'
                                                      : null,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 16),
                                        GestureDetector(
                                            onTap: () {
                                              final nuevoNumero = numeroController.text.trim();
                                              if (nuevoNumero.isNotEmpty && nuevoNumero.length == 3 &&
                                                  !puntosEmision
                                                      .where((p) => p.uid != puntoEmision.uid)
                                                      .any((p) => p.numero == nuevoNumero)) {
                                                sucursalFormNotifier.editarPuntoEmision(
                                                  puntoEmision.copyWith(numero: nuevoNumero),
                                                );
                                                ref
                        .read(editModeProvider.notifier)
                        .toggleEditMode(puntoEmision.uid);
                                              } else {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                        'Número duplicado o inválido.'),
                                                  ),
                                                );
                                              }
                                            },
                                            child: Container(
                                              width: double.infinity,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 16,
                                                      vertical: 10),
                                              decoration: BoxDecoration(
                                                gradient: const LinearGradient(
                                                  colors: [
                                                    Color(
                                                        0xFF4CAF50), // Verde claro
                                                    Color(
                                                        0xFF2E7D32), // Verde oscuro
                                                  ],
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color:
                                                        const Color(0xFF2E7D32)
                                                            .withOpacity(0.4),
                                                    offset: const Offset(0, 4),
                                                    blurRadius: 8,
                                                  ),
                                                ],
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  const Icon(
                                                    Icons.check_circle,
                                                    color: Colors.white,
                                                    size: 20,
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Text(
                                                    'Aceptar',
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodyMedium
                                                        ?.copyWith(
                                                          color: Colors.white,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                            )),
                                      ],
                                    )
                                  else
                                    GestureDetector(
                                      onTap: () {
                               
                                        ref
                        .read(editModeProvider.notifier)
                        .toggleEditMode(puntoEmision.uid);
                                      },
                                      child: Center(
                                        child: Text(
                                          'Editar',
                                          style: TextStyle(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .primary,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          // Center(
          //   child: ElevatedButton(
          //     style: ButtonStyle(
          //       backgroundColor: WidgetStateProperty.all(
          //         Theme.of(context).colorScheme.onTertiary,
          //       ),
          //     ),
          //     onPressed: () => _showAddPuntoEmisionDialog(
          //         context, sucursalFormNotifier, sucursalForm),
          //     child: Row(
          //       mainAxisSize: MainAxisSize.min,
          //       crossAxisAlignment: CrossAxisAlignment.center,
          //       children: [
          //         Icon(
          //           Icons.add_rounded,
          //           color: Theme.of(context).colorScheme.onSurface,
          //         ),
          //         Text(
          //           'Agregar punto de emisión',
          //           style: Theme.of(context).textTheme.headlineMedium?.copyWith(
          //                 fontSize: 10,
          //                 color: Theme.of(context).colorScheme.onSurface,
          //               ),
          //         ),
          //       ],
          //     ),
          //   ),
          // ),
        ],
      ],
    );
  }

  void toggleEditMode(String uid) {
    setState(() {
      // Cambia el estado actual (true o false) para el punto de emisión específico
      editModeMap[uid] = !(editModeMap[uid] ?? false);
    });
  }

  void _showAddPuntoEmisionDialog(
      BuildContext context,
      SucursalFormNotifier sucursalFormNotifier,
      SucursalFormState sucursalForm) {
    TextEditingController numeroController = TextEditingController();
    TextEditingController secuencialController =
        TextEditingController(); // Nuevo controlador para el secuencial
    const uuid = Uuid();

    String selectedModoApp =
        sucursalForm.modoApp; // Controlador para el modo seleccionado

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            bool isSaveButtonEnabled = numeroController.text.isNotEmpty &&
                secuencialController.text.isNotEmpty;

            void updateSaveButtonState() {
              setState(() {
                isSaveButtonEnabled = numeroController.text.isNotEmpty &&
                    secuencialController.text.isNotEmpty;
              });
            }

            numeroController.addListener(updateSaveButtonState);
            secuencialController.addListener(updateSaveButtonState);

            bool isEnabled = ref.read(addPuntoEmisionEnabledProvider);

            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              backgroundColor:
                  Theme.of(context).colorScheme.surface.withOpacity(1),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.add_circle,
                          color: Theme.of(context).colorScheme.onSurface,
                          size: 28,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Agregar Punto de Emisión',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.onSurface,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        _buildModoAppOption(
                          context,
                          'Movil',
                          Icons.phone_android,
                          selectedModoApp,
                          (newModo) {
                            setState(() {
                              selectedModoApp = newModo;
                            });
                            sucursalFormNotifier.onModoAppChanged(newModo);
                          },
                        ),
                        const SizedBox(width: 10),
                        _buildModoAppOption(
                          context,
                          'POS',
                          Icons.point_of_sale,
                          selectedModoApp,
                          (newModo) {
                            setState(() {
                              selectedModoApp = newModo;
                            });
                            sucursalFormNotifier.onModoAppChanged(newModo);
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),
                    TextFormField(
                        controller: numeroController,
                        keyboardType: TextInputType.number,
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(
                                color: Theme.of(context).colorScheme.onSurface),
                        decoration: commonInputDecoration(context,
                            'Número de Punto de Emisión', Icons.numbers)),
                    const SizedBox(height: 10),
                    // Nuevo campo para secuencial
                    PositiveIntegerField(
                      controller: secuencialController,
                      label: 'Secuencial',
                      icon: Icons.edit,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Habilitar Punto de Emisión',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurface
                                    .withOpacity(0.8),
                                fontSize: 14,
                              ),
                        ),
                        Switch(
                          value: isEnabled,
                          onChanged: (bool value) {
                            setState(() {
                              isEnabled = value;
                            });
                            ref
                                .read(addPuntoEmisionEnabledProvider.notifier)
                                .state = value;
                          },
                          activeColor: Theme.of(context).colorScheme.primary,
                          inactiveThumbColor: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withOpacity(0.5),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text(
                            'Cancelar',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withOpacity(0.7)),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isSaveButtonEnabled
                                ? Theme.of(context).colorScheme.onTertiary
                                : Theme.of(context).disabledColor,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                          ),
                          onPressed: isSaveButtonEnabled
                              ? () {
                                  final puntosEmision = ref
                                      .read(
                                          sucursalFormProvider(widget.sucursal))
                                      .puntosEmision;
                                  if (puntosEmision.any((punto) =>
                                      punto.numero == numeroController.text)) {
                                    // Mostrar mensaje de error si el número ya existe
                                    showErrorMessage(context,
                                        'El número de punto de emisión ya existe.');

                                    return;
                                  }

                                  if (sucursalForm.modoApp.isEmpty) {
                                    // Mostrar mensaje de error si no se seleccionó un modo
                                    showErrorMessage(context,
                                        'Por favor selecciona un modo de aplicación.');
                                    return;
                                  }
                                  final nuevoPunto =
                                      SucursalPuntoEmisionDataModel(
                                    uid: uuid.v4(),
                                    modoApp: sucursalForm.modoApp,
                                    numero: numeroController.text,
                                    secuencial: secuencialController.text,
                                    isEnabled: isEnabled,
                                    timestamp: DateTime.now(),
                                  );
                                  sucursalFormNotifier
                                      .agregarPuntoEmision(nuevoPunto);
                                  Navigator.of(context).pop();
                                }
                              : null,
                          child: Text(
                            'Guardar',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                  color:
                                      Theme.of(context).colorScheme.onSurface,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

final addPuntoEmisionEnabledProvider = StateProvider<bool>((ref) => true);

InputDecoration commonInputDecoration(
    BuildContext context, String label, IconData icon) {
  return InputDecoration(
    labelText: label,
    labelStyle: Theme.of(context).textTheme.headlineSmall?.copyWith(
        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7)),
    filled: true,
    fillColor: Theme.of(context).colorScheme.onPrimary.withOpacity(0.1),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.5)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Theme.of(context).colorScheme.primary),
    ),
    suffixIcon: Icon(
      icon,
      color: Theme.of(context).colorScheme.primary.withOpacity(0.7),
    ),
  );
}

// Componente reutilizable para las opciones de modo
// Componente reutilizable para las opciones de modo
Widget _buildModoAppOption(
  BuildContext context,
  String label,
  IconData icon,
  String selectedModo,
  Function(String) onModoSelected,
) {
  final isSelected = selectedModo == label;

  return Expanded(
    child: GestureDetector(
      onTap: () => onModoSelected(label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: isSelected
              ? label == 'POS'
                  ? LinearGradient(
                      colors: [Colors.green.shade400, Colors.orange.shade400],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : LinearGradient(
                      colors: [Colors.blue.shade400, Colors.purple.shade400],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
              : LinearGradient(
                  colors: [Colors.grey.shade300, Colors.grey.shade400],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: label == 'POS'
                        ? Colors.orange.withOpacity(0.3)
                        : Colors.purple.withOpacity(0.3),
                    offset: const Offset(0, 4),
                    blurRadius: 10,
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    offset: const Offset(0, 2),
                    blurRadius: 5,
                  ),
                ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.black,
              size: 25,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class PositiveIntegerField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;

  const PositiveIntegerField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    // Agregamos un listener para validar el valor ingresado
    controller.addListener(() {
      // Verificamos si el valor es "0" y lo limpiamos
      if (controller.text == '0') {
        controller.clear(); // Limpiar el campo si el valor es 0
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se puede ingresar 0')),
        );
      }
    });

    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [
        // Permite solo números positivos, excluyendo 0
        FilteringTextInputFormatter.allow(
            RegExp(r'^[1-9][0-9]*$')), // Solo números mayores a 0
      ],
      style: Theme.of(context)
          .textTheme
          .headlineSmall
          ?.copyWith(color: Theme.of(context).colorScheme.onSurface),
      decoration: commonInputDecoration(context, label, icon),
    );
  }
}

// StateNotifier para manejar el modo de edición
class EditModeNotifier extends StateNotifier<Map<String, bool>> {
  EditModeNotifier() : super({});

  void toggleEditMode(String uid) {
    state = {
      ...state,
      uid: !(state[uid] ?? false),
    };
  }
}

final editModeProvider =
    StateNotifierProvider<EditModeNotifier, Map<String, bool>>(
  (ref) => EditModeNotifier(),
);
