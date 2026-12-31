import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Reusable shadows for common surfaces and controls.
class AppShadows {
  static final shadow6 = BoxShadow(
    color: Color(0xF4F5FAFF).withAlpha(153),
    offset: const Offset(0, -3),
    blurRadius: 6,
  );

  static final shadow4 = BoxShadow(
    color: AppColors.black.withAlpha(26),
    blurRadius: 10,
    offset: const Offset(0, 4),
  );

  static final shadowBlue20 = BoxShadow(
    color: AppColors.dialogCheck.withAlpha(97),
    blurRadius: 22,
    offset: const Offset(10, 9),
  );

  static final shadow14 = BoxShadow(
    color: AppColors.black.withAlpha(11),
    blurRadius: 14.5,
    offset: const Offset(0, 11),
  );

  static final shadow10 = BoxShadow(
    blurRadius: 10,
    color: Colors.black.withAlpha(1),
    offset: const Offset(0, 10),
  );

  static final shadowBlue = [
    BoxShadow(
      blurRadius: 10,
      color: Colors.black.withAlpha(1),
      offset: const Offset(0, 10),
    ),
    BoxShadow(
      blurRadius: 10,
      color: Colors.black.withAlpha(1),
      offset: const Offset(0, 10),
    ),
  ];

  static final shadowBlue2 = [
    BoxShadow(color: AppColors.blueShadow, spreadRadius: 1),
    BoxShadow(
      blurRadius: 2,
      color: AppColors.blueShadow2.withAlpha(120),
      offset: const Offset(0, 1),
    ),
  ];
}
