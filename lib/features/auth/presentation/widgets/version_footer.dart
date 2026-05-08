import 'package:flutter/material.dart';

import '../../../../app/app_theme.dart';

class VersionFooter extends StatelessWidget {
  const VersionFooter({
    super.key,
    required this.scale,
    required this.versionText,
    required this.noteText,
  });

  final double scale;
  final String versionText;
  final String noteText;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      runSpacing: 4,
      children: [
        Text(
          versionText,
          style: TextStyle(fontSize: 16 * scale, color: AppColors.mutedText),
        ),
        Text(
          '•',
          style: TextStyle(fontSize: 16 * scale, color: AppColors.mutedText),
        ),
        Text(
          noteText,
          style: TextStyle(fontSize: 16 * scale, color: AppColors.mutedText),
        ),
      ],
    );
  }
}
