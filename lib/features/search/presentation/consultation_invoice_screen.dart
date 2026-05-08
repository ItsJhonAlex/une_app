import 'package:flutter/material.dart';
import 'package:open_file/open_file.dart';

import '../../../core/mock/mock_app_data.dart';
import '../../../core/utils/pdf_helper.dart';
import '../../history/presentation/history_screen.dart';
import '../../home/presentation/dashboard_screen.dart';
import '../../home/presentation/widgets/dashboard_bottom_nav.dart';
import '../../profile/presentation/profile_screen.dart';
import 'consultation_overview_screen.dart';

class ConsultationInvoiceScreen extends StatelessWidget {
  const ConsultationInvoiceScreen({
    super.key,
    required this.client,
    required this.dashboardData,
    this.userId = 'usuario_prueba',
    this.pdfGenerator,
  });

  final MockFolioClient client;
  final MockDashboardData dashboardData;
  final String userId;
  final PdfGenerator? pdfGenerator;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Factura'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF0E5DC7),
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton(
              tooltip: 'Perfil',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ProfileScreen(
                      userId: userId,
                      dashboardData: dashboardData,
                    ),
                  ),
                );
              },
              icon: const Icon(
                Icons.person_outline_rounded,
                color: Color(0xFF0E5DC7),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Folio: ${client.folio}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              'Cliente: ${client.name}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              'Dirección: ${client.address}',
              style: const TextStyle(fontSize: 14, color: Color(0xFF6E7A8F)),
            ),
            const SizedBox(height: 20),
            Text(
              'Consumo: ${client.consumptionKwh} kWh',
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 8),
            Text(
              'Recargo: ${client.rechargeAmount.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 20),
            Text(
              'Total a pagar: \$${client.totalToPay.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () async {
                      final messenger = ScaffoldMessenger.of(context);
                      final gen = pdfGenerator ?? generateInvoicePdf;
                      final path = await gen(client);
                      messenger.showSnackBar(
                        SnackBar(content: Text('PDF guardado en: $path')),
                      );
                    },
                    child: const Text('Guardar PDF'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      final gen = pdfGenerator ?? generateInvoicePdf;
                      final path = await gen(client);
                      await OpenFile.open(path);
                    },
                    child: const Text('Abrir PDF'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: DashboardBottomNav(
        labels: dashboardData.bottomNav,
        selectedIndex: 1,
        onHomeTap: () {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => DashboardScreen(
                data: dashboardData,
                userId: userId,
              ),
            ),
          );
        },
        onConsultationsTap: () {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => ConsultationOverviewScreen(
                dashboardData: dashboardData,
                userId: userId,
              ),
            ),
          );
        },
        onHistoryTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => HistoryScreen(
                dashboardData: dashboardData,
                userId: userId,
              ),
            ),
          );
        },
      ),
    );
  }
}
