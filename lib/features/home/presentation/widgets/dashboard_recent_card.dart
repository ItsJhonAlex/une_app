import 'package:flutter/material.dart';

import '../../../../core/mock/mock_app_data.dart';

class DashboardRecentCard extends StatelessWidget {
  const DashboardRecentCard({
    super.key,
    required this.title,
    required this.items,
    this.onItemTap,
  });

  final String title;
  final List<MockRecentItem> items;
  final ValueChanged<MockRecentItem>? onItemTap;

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
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF13233B),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.history_rounded,
                  color: Color(0xFF6E7A8F),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          for (var index = 0; index < items.length; index++) ...[
            _RecentItemRow(item: items[index], onTap: onItemTap),
            if (index != items.length - 1) const Divider(height: 28),
          ],
        ],
      ),
    );
  }
}

class _RecentItemRow extends StatelessWidget {
  const _RecentItemRow({required this.item, this.onTap});

  final MockRecentItem item;
  final ValueChanged<MockRecentItem>? onTap;

  @override
  Widget build(BuildContext context) {
    final tone = _statusTone(item.statusTone);

    final content = Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Folio: ${item.folio}',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF13233B),
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Icon(
                    Icons.access_time_rounded,
                    size: 18,
                    color: Color(0xFF6E7A8F),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    item.timeAgo,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Color(0xFF6E7A8F),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        _StatusBadge(
          label: item.status,
          background: tone.background,
          foreground: tone.foreground,
        ),
      ],
    );

    if (onTap == null) {
      return content;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => onTap?.call(item),
        borderRadius: BorderRadius.circular(16),
        child: content,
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
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: foreground.withValues(alpha: 0.22)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: foreground,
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
