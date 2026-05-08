import 'package:flutter/material.dart';

class DashboardBottomNav extends StatelessWidget {
  const DashboardBottomNav({
    super.key,
    required this.labels,
    this.selectedIndex = 0,
    this.onHomeTap,
    this.onConsultationsTap,
    this.onHistoryTap,
  });

  final List<String> labels;
  final int selectedIndex;
  final VoidCallback? onHomeTap;
  final VoidCallback? onConsultationsTap;
  final VoidCallback? onHistoryTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 12,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
          child: Row(
            children: [
              _NavItem(
                icon: Icons.home_rounded,
                label: labels[0],
                selected: selectedIndex == 0,
                onTap: onHomeTap,
              ),
              _NavItem(
                icon: Icons.search_rounded,
                label: labels[1],
                selected: selectedIndex == 1,
                onTap: onConsultationsTap,
              ),
              _NavItem(
                icon: Icons.history_rounded,
                label: labels[2],
                selected: selectedIndex == 2,
                onTap: onHistoryTap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    this.selected = false,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final activeColor = const Color(0xFF0E5DC7);
    final inactiveColor = const Color(0xFF6E7A8F);

    final content = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFFEAF2FF) : Colors.transparent,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 30, color: selected ? activeColor : inactiveColor),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: selected ? activeColor : inactiveColor,
            ),
          ),
        ],
      ),
    );

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: content,
        ),
      ),
    );
  }
}
