
import 'package:admin_facturacion_app/presentation/shared/shared.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/core.dart';
import '../../models/tipo_ambiente.dart';
import '../../providers/tipo_ambiente_state.dart';

class TipoAmbienteCreate extends ConsumerStatefulWidget {
  const TipoAmbienteCreate({super.key});

  @override
  TipoAmbienteCreateState createState() => TipoAmbienteCreateState();
}

class TipoAmbienteCreateState extends ConsumerState<TipoAmbienteCreate> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _codigoController = TextEditingController();

  @override
  void dispose() {
    _nombreController.dispose();
    _codigoController.dispose();
    super.dispose();
  }

  void _submitForm(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      final tipoAmbiente = TipoAmbienteSRIDataModel(
        uid: '', // El UID será asignado por Firestore
        nombre: _nombreController.text.trim(),
        codigo: _codigoController.text.trim(),
        isEnabled: true,
        timestamp: DateTime.now(),
      );

      ref.read(createTipoAmbienteSRIProvider(tipoAmbiente).future).then((_) {
        // ignore: use_build_context_synchronously
        showSuccessMessage(context, 'Tipo Ambiente creado con éxito');
        _nombreController.clear();
        _codigoController.clear();
        // ignore: use_build_context_synchronously
        Navigator.pop(context);
      }).catchError((error) {
        // ignore: use_build_context_synchronously
        showErrorMessage(context, 'Error: $error');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return CommonPageScaffold(
      title: 'Crear Tipo Ambiente',
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
        child: Form(
          key: _formKey,
          child: TipoAmbienteFormFields(
            nombreController: _nombreController,
            codigoController: _codigoController,
            onSubmit: () => _submitForm(context),
          ),
        ),
      ),
    );
  }
}

// Widget separado para los campos del formulario y el botón
class TipoAmbienteFormFields extends StatelessWidget {
  final TextEditingController nombreController;
  final TextEditingController codigoController;
  final VoidCallback onSubmit;

  const TipoAmbienteFormFields({
    required this.nombreController,
    required this.codigoController,
    required this.onSubmit,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Campo de texto para el nombre
        TextFormField(
          textCapitalization: TextCapitalization.characters,
          controller: nombreController,
          decoration: InputDecoration(
            labelText: 'Nombre',
            labelStyle: const TextStyle(fontWeight: FontWeight.w600),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'El nombre no puede estar vacío';
            }
            return null;
          },
        ),
        const SizedBox(height: 15),

        // Campo de texto para el código
        TextFormField(
          controller: codigoController,
          decoration: InputDecoration(
            labelText: 'Código',
            labelStyle: const TextStyle(fontWeight: FontWeight.w600),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
          keyboardType: TextInputType.number,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'El código no puede estar vacío';
            }
            if (!RegExp(r'^\d+$').hasMatch(value)) {
              return 'El código debe contener solo números';
            }
            return null;
          },
        ),
        const SizedBox(height: 15),

        // Botón para crear
        Center(
          child: ElevatedButton.icon(
            onPressed: onSubmit,
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(150, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
            ),
            //icon: const Icon(Icons., size: 18),
            label: const Text(
              'Crear',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }
}
