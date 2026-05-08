import 'package:flutter/material.dart';

import '../../../core/mock/mock_app_data.dart';
import '../../home/presentation/dashboard_screen.dart';
import '../../home/presentation/widgets/dashboard_bottom_nav.dart';
import '../../profile/presentation/profile_screen.dart';
import '../../search/presentation/consultation_overview_screen.dart';

class HistoryDetailScreen extends StatelessWidget {
  const HistoryDetailScreen({
    super.key,
    required this.item,
    required this.dashboardData,
    this.userId = 'usuario_prueba',
  });

  final MockRecentItem item;
  final MockDashboardData dashboardData;
  final String userId;

  Color _colorForTone(String tone) {
    switch (tone) {
      case 'danger':
        return const Color(0xFFD84949);
      case 'warning':
        return const Color(0xFFFFA500);
      default:
        return const Color(0xFF2ECC71);
    }
  }

  IconData _iconForTone(String tone) {
    switch (tone) {
      case 'danger':
        return Icons.report_problem_rounded;
      case 'warning':
        return Icons.location_pin;
      default:
        return Icons.check_circle_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tone = _colorForTone(item.statusTone);
    final icon = _iconForTone(item.statusTone);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFFAFAFF),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF0E5DC7)),
          onPressed: () => Navigator.of(context).pop(),
        ),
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
        title: const Text(
          'Detalles del Historial',
          style: TextStyle(
            color: Color(0xFF1A1A2E),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card with main info
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFFAFAFF),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFDEE7F6)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status indicator with icon
                  Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: tone.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Icon(icon, color: tone, size: 28),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.status,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: tone,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Estado de la consulta',
                              style: TextStyle(
                                fontSize: 13,
                                color: const Color(0xFF6E7A8F),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Divider
                  Container(height: 1, color: const Color(0xFFDEE7F6)),
                  const SizedBox(height: 24),
                  // Folio detail
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Folio',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF6E7A8F),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.folio,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A1A2E),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Time detail
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Hace',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF6E7A8F),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.timeAgo,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A1A2E),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Spacer(),
            // Action buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFEBF2FF),
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Volver',
                      style: TextStyle(
                        color: Color(0xFF0E5DC7),
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: DashboardBottomNav(
        labels: dashboardData.bottomNav,
        selectedIndex: 2,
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
      ),
    );
  }
}
