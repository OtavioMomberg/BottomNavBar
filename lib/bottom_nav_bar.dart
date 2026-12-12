import 'package:material_ui/material_ui.dart';
import 'package:bottom_nav_bar/src/core/export.dart';

export 'package:bottom_nav_bar/src/core/export_models.dart' 
  show BottomNavBarConfig, Item, PositionedValues;

class const NavigationScaffold({
  required final List<Widget> screens,
  required final List<Item> bottomNavBarItens,
  required final BottomNavBarConfig config,
  final PositionedValues? values,
  final AppBar? appbar,
  final Color? backgroundColor,
  final StackFit? fit,
  final int? selectedIndex,
  super.key,
}) extends StatefulWidget {
  @override
  State<NavigationScaffold> createState() => _NavigationScaffoldState();
}

class _NavigationScaffoldState extends State<NavigationScaffold> {
  late int _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.selectedIndex ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    if (!_checkListsLength()) {
      return const Scaffold(
        backgroundColor: Colors.red,
        body: Center(
          child: Text(
            "[ERROR]: Lists provided must be the same length "
            "and can't be empty.",
            style: TextStyle(
              color: Colors.yellow,
              fontSize: 20,
              fontWeight: .bold,
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: widget.appbar,
      backgroundColor: widget.backgroundColor,
      body: SafeArea(
        child: Stack(
          fit: widget.fit ?? .loose,
          children: [
            IndexedStack(
              index: _selected, 
              children: widget.screens,
            ),
            Positioned(
              top: widget.values?.top,
              right: widget.values?.right,
              left: widget.values?.left,
              bottom: widget.values?.bottom,
              child: BottomNavBarStructure(
                selectedIndex: _selected,
                config: widget.config,
                itens: widget.bottomNavBarItens,
                onTap: _selectScreen,
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _checkListsLength() {
    if (widget.screens.isEmpty && widget.bottomNavBarItens.isEmpty) {
      return false;
    }
    return widget.screens.length == widget.bottomNavBarItens.length;
  }

  void _selectScreen({required int index}) {
    if (_selected == index) { return; }
    setState(() => _selected = index);
  }
}

class const BottomNavBarStructure({
  required final int selectedIndex,
  required final BottomNavBarConfig config,
  required final List<Item> itens,
  required final OnTap onTap,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragEnd: (details) => _slide(details: details),
      child: TranslucidGate(
        config: config,
        selectedIndex: selectedIndex,
        itens: itens,
        onTap: onTap,
      ),
    );
  }

  void _slide({required DragEndDetails details}) {
    if (!config.isSlidable) { return; }

    final velocity = details.primaryVelocity;
    if (velocity == null) { return; }

    if (velocity > 0) {
      if (selectedIndex + 1 == itens.length) { return; }
      return onTap(index: selectedIndex + 1);
    }
    if (selectedIndex - 1 >= 0) { 
      return onTap(index: selectedIndex - 1); 
    }
  }
}