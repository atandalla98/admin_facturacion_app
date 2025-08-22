import 'package:flutter/material.dart';

import '../../../domain/entity/entity.dart';
import '../../administrador/home/models/producto_api_model.dart';

void mostrarDialogoEliminarProducto(
    BuildContext context, ProductoApiModel producto, Function()? onPressed) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext dialogContext) { // dialogContext es exclusivo para este modal
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Container(
          padding: const EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.redAccent, Colors.orange],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                offset: Offset(4, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.delete_forever_rounded,
                size: 60,
                color: Colors.white,
              ),
              const SizedBox(height: 15),
              Text(
                '¿Eliminar producto?',
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width * 0.03,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                'Estás a punto de eliminar el producto "${producto.nombre}". Esta acción no se puede deshacer.',
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width * 0.02,
                  color: Colors.white70,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.redAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(dialogContext).pop(); // Usa el contexto exclusivo
                    },
                    child: Text(
                      'Cancelar',
                      style: TextStyle(
                        fontSize: MediaQuery.of(context).size.width * 0.02,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      if (onPressed != null) {
                        onPressed();
                      }
                      Navigator.of(dialogContext).pop(); // Cierra el modal después de eliminar
                    },
                    child: Text('Eliminar',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: MediaQuery.of(context).size.width * 0.02,
                        )),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
