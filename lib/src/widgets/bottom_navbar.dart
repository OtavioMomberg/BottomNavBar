import 'package:material_ui/material_ui.dart';
import 'package:bottom_translucid_navbar/src/core/ontap_helper.dart';
import 'package:bottom_translucid_navbar/src/models/bottom_nav_bar_config.dart';
import 'package:bottom_translucid_navbar/src/models/item.dart';
import 'package:bottom_translucid_navbar/src/widgets/bottom_nav_bar_item.dart';

class const BottomNavBar({
  required final BottomNavBarConfig config,
  required final int selectedIndex,
  required final List<Item> itens,
  required final OnTap onTap,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: config.borderRadius,
      color: config.backgroundColor,
      elevation: config.isFloating ? 5 : 0,
      child: Container(
        height: config.height,
        decoration: BoxDecoration(
          borderRadius: config.borderRadius,
          border: .all(color: config.borderColor),
        ),
        child: Row(
          mainAxisAlignment: .spaceEvenly,
          children: List.generate(itens.length, (index) {
            return BottomNavBarItem(
              item: itens[index],
              index: index,
              isSelected: selectedIndex == index,
              itemBorderRadius: config.itemBorderRadius,
              backgroundColor: config.backgroundColor,
              foregroundColor: config.foregroundColor,
              selectedBackgroundColor: config.selectedBackgroundColor,
              selectedBorderColor: config.selectedBorderColor,
              selectedItemColor: config.selectedItemColor,
              onTap: onTap,
              iconScale: config.iconScale,
              selectedIconScale: config.selectedIconScale,
            );
          }),
        ),
      ),
    );
  }
}
