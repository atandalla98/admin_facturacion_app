

import 'package:admin_facturacion_app/core/design/context_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/design/screens.dart';
import '../../../../domain/domain.dart';
import '../../../shared/shared.dart';
import '../state/forms/cliente_form_provider.dart';

class CardListIdentificacion extends ConsumerWidget {
  final Cliente cliente;
  final List<Identificacion> identificacion;
  final String tipoIdentificacion;

  const CardListIdentificacion({
    super.key,
    required this.cliente,
    required this.identificacion,
    required this.tipoIdentificacion,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textStyles = Theme.of(context).textTheme;
    Identificacion? identificacionSeleccionado;
    // Buscar identificación seleccionada por uid
    if (identificacion.isNotEmpty) {
      try {
        identificacionSeleccionado = identificacion.firstWhere(
            (identificacion) => identificacion.uid == tipoIdentificacion);
      } catch (e) {
        identificacionSeleccionado = null;
      }
    }

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ButtonStyle(
          visualDensity: VisualDensity.compact,
          backgroundColor: WidgetStatePropertyAll(
              tipoIdentificacion.isNotEmpty
                  ? const Color.fromARGB(255, 86, 145, 102)
                  : const Color.fromARGB(255, 218, 102, 84)),
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          padding: WidgetStateProperty.all<EdgeInsetsGeometry>(
            const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          ),
        ),
        onPressed: () => _showSelectEquiposDialog(context, ref),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              children: [
                identificacionSeleccionado != null
                    ? const SizedBox()
                    : Text(
                        'Identificaciones',
                        style: textStyles.labelSmall!.copyWith(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                if (identificacionSeleccionado != null)
                  Column(
                    children: [
                      const Icon(
                        Icons.perm_contact_calendar_sharp,
                        color: Colors.white,
                      ),
                      Text(
                        identificacionSeleccionado.identificacion,
                        style: textStyles.labelSmall!.copyWith(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showSelectEquiposDialog(BuildContext context, WidgetRef ref) {
    final textStyles = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    TextEditingController searchController = TextEditingController();
    String? temporarySelectedIdentificacionId = tipoIdentificacion;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: context.theme.primaryColor,
          elevation: 0,
          title: Center(
            child: Text('Seleccionar Identificación',
                style: textStyles.labelLarge!
                    .copyWith(fontWeight: FontWeight.bold)),
          ),
          content: StatefulBuilder(
            builder: (context, setState) {
              return SizedBox(
                width: double.maxFinite,
                height: ScreenSize.height(context) * 0.35,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 5),
                    CustomBuscarEntidad(
                      title: 'Identificación',
                      searchController: searchController,
                      setState: (p0) => setState(() {}), // Para actualizar la UI
                    ),
                    const SizedBox(height: 10),

                    // Si no hay identificaciones, mostramos CustomNoData
                    identificacion.isEmpty
                        ? CustomNoData(
                            title: 'identificación',
                            subtitle: 'identificaciones',
                            labelBtn: 'Agregar identificación',
                            onPressed: () {
                              // Acciones para agregar nueva identificación
                              Navigator.pop(context);
                              context.push('/admin_create_identificacion/new');
                            },
                          )
                        : Expanded(
                            child: SingleChildScrollView(
                              child: ListBody(
                                children: identificacion
                                    .where((identificacion) {
                                  return identificacion.identificacion
                                      .toLowerCase()
                                      .contains(searchController.text
                                          .toLowerCase());
                                }).map((identificacion) {
                                  return RadioListTile<String>(
                                    activeColor: colors.primary,
                                    title: Text(
                                      identificacion.identificacion,
                                      style: textStyles.labelSmall!.copyWith(
                                          fontWeight: FontWeight.bold),
                                    ),
                                    value: identificacion.uid,
                                    groupValue: temporarySelectedIdentificacionId,
                                    onChanged: (String? value) {
                                      setState(() {
                                        temporarySelectedIdentificacionId =
                                            value;
                                      });
                                    },
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                  ],
                ),
              );
            },
          ),
          actions: <Widget>[
            TextButton(
              style: ButtonStyle(
                backgroundColor:
                    WidgetStatePropertyAll(Colors.grey[300]),
                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              child: Text('Cancelar',
                  style: textStyles.labelSmall!.copyWith(
                      color: Colors.black, fontWeight: FontWeight.bold)),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(colors.onSecondary),
                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              child: Text('Aceptar',
                  style: textStyles.labelSmall!.copyWith(
                      color: Colors.white, fontWeight: FontWeight.bold)),
              onPressed: () {
                if (temporarySelectedIdentificacionId != null) {
                  ref
                      .read(clienteFormProvider(cliente).notifier)
                      .onTipoIdentificacionChanged(
                          temporarySelectedIdentificacionId!);
                }
                Navigator.of(context).pop();
              },
            ),
          ],
          actionsAlignment: MainAxisAlignment.center,
        );
      },
    );
  }
}
