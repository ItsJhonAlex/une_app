import 'package:flutter/material.dart';

import '../../../../app/app_theme.dart';

class AuthLogo extends StatelessWidget {
  const AuthLogo({super.key, this.scale = 1.0});

  final double scale;

  @override
  Widget build(BuildContext context) {
    final logoSize = 146 * scale;
    final titleSize = 36 * scale;
    final subtitleSize = 18 * scale;

    return Column(
      children: [
        Container(
          width: logoSize,
          height: logoSize,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(24 * scale),
            boxShadow: const [
              BoxShadow(
                color: Color(0x26000000),
                blurRadius: 18,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(
            Icons.electrical_services_rounded,
            color: Colors.white,
            size: 56,
          ),
        ),
        SizedBox(height: 22 * scale),
        Text(
          'UNE',
          style: TextStyle(
            fontSize: titleSize,
            fontWeight: FontWeight.w800,
            color: AppColors.primary,
            letterSpacing: 0.6 * scale,
          ),
        ),
        SizedBox(height: 6 * scale),
        Text(
          'LECTORES MÓVILES',
          style: TextStyle(
            fontSize: subtitleSize,
            fontWeight: FontWeight.w700,
            color: AppColors.mutedText,
            letterSpacing: 5.2 * scale,
          ),
        ),
      ],
    );
  }
}
