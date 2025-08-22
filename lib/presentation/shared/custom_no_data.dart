import 'package:flutter/material.dart';

class CustomNoData extends StatelessWidget {
  final String title;
  final String subtitle;
  final String labelBtn;
  final Function()? onPressed;
  const CustomNoData(
      {super.key,
      required this.title,
      required this.subtitle,
      required this.onPressed,
      required this.labelBtn});

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              'assets/recursos/admin/icon_vacio.png',
              scale: 4,
            ),
            Text(
              'Todavia no tienes $subtitle',
              style: textStyles.labelMedium!.copyWith(
                color: Colors.black54,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              'Al parecer todavía no tienes $subtitle guardados. Guarda un $title para que se vayan registrando en tu historial',
              style: textStyles.labelSmall!
                  .copyWith(color: Colors.black45, fontSize: 10),
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 5,
            ),
            ElevatedButton(
                style: ButtonStyle(
                    visualDensity: VisualDensity.compact,
                    backgroundColor: MaterialStatePropertyAll(colors.primary)),
                onPressed: onPressed,
                child: Text('Ir a $labelBtn',
                    style: textStyles.labelSmall!.copyWith(
                        color: Colors.white, fontWeight: FontWeight.bold)))
          ],
        ),
      ),
    );
  }
}
