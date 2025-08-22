
import 'package:flutter/material.dart';
import '../../../../core/core.dart';
import '../../../../domain/entity/empresa.dart';
import '../../sucursal/widgets/dialog_show_phone_detail.dart';

class EmpresaCard extends StatelessWidget {
  final Empresa empresa;

  const EmpresaCard({super.key, required this.empresa});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        AppRouter.go(
          context,
          RouterNames.empresaPage,
          pathParameters: {
            'idEmpresa': empresa.uid,
          },
        );
      },
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20), // Bordes más redondeados
        ),
        color: Colors.grey[1000], // Fondo oscuro moderno
        shadowColor: Colors.black54, // Sombra sutil
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Ícono moderno de la empresa
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.orangeAccent
                          .withOpacity(0.1), // Fondo sutil para el ícono
                    ),
                    padding: const EdgeInsets.all(12),
                    child: const Icon(
                      Icons.business_rounded,
                      color: Colors.orangeAccent, // Ícono con color destacado
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Título del nombre comercial
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              empresa.nombreComercial,
                              style: context.typography.headlineLarge?.copyWith(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color:
                                    Colors.white, // Texto claro en modo oscuro
                              ),
                            ),
                            Text(
                              empresa.email,
                              style: context.typography.labelMedium?.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.w300,
                                color: Colors.grey
                                    .shade400, // Texto claro en modo oscuro
                              ),
                            ),
                          ],
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton.filledTonal(
                                style: const ButtonStyle(
                                    backgroundColor: WidgetStatePropertyAll(
                                  Color.fromARGB(255, 78, 160, 81),
                                )),
                                onPressed: () {
                                  dialogShowPhoneDetail(context, empresa.celular);
                                },
                                icon: const Icon(Icons.perm_phone_msg_rounded)),
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(
                  height: 10), // Espacio entre el título y los detalles

              // Detalles de la empresa
              RichTextGrayWidget(title: 'RUC', subtitle: empresa.ruc),
              GapWidgets.h2,
              RichTextGrayWidget(
                  title: 'Razón Social', subtitle: empresa.razonSocial),
              GapWidgets.h2,
              RichTextGrayWidget(
                  title: 'Lugar',
                  subtitle: '${empresa.provincia}, ${empresa.ciudad}'),

              // Información de contacto
            ],
          ),
        ),
      ),
    );
  }

}
