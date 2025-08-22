  import 'package:admin_facturacion_app/core/design/context_helper.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:url_launcher/url_launcher.dart';

void dialogShowPhoneDetail(BuildContext context, String telefono) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900], // Fondo oscuro para el modal
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
            top: Radius.circular(20)), // Bordes redondeados modernos
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Lottie.asset(
                'assets/animations/whatsapp_lottie.json',
                width: 200,
                height: 120,
                repeat: true,
              ),
              // Muestra el número de teléfono
              Text(
                telefono,
                style: context.typography.headlineMedium?.copyWith(
                  fontSize: 20,
                  color: Colors.white, // Color blanco moderno en modo oscuro
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),

              // Botones Escribir y Cerrar
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _launchPhoneCall(telefono); // Redirige a WhatsApp
                      },
                      icon: Icon(
                        Icons.phone_rounded,
                        size: 20,
                        color: context.theme.iconTheme.color,
                      ),
                      label: Text(
                        "Llamar",
                        style: context.typography.headlineMedium,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                            255, 42, 111, 148), // Color moderno
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  // Botón para escribir en WhatsApp
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _launchWhatsApp(telefono); // Redirige a WhatsApp
                      },
                      icon: Icon(
                        Icons.message_rounded,
                        size: 20,
                        color: context.theme.iconTheme.color,
                      ),
                      label: Text(
                        "Escribir",
                        style: context.typography.headlineMedium,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                            255, 78, 160, 81), // Color moderno
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  // Botón para cerrar
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.close_rounded,
                        size: 20,
                        color: context.theme.iconTheme.color,
                      ),
                      label: Text(
                        "Cerrar",
                        style: context.typography.headlineMedium,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black45,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }


  // Método para redirigir a WhatsApp
  void _launchWhatsApp(String telefono) async {
    final Uri whatsappUri = Uri(
      scheme: 'https',
      host: 'wa.me',
      path: telefono,
    );

    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri);
    } else {
      throw 'No se pudo abrir WhatsApp';
    }
  }

  void _launchPhoneCall(String telefono) async {
    final Uri telUri = Uri(scheme: 'tel', path: telefono);
    if (await canLaunchUrl(telUri)) {
      await launchUrl(telUri);
    } else {
      throw 'No se pudo realizar la llamada a $telefono';
    }
  }
