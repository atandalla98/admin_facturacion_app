import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../domain/domain.dart';
import '../../../facturacion/state/detalle_factura_state.dart';
import '../../identificacion/state/identificacion_state.dart';

import '../../../shared/custom_btn_radios.dart';
import '../../../shared/shared.dart';
import '../empresa_sucursal/empresa_seleccion_page.dart';
import '../state/form/cliente_selector_state.dart';
import '../utils/validate_cliente.dart';
import 'detalle_pago/detalle_pago.dart';
import 'home_custom_text_field_cliente.dart';
import 'home_modern_botton.dart';
import 'home_text_field_modern.dart';

final selectedClientProvider = StateProvider<Cliente?>((ref) => null);

class ClientSelectionScreen extends ConsumerWidget {
  const ClientSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedClient = ref.watch(selectedClientProvider);
    final identificacionesAsync = ref.watch(identificacionesStateProvider);
    final totalProvider = ref.watch(totalPagoProvider);
    final total = double.parse(totalProvider.total);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
      
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            if (total <= 50)
              cardOptionClienteSelector(
                context,
                title: 'Consumidor Final',
                icon: Icons.person_outline,
                onTap: () {
                  ref.read(selectedClientProvider.notifier).state = Cliente(
                    uid: 'final-consumidor',
                    idEmpresa: '',
                    tipoIdentificacion: '07',
                    identificacion: '9999999999999',
                    nombre: 'Consumidor',
                    apellido: 'Final',
                    nombreComercial: '',
                    direccion: '',
                    correo: '',
                    celular: '',
                    isGringo: false,
                    isEnabled: true,
                    timestamp: DateTime.now(),
                  );
                },
                isSelected: selectedClient?.identificacion == '9999999999999',
              ),
            if (total <= 50) const SizedBox(width: 12),
            cardOptionClienteSelector(
              context,
              title: 'Datos para la factura',
              icon: Icons.receipt_long,
              onTap: () =>
                  _showClientDataPopup(context, ref, identificacionesAsync),
              isSelected: selectedClient?.identificacion != '9999999999999' &&
                  selectedClient != null,
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (selectedClient != null)
          containerClienteSelector(context, selectedClient),
      ],
    );
  }
}

void _showClientDataPopup(BuildContext context, WidgetRef ref,
    AsyncValue<List<Identificacion>> identificacionesAsync) {
  final idController = TextEditingController();
  String? errorMessage;
  Identificacion? identificacionSeleccionada; // Identificación seleccionada
  final focusNode = FocusNode();

  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return StatefulBuilder(
        builder: (context, setState) {
          void updateValidationPattern(String codigo) {
            final text = idController.text;

            if (codigo == '05' && text.length > 10) {
              idController.text = text.substring(0, 10);
            } else if (codigo == '04' && text.length > 13) {
              idController.text = text.substring(0, 13);
            }
          }

          bool isValidIdentification(String text, String codigo) {
            switch (codigo) {
              case '05':
                return text.length == 10 && int.tryParse(text) != null;
              case '04':
                return text.length == 13 && int.tryParse(text) != null;
              case '06':
                return text.isNotEmpty;
              default:
                return text.isNotEmpty;
            }
          }

          void onTipoIdentificacionChanged(Identificacion identificacion) {
            setState(() {
              identificacionSeleccionada = identificacion;
              idController.clear();
              focusNode.unfocus();
              updateValidationPattern(identificacion.codigo);
            });
          }

          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                        child: Text(
                          'Datos de Factura',
                          style: TextStyle(
                            color: context.theme.colorScheme.onSurface,
                            fontWeight: FontWeight.bold,
                            fontSize: ScreenSize.width(context) * 0.03,
                          ),
                        ),
                      ),
                      const SizedBox(height: 25),
                      SingleChildScrollView(
                        child: Column(
                          children: [
                            identificacionesAsync.when(
                              data: (identificaciones) {
                                if (identificaciones.isEmpty) {
                                  return const Center(
                                    child: Text(
                                      'No se encontraron tipos de identificación.',
                                      style: TextStyle(color: Colors.redAccent),
                                    ),
                                  );
                                }

                                final sortedIdentificaciones =
                                    identificaciones.toList()
                                      ..sort((a, b) {
                                        if (a.codigo == '05') return -1;
                                        if (b.codigo == '05') return 1;
                                        if (a.codigo == '04') return -1;
                                        if (b.codigo == '04') return 1;
                                        return a.codigo.compareTo(b.codigo);
                                      });

                                if (identificacionSeleccionada == null) {
                                  identificacionSeleccionada =
                                      sortedIdentificaciones.firstWhere(
                                    (id) => id.codigo == '05',
                                    orElse: () => sortedIdentificaciones.first,
                                  );
                                }

                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: sortedIdentificaciones
                                      .map((identificacion) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 3.0),
                                      child: SelectableOption(
                                        label: identificacion.identificacion,
                                        value: identificacion.codigo,
                                        groupValue: identificacionSeleccionada
                                                ?.codigo ??
                                            '05',
                                        onChanged: (_) =>
                                            onTipoIdentificacionChanged(
                                                identificacion),
                                        startColor:
                                            Color.fromARGB(255, 60, 155, 233),
                                        endColor:
                                            Color.fromARGB(255, 58, 141, 209),
                                      ),
                                    );
                                  }).toList(),
                                );
                              },
                              loading: () => const Center(
                                child: CircularProgressIndicator(),
                              ),
                              error: (e, _) => const Center(
                                child: Text(
                                  'Error al cargar los tipos de identificación.',
                                  style: TextStyle(color: Colors.redAccent),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            ModernTextField(
                              controller: idController,
                              focusNode: focusNode,
                              hintText: 'Ingrese su identificación',
                              keyboardType:
                                  identificacionSeleccionada?.codigo == '06'
                                      ? TextInputType.text
                                      : TextInputType.number,
                              inputFormatters: [
                                if (identificacionSeleccionada?.codigo ==
                                        '05' ||
                                    identificacionSeleccionada?.codigo == '04')
                                  FilteringTextInputFormatter.digitsOnly,
                              ],
                              maxLength: identificacionSeleccionada?.codigo ==
                                      '05'
                                  ? 10
                                  : identificacionSeleccionada?.codigo == '04'
                                      ? 13
                                      : null,
                            ),
                            const SizedBox(height: 8),
                            HomeModernButton(
                              label: 'VALIDAR',
                              onPressed: () async {
                                if (identificacionSeleccionada == null) {
                                  setState(() {
                                    errorMessage =
                                        'Por favor, seleccione un tipo de identificación.';
                                  });
                                  return;
                                }
                                

                                if (!isValidIdentification(
                                    idController.text.trim(),
                                    identificacionSeleccionada!.codigo)) {
                                  setState(() {
                                    errorMessage =
                                        'El formato de identificación es inválido.';
                                  });
                                  return;
                                }

                                final success = await validateClient(
                                  idController.text,
                                  context,
                                  ref,
                                    identificacionSeleccionada!.codigo, // Pasa el tipo de identificación

                                );

                                if (!success) {
                                  setState(() {
                                    errorMessage = 'Cliente no encontrado';
                                  });
                                  // ignore: use_build_context_synchronously
                                  Navigator.pop(context);
                                  showDialog(
                                    // ignore: use_build_context_synchronously
                                    barrierDismissible: false,
                                    context: context,
                                    builder: (BuildContext context) {
                                      return NewClientForm(
                                        idController: idController.text,
                                        identificacionSeleccionada:
                                            identificacionSeleccionada!,
                                      );
                                    },
                                  );
                                }
                              },
                              color: const Color.fromARGB(255, 89, 170, 101),
                            ),
                            
                            // HomeModernButtonCancel(
                            //   label: 'Cancelar',
                            //   onPressed: () => Navigator.pop(context),
                            //   color: const Color.fromARGB(255, 177, 53, 45),
                            // ),
                            if (errorMessage != null)
                              Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(
                                  errorMessage!,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: ScreenSize.height(context) * 0.014,
                                    color: Color.fromARGB(255, 223, 77, 63),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 20,
                  right: 20,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Color.fromARGB(255, 105, 105, 105),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 6,
                            offset: Offset(2, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.close,
                        color: Colors.white,
                        size: MediaQuery.of(context).size.width * 0.03,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}

class NewClientForm extends ConsumerWidget {
  final String idController;
  final Identificacion identificacionSeleccionada; // Modelo de identificación
  const NewClientForm({
    super.key,
    required this.idController,
    required this.identificacionSeleccionada,
  });
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clienteForm = ref.watch(clienteSelectorFormProvider);
    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
    final clienteTemporal = ref.watch(clienteTemporalProvider);

    // Actualiza el StateNotifier con el uid al construir el formulario

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      title: Center(
        child: Text(
          'Nuevo Cliente',
          style: TextStyle(
              color: context.theme.colorScheme.onSurface,
              fontSize: ScreenSize.height(context) * 0.018),
        ),
      ),
      content: SingleChildScrollView(
        child: Form(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (clienteForm.errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    clienteForm.errorMessage!,
                    style: context.typography.headlineMedium
                        ?.copyWith(color: Colors.redAccent, fontSize: 14),
                  ),
                ),
              HomeCustomTextFieldCliente(
                //showError: clienteForm.showErrors,
                initialValue: idController,
                keyboardType: TextInputType.number,
                label: 'Identificación',
                isMandatory: true,

                //errorMessage: clienteForm.identificacion.errorMessage,
                enabled: false,
              ),
              const SizedBox(height: 10),
              HomeCustomTextFieldCliente(
                initialValue: identificacionSeleccionada.identificacion,
                keyboardType: TextInputType.text,
                label: 'Tipo de Identificación',
                isMandatory: true,
                onChanged: (value) => ref
                    .read(clienteSelectorFormProvider.notifier)
                    .onTipoIdentificacionChanged(
                        identificacionSeleccionada.uid),
                enabled: false,
              ),
              const SizedBox(height: 10),
              HomeCustomTextFieldCliente(
                  // showError: clienteForm.showErrors,
                  initialValue: clienteTemporal.nombre ,
                  textCapitalization: TextCapitalization.words,
                  keyboardType: TextInputType.name,
                  isMandatory: true,
                  label: 'Nombre *',
                  onChanged: (value) => ref
                      .read(clienteSelectorFormProvider.notifier)
                      .onNombreChanged(clienteTemporal.nombre),
                  // errorMessage: clienteForm.nombre.errorMessage
                  ),
              const SizedBox(height: 10),
              HomeCustomTextFieldCliente(
                  // showError: clienteForm.showErrors,
                  initialValue: clienteTemporal.apellido,
                  textCapitalization: TextCapitalization.words,
                  keyboardType: TextInputType.name,
                  label: 'Apellido *',
                  onChanged: (value) => ref
                      .read(clienteSelectorFormProvider.notifier)
                      .onApellidoChanged(clienteTemporal.apellido),
                  // errorMessage: clienteForm.apellido.errorMessage
                  ),
              const SizedBox(height: 10),
              HomeCustomTextFieldCliente(
                showError: clienteForm.showErrors,
                initialValue: clienteForm.correo.value,
                label: 'Correo *',
                keyboardType: TextInputType.emailAddress,
                onChanged: (value) => ref
                    .read(clienteSelectorFormProvider.notifier)
                    .onCorreoChanged(value),
                //errorMessage: clienteForm.correo.errorMessage
              ),
              const SizedBox(height: 10),
              HomeCustomTextFieldCliente(
                showError: clienteForm.showErrors,
                initialValue: clienteForm.direccion.value,
                textCapitalization: TextCapitalization.sentences,
                keyboardType: TextInputType.text,
                label: 'Dirección',
                onChanged: (value) => ref
                    .read(clienteSelectorFormProvider.notifier)
                    .onDireccionChanged(value),
                //errorMessage: clienteForm.direccion.errorMessage
              ),
              const SizedBox(height: 10),
              HomeCustomTextFieldCliente(
                showError: clienteForm.showErrors,
                initialValue: clienteForm.celular.value,
                label: 'Celular',
                keyboardType: TextInputType.phone,
                onChanged: (value) => ref
                    .read(clienteSelectorFormProvider.notifier)
                    .onCelularChanged(value),
                //errorMessage: clienteForm.celular.errorMessage
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black,
                  backgroundColor: const Color.fromARGB(255, 232, 232, 232).withOpacity(0.8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
          onPressed: () => Navigator.pop(context),
          child: Text(
            'Cancelar',
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontSize: MediaQuery.of(context).size.width * 0.02,),
          ),
        ),
        clienteForm.isPosting
            ? const Padding(
                padding: EdgeInsets.all(8.0),
                child: CircularProgressIndicator(color: Colors.amber),
              )
            : ElevatedButton(
                 onPressed: () {
    final clienteTemporal = ref.read(clienteTemporalProvider);

    // Validación de nombre y apellido
    if (clienteTemporal.nombre.trim().isEmpty ||
        clienteTemporal.apellido.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Por favor, completa los campos de nombre y apellido.'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    // Si los campos son válidos, procede con onFormSubmit
    ref
        .read(clienteSelectorFormProvider.notifier)
        .onFormSubmit(
          idController,
          selectedEmpresaId,
          identificacionSeleccionada.uid,
          clienteTemporal.nombre,
          clienteTemporal.apellido,
        )
        .then((nuevoCliente) {
      if (nuevoCliente != null) {
        ref.read(selectedClientProvider.notifier).state = nuevoCliente;
        Navigator.pop(context);
      } else {
        showErrorMessage(
            context, 'Por favor, completa los campos correctamente para continuar');
      }
    });
  },
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black,
                  backgroundColor: Color.fromARGB(255, 41, 117, 179),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Guardar',
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(
                        color: context.theme.colorScheme.surface,
                        fontSize: MediaQuery.of(context).size.width * 0.02,),
                ),
              ),
      ],
    );
  }
}
