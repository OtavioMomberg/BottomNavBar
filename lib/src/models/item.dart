import 'package:material_ui/material_ui.dart';

/// Represents an item displayed in the bottom navigation bar.
/// Each item contains a text label and an icon.
final class const Item({
  /// The text displayed below the item's icon.
  required final String text,

  /// The icon displayed by the navigation item.
  required final IconData icon,
});