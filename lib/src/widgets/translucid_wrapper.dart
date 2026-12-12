import 'package:material_ui/material_ui.dart';
import 'dart:ui';

class const TranslucidWrapper({
  required final BorderRadius borderRadius,
  required final ImageFilter filter,
  required final Widget child,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: filter,
        child: child,
      ),
    );
  }
}