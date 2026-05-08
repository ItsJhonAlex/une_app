import 'package:flutter/material.dart';

import '../../../core/mock/mock_app_data.dart';
import '../../history/presentation/history_screen.dart';
import '../../home/presentation/dashboard_screen.dart';
import '../../home/presentation/widgets/dashboard_bottom_nav.dart';
import '../../profile/presentation/profile_screen.dart';
import 'consultation_screen.dart';

class ConsultationOverviewScreen extends StatefulWidget {
  const ConsultationOverviewScreen({
    super.key,
    required this.dashboardData,
    this.userId = 'usuario_prueba',
  });

  final MockDashboardData dashboardData;
  final String userId;

  @override
  State<ConsultationOverviewScreen> createState() =>
      _ConsultationOverviewScreenState();
}

class _ConsultationOverviewScreenState
    extends State<ConsultationOverviewScreen> {
  final _folioController = TextEditingController();
  final _routeController = TextEditingController();

  String _selectedStatus = 'Todos';

  List<MockFolioClient> get _filteredClients {
    return widget.dashboardData.folioClients.where((client) {
      final folioQuery = _folioController.text.trim();
      final routeQuery = _routeController.text.trim();
      final matchesFolio =
          folioQuery.isEmpty || client.folio.contains(folioQuery);
      final matchesRoute =
          routeQuery.isEmpty ||
          client.route.trim().toLowerCase().contains(
            routeQuery.trim().toLowerCase(),
          );
      final matchesStatus =
          _selectedStatus == 'Todos' || client.status == _selectedStatus;
      return matchesFolio && matchesRoute && matchesStatus;
    }).toList();
  }

  @override
  void dispose() {
    _folioController.dispose();
    _routeController.dispose();
    super.dispose();
  }

  void _goHome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => DashboardScreen(
          data: widget.dashboardData,
          userId: widget.userId,
        ),
      ),
    );
  }

  void _openClient(MockFolioClient client) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ConsultationScreen(
          client: client,
          dashboardData: widget.dashboardData,
          userId: widget.userId,
        ),
      ),
    );
  }

  void _showFilterOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (bottomContext) => Container(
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
                    Navigator.pop(bottomContext);
                  },
                ),
                _StatusChip(
                  label: 'Pendiente',
                  selected: _selectedStatus == 'Pendiente',
                  onTap: () {
                    setState(() => _selectedStatus = 'Pendiente');
                    Navigator.pop(bottomContext);
                  },
                ),
                _StatusChip(
                  label: 'Pagado',
                  selected: _selectedStatus == 'Pagado',
                  onTap: () {
                    setState(() => _selectedStatus = 'Pagado');
                    Navigator.pop(bottomContext);
                  },
                ),
                _StatusChip(
                  label: 'Mora',
                  selected: _selectedStatus == 'Mora',
                  onTap: () {
                    setState(() => _selectedStatus = 'Mora');
                    Navigator.pop(bottomContext);
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    _folioController.clear();
                    _routeController.clear();
                    _selectedStatus = 'Todos';
                  });
                  Navigator.pop(bottomContext);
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
    final filteredClients = _filteredClients;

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
              child: Icon(Icons.search, color: Colors.white),
            ),
            const SizedBox(width: 12),
            const Text(
              'Consultas',
              style: TextStyle(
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
                _showFilterOptions(context);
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Vista general',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF13233B),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Busca por folio, ruta o filtra por estado antes de abrir el cliente.',
                style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF6E7A8F),
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: _SearchField(
                      controller: _folioController,
                      label: 'Buscar por folio',
                      hintText: 'Ej. 100291',
                      icon: Icons.confirmation_number_rounded,
                      keyboardType: TextInputType.number,
                      onChanged: () => setState(() {}),
                      onClear: () {
                        setState(() {
                          _folioController.clear();
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SearchField(
                      controller: _routeController,
                      label: 'Buscar por ruta',
                      hintText: 'Ej. Norte 04',
                      icon: Icons.route_rounded,
                      keyboardType: TextInputType.text,
                      onChanged: () => setState(() {}),
                      onClear: () {
                        setState(() {
                          _routeController.clear();
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Text(
                    'Coincidencias: ${filteredClients.length}',
                    style: const TextStyle(
                      color: Color(0xFF6E7A8F),
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              if (filteredClients.isEmpty)
                const _EmptyState()
              else
                ...filteredClients.map(
                  (client) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _ConsultationClientCard(
                      client: client,
                      onTap: () => _openClient(client),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: DashboardBottomNav(
        labels: widget.dashboardData.bottomNav,
        selectedIndex: 1,
        onHomeTap: _goHome,
        onConsultationsTap: () {},
        onHistoryTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) =>
                  HistoryScreen(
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

class _SearchField extends StatefulWidget {
  const _SearchField({
    required this.controller,
    required this.label,
    required this.hintText,
    required this.icon,
    required this.keyboardType,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final String label;
  final String hintText;
  final IconData icon;
  final TextInputType keyboardType;
  final VoidCallback onChanged;
  final VoidCallback onClear;

  @override
  State<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<_SearchField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: Color(0xFF13233B),
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: widget.controller,
          keyboardType: widget.keyboardType,
          onChanged: (_) {
            widget.onChanged();
            setState(() {});
          },
          decoration: InputDecoration(
            hintText: widget.hintText,
            prefixIcon: Icon(widget.icon),
            suffixIcon: widget.controller.text.isEmpty
                ? null
                : IconButton(
                    onPressed: () {
                      widget.onClear();
                      setState(() {});
                    },
                    icon: const Icon(Icons.clear_rounded),
                  ),
          ),
        ),
      ],
    );
  }
}

class _ConsultationClientCard extends StatelessWidget {
  const _ConsultationClientCard({required this.client, required this.onTap});

  final MockFolioClient client;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tone = _statusTone(client.statusTone);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFD0D8E8)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x10000000),
                blurRadius: 14,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Folio: ${client.folio}',
                          style: const TextStyle(
                            fontSize: 18,
                            color: Color(0xFF6E7A8F),
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          client.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF13233B),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Ruta: ${client.route}',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color(0xFF6E7A8F),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  _StatusBadge(
                    label: client.status,
                    background: tone.background,
                    foreground: tone.foreground,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.location_on_rounded,
                      color: Color(0xFF6E7A8F),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      client.address,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Color(0xFF6E7A8F),
                        height: 1.3,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: foreground.withValues(alpha: 0.22)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w800,
          color: foreground,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(
              Icons.manage_search_rounded,
              size: 64,
              color: Color(0xFF6E7A8F),
            ),
            SizedBox(height: 12),
            Text(
              'No hay coincidencias con esos filtros',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF13233B),
              ),
            ),
          ],
        ),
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
