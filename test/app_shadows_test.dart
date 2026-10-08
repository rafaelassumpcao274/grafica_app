import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unilith_app/features/ordemServico/presentation/core/theme.dart';

void main() {
  group('AppShadows', () {
    test('modo padrão (sem flag) é light', () {
      expect(AppShadows.mode, ShadowMode.light);
      final original = [
        BoxShadow(
            color: Colors.blue.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4)),
      ];
      final result = AppShadows.of(original);
      expect(result, hasLength(1));
      expect(result.first.blurRadius, lessThan(original.first.blurRadius));
      expect(AppShadows.elevation(2), 1);
      expect(AppShadows.elevation(0), 0);
    });

    test('lighten reduz blur e deslocamento e realça a opacidade', () {
      final light = AppShadows.lighten(BoxShadow(
          color: Colors.blue.withValues(alpha: 0.04),
          blurRadius: 12,
          offset: const Offset(0, 4)));
      expect(light.blurRadius, closeTo(3.6, 0.001));
      expect(light.offset, const Offset(0, 1.6));
      expect(light.color.a, greaterThan(0.04));
      expect(light.color.a, lessThanOrEqualTo(1.0));
    });

    test('blur fica limitado entre 2 e 5, mesmo para sombras grandes', () {
      final big = AppShadows.lighten(const BoxShadow(
          color: Colors.black, blurRadius: 40, offset: Offset(0, 10)));
      final tiny = AppShadows.lighten(const BoxShadow(
          color: Colors.black, blurRadius: 2, offset: Offset(0, 1)));
      expect(big.blurRadius, 5);
      expect(tiny.blurRadius, 2);
    });
  });
}
