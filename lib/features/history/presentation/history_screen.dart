import 'package:flutter/material.dart';

import '../../../core/mock/mock_app_data.dart';
import '../../../core/mock/visit_registry.dart';
import '../../home/presentation/dashboard_screen.dart';
import '../../home/presentation/widgets/dashboard_bottom_nav.dart';
import '../../profile/presentation/profile_screen.dart';
import '../../search/presentation/consultation_overview_screen.dart';
import 'history_detail_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({
    super.key,
    required this.dashboardData,
    this.userId = 'usuario_prueba',
  });

  final MockDashboardData dashboardData;
  final String userId;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String _selectedStatus = 'Todos';

  List<MockRecentItem> get _filteredItems {
    final mergedItems = VisitRegistry.mergeRecentItems(
      widget.dashboardData.recentItems,
    );

    return mergedItems.where((item) {
      if (_selectedStatus == 'Todos') return true;
      return item.status == _selectedStatus;
    }).toList();
  }

  void _showFilterOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Filtrar por estado',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _StatusChip(
                  label: 'Todos',
                  selected: _selectedStatus == 'Todos',
                  onTap: () {
                    setState(() => _selectedStatus = 'Todos');
                    Navigator.pop(context);
                  },
                ),
                _StatusChip(
                  label: 'Pendiente',
                  selected: _selectedStatus == 'Pendiente',
                  onTap: () {
                    setState(() => _selectedStatus = 'Pendiente');
                    Navigator.pop(context);
                  },
                ),
                _StatusChip(
                  label: 'Pagado',
                  selected: _selectedStatus == 'Pagado',
                  onTap: () {
                    setState(() => _selectedStatus = 'Pagado');
                    Navigator.pop(context);
                  },
                ),
                _StatusChip(
                  label: 'Mora',
                  selected: _selectedStatus == 'Mora',
                  onTap: () {
                    setState(() => _selectedStatus = 'Mora');
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  setState(() => _selectedStatus = 'Todos');
                  Navigator.pop(context);
                },
                child: const Text('Limpiar filtros'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredItems;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FC),
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        titleSpacing: 16,
        title: Row(
          children: const [
            CircleAvatar(
              radius: 20,
              backgroundColor: Color(0xFF0E5DC7),
              child: Icon(Icons.history, color: Colors.white),
            ),
            SizedBox(width: 12),
            Text(
              'Historial',
              style: TextStyle(
                color: Color(0xFF0E5DC7),
                fontWeight: FontWeight.w800,
                fontSize: 20,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: IconButton(
              tooltip: 'Perfil',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ProfileScreen(
                      userId: widget.userId,
                      dashboardData: widget.dashboardData,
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
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: TextButton.icon(
              onPressed: () {
                _showFilterOptions();
              },
              icon: const Icon(Icons.tune, color: Color(0xFF0E5DC7)),
              label: const Text(
                'Filtrar',
                style: TextStyle(color: Color(0xFF0E5DC7)),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
          children: [
            const Text(
              'Actividad reciente en campo',
              style: TextStyle(fontSize: 16, color: Color(0xFF6E7A8F)),
            ),
            const SizedBox(height: 18),
            // Group by date example: show one date header then a few cards
            const _DateHeader(label: 'Hoy, 24 Octubre'),
            const SizedBox(height: 12),
            ...items.map(
              (it) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _HistoryEntryCard(
                  item: it,
                  dashboardData: widget.dashboardData,
                  userId: widget.userId,
                ),
              ),
            ),
            const SizedBox(height: 8),
            const _DateHeader(label: 'Ayer, 23 Octubre'),
            const SizedBox(height: 12),
            // Repeat some items for yesterday (simple demo)
            ...items.reversed.map(
              (it) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _HistoryEntryCard(
                  item: it,
                  dashboardData: widget.dashboardData,
                  userId: widget.userId,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: DashboardBottomNav(
        labels: widget.dashboardData.bottomNav,
        selectedIndex: 2,
        onHomeTap: () {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => DashboardScreen(
                data: widget.dashboardData,
                userId: widget.userId,
              ),
            ),
          );
        },
        onConsultationsTap: () {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => ConsultationOverviewScreen(
                dashboardData: widget.dashboardData,
                userId: widget.userId,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ToneColors {
  const _ToneColors({required this.background, required this.foreground});

  final Color background;
  final Color foreground;
}

_ToneColors _statusTone(String tone) {
  switch (tone) {
    case 'danger':
      return const _ToneColors(
        background: Color(0xFFFDECEC),
        foreground: Color(0xFFD02B2B),
      );
    case 'warning':
      return const _ToneColors(
        background: Color(0xFFFFF3E0),
        foreground: Color(0xFFF29C1F),
      );
    default:
      return const _ToneColors(
        background: Color(0xFFE8F5E9),
        foreground: Color(0xFF2E7D32),
      );
  }
}

class _DateHeader extends StatelessWidget {
  const _DateHeader({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.schedule_outlined, color: Color(0xFF6E7A8F)),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
      ],
    );
  }
}

class _HistoryEntryCard extends StatelessWidget {
  const _HistoryEntryCard({
    required this.item,
    required this.dashboardData,
    required this.userId,
  });
  final MockRecentItem item;
  final MockDashboardData dashboardData;
  final String userId;

  IconData _iconForTone(String tone) {
    switch (tone) {
      case 'danger':
        return Icons.report_problem_rounded;
      case 'warning':
        return Icons.location_pin;
      default:
        return Icons.search_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tone = _statusTone(item.statusTone);
    final badgeLabel = VisitRegistry.getBadgeLabel(item.folio) ?? item.status;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFFFFFFF),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: const Color(0xFFDEE7F6)),
          ),
          child: Icon(
            _iconForTone(item.statusTone),
            color: const Color(0xFF6E7A8F),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE6EDF8)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Consulta de Medidor',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      item.timeAgo,
                      style: const TextStyle(color: Color(0xFF6E7A8F)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Medidor\n#A847-992',
                        style: const TextStyle(color: Color(0xFF6E7A8F)),
                        maxLines: 2,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Zona\nSector Norte 4',
                        style: const TextStyle(color: Color(0xFF6E7A8F)),
                        maxLines: 2,
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                            child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 10,
                        ),
                        decoration: BoxDecoration(
                          color: tone.background,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: tone.foreground,
                              size: 16,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                badgeLabel,
                                style: TextStyle(
                                  color: tone.foreground,
                                  fontSize: 13,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => HistoryDetailScreen(
                              item: item,
                              dashboardData: dashboardData,
                              userId: userId,
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        'Ver',
                        style: TextStyle(
                          color: Color(0xFF0E5DC7),
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: const Color(0xFFD9E4FF),
      labelStyle: TextStyle(
        color: selected ? const Color(0xFF0E5DC7) : const Color(0xFF6E7A8F),
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
