import 'package:material_ui/material_ui.dart';

/// Configuration class used to customize the appearance and behavior
/// of the bottom navigation bar.
///
/// Provides options for height, colors, border radius,
/// translucent effects and swipe navigation.
///
/// Example:
/// ```dart
/// BottomNavBarConfig(
///   height: 65,
///   isFloating: true,
///   isSlidable: true,
///   backgroundColor: Colors.white,
/// )
/// ```
final class const BottomNavBarConfig({
  /// The height of the navigation bar.
  required final double height,

  /// Enables horizontal swipe navigation between screens.
  /// Defaults to `false`.
  final bool isSlidable = false,

  /// Enables the translucent background effect.
  /// Defaults to `false`.
  final bool isTranslucid = false,

  /// Enables the floating appearance of the navigation bar.
  /// Defaults to `false`.
  final bool isFloating = false,

  /// Defines the border radius of the navigation bar.
  /// Defaults to [BorderRadius.zero].
  final BorderRadius borderRadius = .zero,

  /// Defines the border radius of individual navigation items.
  /// Defaults to [BorderRadius.zero].
  final BorderRadius itemBorderRadius = .zero,

  /// Defines the background color of the navigation bar.
  /// Defaults to [Colors.white].
  final Color backgroundColor = Colors.white,

  /// Defines the border color of the navigation bar.
  /// Defaults to [Colors.white].
  final Color borderColor = Colors.white,

  /// Defines the color of unselected navigation items.
  /// Defaults to [Colors.black].
  final Color foregroundColor = Colors.black,

  // Defines the backgroundcolor of the selected navigation item.
  /// Defaults to [Colors.white].
  final Color selectedBackgroundColor = Colors.white,

  // Defines the border color of the selected navigation item.
  /// Defaults to [Colors.white].
  final Color selectedBorderColor = Colors.white,

  /// Defines the color of the selected navigation item.
  /// Defaults to [Colors.blue].
  final Color selectedItemColor = Colors.blue,

  /// The icon scale in the bottom navbar.
  final double? iconScale,

  /// The icon scale when the item is selected.
  final double? selectedIconScale,
}) {
  /// Creates an internal configuration based on an existing configuration.
  /// Allows overriding background and border colors while preserving
  /// the other configuration properties.
  factory internal({
    required BottomNavBarConfig config,

    /// The background color used by the internal configuration.
    required Color backgroundColor,

    /// The border color used by the internal configuration.
    required Color borderColor,

    /// The backgroundcolor used by the internal configuration.
    required Color selectedBackgroundColor,

    // Defines the border color of the selected navigation item.
    required Color selectedBorderColor,

    /// Determines whether the navigation bar uses floating elevation.
    bool isFloating = false,
  }) {
    return BottomNavBarConfig(
      height: config.height,
      isSlidable: config.isSlidable,
      isTranslucid: config.isTranslucid,
      isFloating: isFloating,
      borderRadius: config.borderRadius,
      itemBorderRadius: config.itemBorderRadius,
      backgroundColor: backgroundColor,
      borderColor: borderColor,
      foregroundColor: config.foregroundColor,
      selectedBackgroundColor: selectedBackgroundColor,
      selectedBorderColor: selectedBorderColor,
      selectedItemColor: config.selectedItemColor,
      iconScale: config.iconScale,
      selectedIconScale: config.selectedIconScale,
    );
  }
}
