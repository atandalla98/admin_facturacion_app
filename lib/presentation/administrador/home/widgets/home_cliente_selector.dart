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
import '../state/home_text_to_speech_provider.dart';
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
  bool isLoading = false; // Estado para controlar el indicador de carga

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
              errorMessage = null;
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
                                        startColor: const Color.fromARGB(
                                            255, 60, 155, 233),
                                        endColor: const Color.fromARGB(
                                            255, 58, 141, 209),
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
                              label: isLoading
                                  ? 'CARGANDO...'
                                  : 'VALIDAR', // Cambia el texto del botón
                              onPressed: isLoading
                                  ? null // Deshabilita el botón cuando está en modo de carga
                                  : () {
                                      // Envuelve la función asíncrona
                                      () async {
                                        setState(() {
                                          isLoading =
                                              true; // Activa el indicador de carga
                                          errorMessage =
                                              ''; // Resetea el mensaje de error
                                        });

                                        if (identificacionSeleccionada ==
                                            null) {
                                          setState(() {
                                            errorMessage =
                                                'Por favor, seleccione un tipo de identificación.';
                                            isLoading =
                                                false; // Desactiva el indicador de carga
                                          });
                                          return;
                                        }

                                        if (!isValidIdentification(
                                            idController.text.trim(),
                                            identificacionSeleccionada!
                                                .codigo)) {
                                          setState(() {
                                            errorMessage =
                                                'El formato de identificación es inválido.';
                                            isLoading =
                                                false; // Desactiva el indicador de carga
                                          });
                                          return;
                                        }

                                        final result = await validateClient(
                                          idController.text,
                                          context,
                                          ref,
                                          identificacionSeleccionada!.codigo,
                                        );

                                        final success =
                                            result['success'] as bool;
                                        final cliente = result['cliente'];
                                        final error =
                                            result['error'] as String?;

                                        if (error != null) {
                                          // Mostrar error según el tipo de identificación
                                          if (identificacionSeleccionada!
                                                  .codigo ==
                                              '04') {
                                            // Mostrar el diálogo de error para RUC inválido
                                            _showRUCErrorDialog(
                                              context,
                                              idController.text.trim(),
                                              () {
                                                Navigator.pop(
                                                    context); // Cerrar el diálogo para corregir
                                              },
                                              () {
                                                Navigator.pop(
                                                    context); // Continuar sin corregir
                                                showDialog(
                                                  barrierDismissible: false,
                                                  context: context,
                                                  builder:
                                                      (BuildContext context) {
                                                    return NewClientForm(
                                                      idController:
                                                          idController.text,
                                                      identificacionSeleccionada:
                                                          identificacionSeleccionada!,
                                                    );
                                                  },
                                                );
                                              },
                                            );
                                          } else {
                                            // Para otros errores (como cédulas)
                                            setState(() {
                                              ref.read(ttsProvider.notifier).speak(error);
                                              errorMessage = error;
                                            });
                                          }
                                        } else if (cliente == null &&
                                            !success) {
                                          // ignore: use_build_context_synchronously
                                          showDialog(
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

                                        setState(() {
                                          isLoading =
                                              false; // Desactiva el indicador de carga al finalizar
                                        });
                                      }();
                                    },
                              color: isLoading
                                  ? Colors
                                      .grey // Cambia el color del botón durante la carga
                                  : const Color.fromARGB(255, 89, 170, 101),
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
                                    fontSize:
                                        ScreenSize.height(context) * 0.014,
                                    color:
                                        const Color.fromARGB(255, 223, 77, 63),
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
                        color: const Color.fromARGB(255, 105, 105, 105),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 6,
                            offset: const Offset(2, 4),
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

void _showRUCErrorDialog(BuildContext context, String ruc,
    VoidCallback onCorrect, VoidCallback onContinue) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0), // Bordes redondeados
        ),
        title: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: Colors.redAccent,
                size: ScreenSize.height(context) * 0.06,
              ),
   
            ],
          ),
        ),
      content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "\"$ruc""\"",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: ScreenSize.width(context) * 0.04,
                color: Colors.redAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'El RUC ingresado no existe, ¿estás seguro que deseas continuar?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: ScreenSize.width(context) * 0.03,
                // height: 1.5,
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton.icon(
            onPressed: onCorrect,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(20.0),
            foregroundColor: Colors.black,
            backgroundColor:
                const Color.fromARGB(255, 232, 232, 232).withOpacity(0.8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
            label: Text(
              'Corregir',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: ScreenSize.width(context) * 0.03),
            ),
          ),
          ElevatedButton.icon(
            onPressed: onContinue,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(20.0),
              backgroundColor: Color.fromARGB(255, 89, 170, 101),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            label: Text(
              'Continuar',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: ScreenSize.width(context) * 0.03),
            ),
          ),
        ],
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
      title: Stack(children: [
        Center(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              'Crear Nuevo Cliente',
              style: TextStyle(
                color: context.theme.colorScheme.onSurface,
                fontSize: ScreenSize.height(context) * 0.018,
              ),
            ),
          ),
        ),
        Positioned(
          top: 10, // Ajusta según lo necesites
          right: 10, // Ajusta según lo necesites
          child: GestureDetector(
              onTap: () {
                // Acción al presionar el ícono
                Navigator.of(context).pop(); // Ejemplo: cerrar el diálogo
              },
              child: CircleAvatar(
                  radius: ScreenSize.height(context) * 0.012,
                  backgroundColor:
                      context.theme.colorScheme.onSurface.withOpacity(0.6),
                  child: Icon(
                    Icons.close,
                    color: context.theme.colorScheme.surface,
                    size: ScreenSize.height(context) * 0.02,
                  ))),
        ),
      ]),
      content: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Form(
            child: Container(
              width: double.infinity,
              child: Column(
                children: [
                  Text(
                    'Ingresa correctamente los datos para tu factura.',
                    style: TextStyle(
                        color: context.theme.colorScheme.onSurface
                            .withOpacity(0.9),
                        fontSize: ScreenSize.height(context) * 0.012),
                  ),
                  const SizedBox(height: 15),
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
                    initialValue: clienteTemporal.nombre,
                    textCapitalization: TextCapitalization.words,
                    keyboardType: TextInputType.name,
                    isMandatory: true,
                    label: 'Nombre',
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
        ),
      ),
      actions: [
        TextButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(20.0),
            foregroundColor: Colors.black,
            backgroundColor:
                const Color.fromARGB(255, 232, 232, 232).withOpacity(0.8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: () => Navigator.pop(context),
          child: Text(
            'Cancelar',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: MediaQuery.of(context).size.width * 0.03,
                ),
          ),
        ),
        clienteForm.isPosting
            ? const Padding(
                padding: EdgeInsets.all(8.0),
                child: CircularProgressIndicator(
                  color: Color.fromARGB(255, 229, 161, 65),
                ),
              )
            : ElevatedButton(
                onPressed: () {
                  final clienteTemporal = ref.read(clienteTemporalProvider);

                  // Validación de nombre y apellido
                  if (clienteTemporal.nombre.trim().isEmpty ||
                      clienteTemporal.apellido.trim().isEmpty) {
                    showErrorMessage(context,
                        'Por favor, completa los campos correctamente para continuar');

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
                      ref.read(selectedClientProvider.notifier).state =
                          nuevoCliente;

                          ref.read(ttsProvider.notifier).speak('Registro Exitoso');
                      Navigator.pop(context);
                    } else {
                      showErrorMessage(context,
                          'Por favor, completa los campos correctamente para continuar');
                    }
                  });
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(20.0),
                  foregroundColor: Colors.black,
                  backgroundColor: const Color.fromARGB(255, 229, 161, 65),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Guardar',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: context.theme.colorScheme.surface,
                        fontSize: MediaQuery.of(context).size.width * 0.03,
                      ),
                ),
              ),
      ],
    );
  }
}
