import 'package:material_ui/material_ui.dart';

/// Provides a collection of predefined gradients for customizing
/// the background of the bottom navigation scaffold.
///
/// All gradients are static constants and can be accessed directly
/// without creating an instance of this class.
final class const BuiltInGradients._() {
  /// A dark blue gradient with deep purple undertones.
  /// Suitable for dark-themed interfaces.
  static const blue = LinearGradient(
    begin: .topCenter,
    end: .bottomCenter,
    colors: [
      Color.fromARGB(255, 30, 29, 45),
      Color.fromARGB(255, 36, 33, 76),
      Color.fromARGB(255, 36, 31, 108),
    ],
  );

  /// A soft light green gradient with turquoise tones.
  /// Suitable for light and refreshing interfaces.
  static const lightGreen = LinearGradient(
    begin: .topCenter,
    end: .bottomCenter,
    colors: [
      Color.fromARGB(255, 178, 226, 227),
      Color.fromARGB(255, 135, 217, 220),
      Color.fromARGB(255, 74, 181, 184),
    ],
  );

  /// A warm gold gradient with soft yellow tones.
  /// Suitable for elegant and warm interfaces.
  static const gold = LinearGradient(
    begin: .topCenter,
    end: .bottomCenter,
    colors: [
      Color.fromARGB(255, 228, 227, 190),
      Color.fromARGB(255, 219, 216, 164),
      Color.fromARGB(255, 216, 212, 132),
    ],
  );

  /// A soft purple gradient with light lavender tones.
  /// Suitable for elegant and subtle interfaces.
  static const purple = LinearGradient(
    begin: .topCenter,
    end: .bottomCenter,
    colors: [
      Color.fromARGB(255, 155, 127, 194),
      Color.fromARGB(255, 174, 153, 204),
      Color.fromARGB(255, 211, 197, 231),
    ],
  );
}
