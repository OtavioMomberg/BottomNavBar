import 'package:material_ui/material_ui.dart';
import 'dart:ui';

final class const BottomNavBarConfig({
  required final double height,
  final bool isSlidable = false,
  final bool isTranslucid = false,
  final bool isFloating = false,
  final BorderRadius borderRadius = .zero,
  final BorderRadius itemBorderRadius = .zero,
  final Color borderColor = Colors.white,
  final Color backgroundColor = Colors.white,
  final Color selectedItemColor = Colors.blue,
  final Color foregroundColor = Colors.black,
  final ImageFilter? filter,
}) {
  factory internal({
    required BottomNavBarConfig config,
    required Color backgroundColor,
    required Color borderColor,
    bool isFloating = false,
  }) {
    return BottomNavBarConfig(
      height: config.height,
      isSlidable: config.isSlidable,
      isTranslucid: config.isTranslucid,
      isFloating: isFloating,
      borderRadius: config.borderRadius,
      itemBorderRadius: config.itemBorderRadius,
      borderColor: borderColor,
      backgroundColor: backgroundColor,
      selectedItemColor: config.selectedItemColor,
      foregroundColor: config.foregroundColor,
      filter: config.filter,
    );
  }
}