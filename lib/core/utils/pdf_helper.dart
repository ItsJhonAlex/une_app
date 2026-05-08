import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../core/mock/mock_app_data.dart';

/// Genera un PDF sencillo con la información de la factura y lo guarda en
/// el directorio de documentos de la aplicación. Devuelve la ruta del archivo.
/// Generador de PDF inyectable (útil para tests).
typedef PdfGenerator =
    Future<String> Function(MockFolioClient client, {String? outputDirPath});

Future<String> generateInvoicePdf(
  MockFolioClient client, {
  String? outputDirPath,
}) async {
  final pdf = pw.Document();

  pdf.addPage(
    pw.Page(
      build: (context) => pw.Padding(
        padding: const pw.EdgeInsets.all(16),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              'FACTURA',
              style: pw.TextStyle(fontSize: 26, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 8),
            pw.Text(
              'Folio: ${client.folio}',
              style: pw.TextStyle(fontSize: 14),
            ),
            pw.Text(
              'Cliente: ${client.name}',
              style: pw.TextStyle(fontSize: 14),
            ),
            pw.SizedBox(height: 12),
            pw.Text(
              'Dirección:',
              style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
            ),
            pw.Text(client.address, style: pw.TextStyle(fontSize: 12)),
            pw.SizedBox(height: 12),
            pw.Text(
              'Detalles de consumo',
              style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 8),
            pw.Text(
              'Consumo: ${client.consumptionKwh} kWh',
              style: pw.TextStyle(fontSize: 12),
            ),
            pw.Text(
              'Recargo: ${client.rechargeAmount.toStringAsFixed(2)}',
              style: pw.TextStyle(fontSize: 12),
            ),
            pw.SizedBox(height: 12),
            pw.Container(height: 1, color: PdfColors.grey300),
            pw.SizedBox(height: 12),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  'TOTAL A PAGAR',
                  style: pw.TextStyle(
                    fontSize: 12,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(
                  '\$${client.totalToPay.toStringAsFixed(2)}',
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );

  final bytes = await pdf.save();
  final Directory dir;
  if (outputDirPath != null && outputDirPath.isNotEmpty) {
    dir = Directory(outputDirPath);
    if (!await dir.exists()) await dir.create(recursive: true);
  } else {
    dir = await getApplicationDocumentsDirectory();
  }
  final file = File('${dir.path}/factura_${client.folio}.pdf');
  await file.writeAsBytes(bytes);
  return file.path;
}
