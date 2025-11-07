import 'package:flutter/material.dart';
import '../widgets/report_card.dart'; 

class ReportesListScreen extends StatelessWidget {
  const ReportesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> reportes = [
      {
        'titulo': 'Reporte de ventas',
        'descripcion': 'Ventas totales: \$12,000',
        'fecha': '2025-11-07'
      },
      {
        'titulo': 'Reporte de inventario',
        'descripcion': 'Faltan 5 productos en stock',
        'fecha': '2025-11-06'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Reportes'),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: reportes.length,
        itemBuilder: (context, index) {
          final reporte = reportes[index];
          return ReportCard(
            titulo: reporte['titulo']!,
            descripcion: reporte['descripcion']!,
            fecha: reporte['fecha']!,
          );
        },
      ),
    );
  }
}