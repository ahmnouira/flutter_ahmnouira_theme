import 'package:ahmnouira_theme/ahmnouira_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppColors', () {
    test('provides the documented palette values', () {
      expect(AppColors.primary, const Color(0xff1D61E7));
      expect(AppColors.black, const Color(0xff111827));
      expect(AppColors.white, Colors.white);
      expect(AppColors.trans, Colors.transparent);
      expect(AppColors.error, const Color(0xffFB344F));
      expect(AppColors.gray5, const Color(0xffB5B5B5));
      expect(AppColors.yellow, const Color(0xffFFC700));
      expect(AppColors.yellow2, const Color(0xFffFE81A));
      expect(AppColors.purple3, const Color(0xffF8B1FA));
    });
  });

  test('exports the purple gradient preset', () {
    expect(AppGradients.purple11To12.colors, [
      AppColors.purple11,
      AppColors.purple12,
    ]);
  });

  group('AppSizes', () {
    test('provides common spacing values', () {
      expect(AppSizes.zero, 0);
      expect(AppSizes.sm, 12);
      expect(AppSizes.md, 16);
      expect(AppSizes.lg, 20);
      expect(AppSizes.xxxl, 32);
    });
  });

  group('AppTheme', () {
    test('creates a light Material theme', () {
      final theme = AppTheme.light();

      expect(theme.brightness, Brightness.light);
      expect(theme.primaryColor, AppColors.primary);
      expect(theme.appBarTheme.backgroundColor, AppColors.white);
    });

    test('creates a dark Material theme', () {
      final theme = AppTheme.dark();

      expect(theme.brightness, Brightness.dark);
      expect(theme.appBarTheme.foregroundColor, AppColors.white);
      expect(
        theme.bottomNavigationBarTheme.selectedItemColor,
        AppColors.primary,
      );
    });
  });

  test('AppVariant has primary and secondary variants', () {
    expect(AppVariant.values, [AppVariant.primary, AppVariant.secondary]);
  });
}
