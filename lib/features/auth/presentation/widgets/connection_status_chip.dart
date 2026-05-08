import 'package:flutter/material.dart';

import '../../../../app/app_theme.dart';

class ConnectionStatusChip extends StatelessWidget {
  const ConnectionStatusChip({
    super.key,
    required this.scale,
    required this.statusText,
    required this.valueText,
  });

  final double scale;
  final String statusText;
  final String valueText;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 22 * scale, vertical: 12 * scale),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F4FA),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFD7DEEA)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.wifi_rounded, color: AppColors.success, size: 22 * scale),
          SizedBox(width: 12 * scale),
          Text(
            statusText,
            style: TextStyle(fontSize: 17 * scale, color: const Color(0xFF13233B)),
          ),
          SizedBox(width: 6 * scale),
          Text(
            valueText,
            style: TextStyle(fontSize: 17 * scale, fontWeight: FontWeight.w700, color: AppColors.success),
          ),
        ],
      ),
    );
  }
}
