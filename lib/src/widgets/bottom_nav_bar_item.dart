import 'package:material_ui/material_ui.dart';
import 'package:bottom_translucid_navbar/src/core/navbar_colors.dart';
import 'package:bottom_translucid_navbar/src/core/ontap_helper.dart';
import 'package:bottom_translucid_navbar/src/models/item.dart';

class const BottomNavBarItem({
  required final Item item,
  required final bool isSelected,
  required final int index,
  required final Color backgroundColor,
  required final Color selectedItemColor,
  required final Color foregroundColor,
  required final BorderRadius itemBorderRadius,
  required final OnTap onTap,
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
        padding: const .all(5),
        decoration: BoxDecoration(
          borderRadius: itemBorderRadius,
          border: .all(color: backgroundColor),
          color: isSelected ? NavBarColors.translucidSelectedItemColor : null,
        ),
        child: Column(
          mainAxisAlignment: .center,
          mainAxisSize: .min,
          children: [
            AnimatedScale(
              scale: isSelected ? 1 : .7,
              curve: Curves.easeInOut,
              duration: const Duration(milliseconds: 300),
              child: Icon(
                item.icon,
                color: isSelected ? selectedItemColor : foregroundColor,
              ),
            ),
            Text(
              item.text,
              style: TextStyle(
                color: isSelected ? selectedItemColor : foregroundColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
