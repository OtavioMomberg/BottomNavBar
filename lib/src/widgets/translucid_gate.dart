import 'package:material_ui/material_ui.dart';
import 'package:bottom_translucid_navbar/src/core/ontap_helper.dart';
import 'package:bottom_translucid_navbar/src/core/navbar_colors.dart';
import 'package:bottom_translucid_navbar/src/models/bottom_nav_bar_config.dart';
import 'package:bottom_translucid_navbar/src/models/item.dart';
import 'package:bottom_translucid_navbar/src/widgets/bottom_navbar.dart';
import 'package:bottom_translucid_navbar/src/widgets/translucid_wrapper.dart';

class const TranslucidGate({
  required final BottomNavBarConfig config,
  required final int selectedIndex,
  required final List<Item> itens,
  required final OnTap onTap,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    if (config.isTranslucid) {
      return TranslucidWrapper(
        borderRadius: config.borderRadius,
        filter: config.filter ?? .blur(sigmaX: 1, sigmaY: 2),
        child: BottomNavBar(
          config: .internal(
            config: config,
            backgroundColor: NavBarColors.translucidBackgroundColor,
            borderColor: NavBarColors.translucidBorderColor,
            selectedBackgroundColor: NavBarColors.translucidSelectedItemColor,
          ),
          selectedIndex: selectedIndex,
          itens: itens,
          onTap: onTap,
        ),
      );
    }
    return BottomNavBar(
      config: .internal(
        config: config,
        backgroundColor: config.backgroundColor,
        borderColor: config.borderColor,
        selectedBackgroundColor: config.selectedBackgroundColor,
        isFloating: config.isFloating,
      ),
      selectedIndex: selectedIndex,
      itens: itens,
      onTap: onTap,
    );
  }
}