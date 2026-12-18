import 'package:material_ui/material_ui.dart';
import 'package:bottom_translucid_navbar/src/core/ontap_helper.dart';
import 'package:bottom_translucid_navbar/src/models/item.dart';

class const BottomNavBarItem({
  required final Item item,
  required final int index,
  required final bool isSelected,
  required final BorderRadius itemBorderRadius,
  required final Color backgroundColor,
  required final Color foregroundColor,
  required final Color selectedBackgroundColor,
  required final Color selectedBorderColor,
  required final Color selectedItemColor,
  required final OnTap onTap,
  final double? iconScale,
  final double? selectedIconScale,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: itemBorderRadius,
      onTap: () => onTap(index: index),
      child: AnimatedContainer(
        curve: Curves.easeInOut,
        duration: const Duration(milliseconds: 300),
        padding: item.text != null ? const .all(5) : const .all(10),
        decoration: BoxDecoration(
          borderRadius: itemBorderRadius,
          border: .all(
            color: isSelected ? selectedBorderColor : Colors.transparent,
          ),
          color: isSelected ? selectedBackgroundColor : null,
        ),
        child: Column(
          mainAxisAlignment: .center,
          mainAxisSize: .min,
          children: [
            AnimatedScale(
              scale: item.text != null
                  ? isSelected
                        ? selectedIconScale ?? 1
                        : iconScale ?? .7
                  : isSelected
                  ? selectedIconScale ?? 1.6
                  : iconScale ?? 1.3,
              curve: Curves.easeInOut,
              duration: const Duration(milliseconds: 300),
              child: Icon(
                item.icon,
                color: isSelected ? selectedItemColor : foregroundColor,
              ),
            ),
            if (item.text != null) ...[
              Text(
                item.text!,
                style: TextStyle(
                  color: isSelected ? selectedItemColor : foregroundColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
