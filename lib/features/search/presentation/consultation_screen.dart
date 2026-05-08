import 'package:flutter/material.dart';
import 'package:open_file/open_file.dart';

import '../../../core/mock/mock_app_data.dart';
import '../../../core/mock/visit_registry.dart';
import '../../../core/utils/pdf_helper.dart';
import '../../history/presentation/history_screen.dart';
import '../../home/presentation/dashboard_screen.dart';
import '../../home/presentation/widgets/dashboard_bottom_nav.dart';
import 'consultation_invoice_screen.dart';
import 'consultation_overview_screen.dart';

class ConsultationScreen extends StatefulWidget {
  const ConsultationScreen({
    super.key,
    required this.client,
    required this.dashboardData,
    this.userId = 'usuario_prueba',
  });

  final MockFolioClient client;
  final MockDashboardData dashboardData;
  final String userId;

  @override
  State<ConsultationScreen> createState() => _ConsultationScreenState();
}

class _ConsultationScreenState extends State<ConsultationScreen> {
  VisitRegistration? _visitRegistration;

  @override
  void initState() {
    super.initState();
    _visitRegistration = VisitRegistry.getByFolio(widget.client.folio);
  }

  Future<void> _registerVisit() async {
    final noteController = TextEditingController();
    String selectedResult = 'Completada';

    final result = await showModalBottomSheet<VisitRegistration>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (bottomContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final mediaQuery = MediaQuery.of(context);
            final bottomInset = mediaQuery.viewInsets.bottom;
            final bottomSafeArea = mediaQuery.viewPadding.bottom;
            return Padding(
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                bottomInset + bottomSafeArea + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Registrar visita',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Folio ${widget.client.folio} - ${widget.client.name}',
                    style: const TextStyle(color: Color(0xFF6E7A8F)),
                  ),
                  const SizedBox(height: 16),
                  const Text('Resultado'),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    initialValue: selectedResult,
                    items: const [
                      DropdownMenuItem(
                        value: 'Completada',
                        child: Text('Completada'),
                      ),
                      DropdownMenuItem(
                        value: 'No atendido',
                        child: Text('No atendido'),
                      ),
                      DropdownMenuItem(
                        value: 'Reagendada',
                        child: Text('Reagendada'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value == null) return;
                      setModalState(() => selectedResult = value);
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: noteController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Observaciones (opcional)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.of(bottomContext).pop(
                          VisitRegistration(
                            folio: widget.client.folio,
                            result: selectedResult,
                            notes: noteController.text.trim(),
                            createdAt: DateTime.now(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.save_rounded),
                      label: const Text('Guardar visita'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    if (!mounted || result == null) {
      return;
    }

    setState(() {
      _visitRegistration = result;
      VisitRegistry.upsert(result);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Visita registrada correctamente')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isVisitRegistered = _visitRegistration != null;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FC),
      appBar: AppBar(
        elevation: 0,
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
            const Text(
              'UNE LECTORES',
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
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.check_circle_rounded,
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
              _ClientHeaderCard(client: widget.client),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: _MetricCard(
                      label: 'Consumo',
                      value: '${widget.client.consumptionKwh} kWh',
                      icon: Icons.electrical_services_rounded,
                      iconColor: const Color(0xFF0E5DC7),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _MetricCard(
                      label: 'Recargo',
                      value: _formatCurrency(widget.client.rechargeAmount),
                      icon: Icons.warning_rounded,
                      iconColor: const Color(0xFFD02B2B),
                      valueColor: const Color(0xFFD02B2B),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              _TotalCard(totalToPay: widget.client.totalToPay),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: isVisitRegistered ? null : _registerVisit,
                  icon: Icon(
                    isVisitRegistered
                        ? Icons.verified_rounded
                        : Icons.how_to_reg_rounded,
                  ),
                  label: Text(
                    isVisitRegistered
                        ? 'Visita registrada'
                        : 'Registrar visita',
                  ),
                ),
              ),
              if (isVisitRegistered) ...[
                const SizedBox(height: 12),
                _VisitRegisteredCard(visit: _visitRegistration!),
              ],
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: _OutlineActionButton(
                      icon: Icons.receipt_long_rounded,
                      label: 'Ver factura',
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => ConsultationInvoiceScreen(
                              client: widget.client,
                              dashboardData: widget.dashboardData,
                              userId: widget.userId,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _OutlineActionButton(
                      icon: Icons.download_rounded,
                      label: 'Guardar offline',
                      onTap: () async {
                        final messenger = ScaffoldMessenger.of(context);
                        final path = await generateInvoicePdf(widget.client);
                        messenger.showSnackBar(
                          SnackBar(content: Text('Factura guardada: $path')),
                        );
                        try {
                          await OpenFile.open(path);
                        } catch (_) {}
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: DashboardBottomNav(
        labels: widget.dashboardData.bottomNav,
        selectedIndex: 1,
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
        onHistoryTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => HistoryScreen(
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

class _VisitRegisteredCard extends StatelessWidget {
  const _VisitRegisteredCard({required this.visit});

  final VisitRegistration visit;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFBDE2C3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Visita registrada',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: Color(0xFF2E7D32),
            ),
          ),
          const SizedBox(height: 6),
          Text('Resultado: ${visit.result}'),
          Text('Fecha: ${formatVisitDate(visit.createdAt)}'),
          if (visit.notes.isNotEmpty) Text('Notas: ${visit.notes}'),
        ],
      ),
    );
  }
}

class _ClientHeaderCard extends StatelessWidget {
  const _ClientHeaderCard({required this.client});

  final MockFolioClient client;

  @override
  Widget build(BuildContext context) {
    final tone = _statusTone(client.statusTone);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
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
                child: Text(
                  'Folio: ${client.folio}',
                  style: const TextStyle(
                    fontSize: 18,
                    color: Color(0xFF6E7A8F),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              _StatusBadge(
                label: client.status.toUpperCase(),
                background: tone.background,
                foreground: tone.foreground,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            client.name,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: Color(0xFF13233B),
              height: 1.1,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.location_on_rounded, color: Color(0xFF6E7A8F)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  client.address,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Color(0xFF6E7A8F),
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.iconColor,
    this.valueColor,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color iconColor;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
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
          Icon(icon, color: iconColor, size: 32),
          const SizedBox(height: 14),
          Text(
            label,
            style: const TextStyle(fontSize: 18, color: Color(0xFF6E7A8F)),
          ),
          const SizedBox(height: 10),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: valueColor ?? const Color(0xFF13233B),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TotalCard extends StatelessWidget {
  const _TotalCard({required this.totalToPay});

  final double totalToPay;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFD9E4FF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF9EB9FF)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'TOTAL A PAGAR',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0D4B9E),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _formatCurrency(totalToPay),
                  style: const TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF13233B),
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.payments_rounded,
            color: Color(0xFF6D93CD),
            size: 62,
          ),
        ],
      ),
    );
  }
}

class _OutlineActionButton extends StatelessWidget {
  const _OutlineActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 24),
      label: FittedBox(fit: BoxFit.scaleDown, child: Text(label)),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(56),
        side: const BorderSide(color: Color(0xFF6E7A8F)),
        foregroundColor: const Color(0xFF0D4B9E),
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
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

String _formatCurrency(double value) {
  final parts = value.toStringAsFixed(2).split('.');
  final integer = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => ',',
  );
  return '\$$integer.${parts[1]}';
}
