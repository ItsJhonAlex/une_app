import 'package:flutter/material.dart';

import '../../../core/mock/mock_app_data.dart';
import '../../history/presentation/history_screen.dart';
import '../../profile/presentation/profile_screen.dart';
import '../../search/presentation/consultation_overview_screen.dart';
import '../../search/presentation/consultation_screen.dart';
import 'widgets/dashboard_bottom_nav.dart';
import 'widgets/dashboard_recent_card.dart';
import 'widgets/dashboard_summary_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.data, this.userId = 'usuario_prueba'});

  final MockDashboardData data;
  final String userId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FC),
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: false,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        titleSpacing: 16,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundColor: Color(0xFF0E5DC7),
              child: Icon(Icons.person, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Text(
              data.appTitle,
              style: const TextStyle(
                color: Color(0xFF0E5DC7),
                fontWeight: FontWeight.w800,
                fontSize: 20,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              tooltip: 'Perfil',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ProfileScreen(
                      userId: userId,
                      dashboardData: data,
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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.greeting,
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF13233B),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '${data.assignedRouteLabel} ${data.assignedRoute}',
                style: const TextStyle(fontSize: 22, color: Color(0xFF6E7A8F)),
              ),
              const SizedBox(height: 28),
              const Text(
                'Resumen de hoy',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF13233B),
                ),
              ),
              const SizedBox(height: 18),
              DashboardSummaryCard(
                pendingClients: data.pendingClients,
                subtitle: data.pendingSubtitle,
              ),
              const SizedBox(height: 18),
              DashboardRecentCard(
                title: data.recentTitle,
                items: data.recentItems,
                onItemTap: (item) {
                  final matchedClient = data.folioClients.firstWhere(
                    (client) => client.folio == item.folio,
                    orElse: () => data.folioClients.first,
                  );

                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ConsultationScreen(
                        client: matchedClient,
                        dashboardData: data,
                        userId: userId,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: DashboardBottomNav(
        labels: data.bottomNav,
        selectedIndex: 0,
        onConsultationsTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => ConsultationOverviewScreen(
                dashboardData: data,
                userId: userId,
              ),
            ),
          );
        },
        onHistoryTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => HistoryScreen(dashboardData: data, userId: userId),
            ),
          );
        },
      ),
    );
  }
}
