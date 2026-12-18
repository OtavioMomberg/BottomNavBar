import 'package:material_ui/material_ui.dart';

/// Represents an item displayed in the bottom navigation bar.
/// Each item contains a optional text label and an icon.
final class const Item({
  /// The icon displayed by the navigation item.
  required final IconData icon,

  /// The text displayed below the item's icon.
  final String? text,
});
