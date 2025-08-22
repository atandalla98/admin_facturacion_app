import 'package:flutter/material.dart';

class ShowImage extends StatelessWidget {
  final String? imageUrl;
  final String defaultImage = 'assets/images/no-image.png'; // Imagen por defecto
  final double width;
  final double height;
  final BoxFit fit;

  const ShowImage({
    super.key,
    required this.imageUrl,
    this.width = 60.0,
    this.height = 60.0,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: imageUrl != null && imageUrl!.isNotEmpty
          ? Image.network(
              imageUrl!,
              width: width,
              height: height,
              fit: fit,
              loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                if (loadingProgress == null) {
                  return child; // La imagen ya ha sido cargada
                } else {
                  return Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded / (loadingProgress.expectedTotalBytes ?? 1)
                          : null,
                    ),
                  );
                }
              },
              errorBuilder: (context, error, stackTrace) {
                return Image.asset(
                  
                  defaultImage,
                  width: width,
                  height: height,
                  fit: fit,
                );
              },
            )
          : Image.asset(
              defaultImage,
              width: width,
              height: height,
              fit: fit,
            ),
    );
  }
}
