import 'dart:ui';

/// Configuration class used to customize the translucid effect
/// manually if [isTranslucid] = ´true´.
///
/// Example:
/// ```dart
/// TranslucidConfig(
///   backgroundColor: Colors.white.withValues(alpha: .05),
///   borderColor: Colors.white.withValues(alpha: .3),
///   selectedBackgroundColor: Colors.white.withValues(alpha: .1),
///   selectedBorderColor: Colors.transparent,
/// )
/// ```
final class const TranslucidConfig({
  /// Controls the background color of the bottom navbar.
  required final Color backgroundColor,

  /// Defines the border color of the bottom navbar.
  required final Color borderColor,

  /// The background color of the selected item.
  required final Color selectedBackgroundColor,

  /// The border color of the selected item.
  required final Color selectedBorderColor,

  /// Filter effect to make it translucid.
  final ImageFilter? filter,
});
