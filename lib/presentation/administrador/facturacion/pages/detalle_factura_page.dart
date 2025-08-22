import 'package:admin_facturacion_app/core/core.dart';
import 'package:flutter/material.dart';

import '../../home/widgets/detalle_pago/detalle_pago_modelo.dart';

class DetalleFacturaPage extends StatelessWidget {
  const DetalleFacturaPage({super.key});



  @override
  Widget build(BuildContext context) {
    return CommonPageScaffold(
      title: 'Detalle Factura',
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            // Card Principal con Detalle Factura
            _buildFacturaCard(),
            SizedBox(height: 16),
            // Card con Lista de Productos
            _buildProductosCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildFacturaCard() {
    return ClipPath(
      clipper: ZigZagClipper(),
      child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(16),
                  ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.teal,
                    radius: 24,
                    child: Icon(
                      Icons.restaurant,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Restaurante Merlin Cut",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "Factura",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 16),
              Divider(color: Colors.grey[700]),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildDetailItem("Factura", "12312-123-113212-12"),
                  _buildDetailItem("Fecha", "10/02/2024"),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildDetailItem("RUC", "145123009480"),
                  _buildDetailItem(
                    "Autorización",
                    "259823572985725984\n5557987495823",
                  ),
                ],
              ),
              SizedBox(height: 16),
              Divider(color: Colors.grey[700]),
              Text(
                "Total (5 Productos):",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 8),
              _buildAmountRow("Subtotal 12", "\$23.21"),
              _buildAmountRow("Subtotal 0", "\$0.00"),
              _buildAmountRow("Descuento", "\$0.00"),
              _buildAmountRow("IVA 12%", "\$2.79"),
              Divider(color: Colors.grey[700]),
              _buildAmountRow(
                "Total",
                "\$26.00",
                isBold: true,
                color: Colors.teal,
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildGradientButton(Icons.share, "Compartir"),
                  // _buildGradientButton(Icons.file_present, "XML"),
                  _buildGradientButton(Icons.print, "Imprimir"),
                ],
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductosCard() {

     final List<DetallePagoModelo> detallesPago = [
    DetallePagoModelo(
      uid: '1',
      nombre: 'Producto A',
      precio: 12.50,
      iva: 1.50,
      ice: 0.0,
      irbpnr: 0.0,
      cantidad: 2,
    ),
    DetallePagoModelo(
      uid: '2',
      nombre: 'Producto B',
      precio: 8.00,
      iva: 0.96,
      ice: 0.0,
      irbpnr: 0.0,
      cantidad: 1,
    ),
  ];
  
    return Card(
      color: Colors.grey[900],
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Productos",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Divider(color: Colors.grey[700]),
            ...detallesPago.map((detalle) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${detalle.cantidad}x ${detalle.nombre}",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[300],
                      ),
                    ),
                    Text(
                      "\$${(detalle.precio * detalle.cantidad).toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[300],
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[500],
          ),
        ),
        SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildAmountRow(String label, String amount,
      {bool isBold = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: Colors.grey[300],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: color ?? Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGradientButton(IconData icon, String label) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.teal, Colors.greenAccent],
          
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        children: [
          Icon(icon, color: Colors.white),
          SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}


class ZigZagClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path();
    const double zigzagHeight = 8;
    const double zigzagWidth = 8;
    bool isZig = true;

    // Start at top-left corner
    path.moveTo(0, 0);

    // Top edge
    path.lineTo(size.width, 0);

    // Right edge
    path.lineTo(size.width, size.height - zigzagHeight);

    // Bottom zigzag edge
    for (double x = size.width; x >= 0; x -= zigzagWidth) {
      if (isZig) {
        path.lineTo(x - zigzagWidth / 2, size.height);
      } else {
        path.lineTo(x, size.height - zigzagHeight);
      }
      isZig = !isZig;
    }

    // Close the path
    path.lineTo(0, size.height - zigzagHeight);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}