import 'package:material_ui/material_ui.dart';
import 'package:bottom_translucid_navbar/src/core/export.dart';

/// Exports the public models used to configure and customize the navigation bar.
export 'package:bottom_translucid_navbar/src/core/export_models.dart'
  show 
    BottomNavBarConfig,
    BuiltInGradients, 
    Item, 
    PositionedValues, 
    TranslucidConfig;

/// A scaffold that integrates a customizable bottom navigation bar with
/// multiple screens.
///
/// The widget uses [IndexedStack] to manage screen navigation while
/// preserving the state of each screen.
/// 
/// Parameters:
/// 
/// [screens] defines the pages displayed by the scaffold.
/// [bottomNavBarItens] defines the navigation items.
/// [config] controls the appearance and behavior of the navigation bar.
/// [translucidConfig] controls the translucid effect manually.
/// [values] controls the navigation bar positioning.
/// [selectedIndex] defines the initial selected screen.
/// [appbar] optionally defines the scaffold app bar.
/// [backgroundColor] defines the scaffold background 
/// if your appBar has a rounded shape, [backgroundColor] must be assigned
/// [decoration] defines the background decoration of the scaffold.
/// [fit] controls how the stack fits its children.
class const NavigationScaffold({
  required final List<Widget> screens,
  required final List<Item> bottomNavBarItens,
  required final BottomNavBarConfig config,
  final TranslucidConfig? translucidConfig,
  final PositionedValues? values,
  final int? selectedIndex,
  final AppBar? appbar,
  final Color? backgroundColor,
  final Decoration? decoration,
  final StackFit? fit,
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

    if (_selected < 0) { _selected = 0; }

    if (_selected >= widget.screens.length) {
      _selected = widget.screens.length - 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_checkListsLength()) {
      return ErrorScaffold(
        screenLength: widget.screens.length, 
        itemLength: widget.bottomNavBarItens.length
      );
    }
    return Scaffold(
      appBar: widget.appbar,
      backgroundColor: widget.backgroundColor,
      body: DecoratedBox(
        decoration: widget.decoration ?? const BoxDecoration(),
        child: SafeArea(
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
                  config: widget.config,
                  selectedIndex: _selected,
                  itens: widget.bottomNavBarItens,
                  onTap: _selectScreen,
                  translucidConfig: widget.translucidConfig,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Validates the screen and navigation item lists.
  ///
  /// Returns `false` if both lists are empty or if their lengths differ.
  ///
  /// Also adjusts the selected index if it exceeds the available
  /// screen indices.
  bool _checkListsLength() {
    final checkEmpty = widget.screens.isEmpty && widget.bottomNavBarItens.isEmpty;
    final checkLength = widget.screens.length == widget.bottomNavBarItens.length;

    if (checkLength && _selected >= widget.screens.length) {
      _selected = widget.screens.isEmpty ? 0 : widget.screens.length - 1;
    }
    return !checkEmpty && checkLength;
  }

  /// Updates the selected screen.
  /// [index] The index of the screen to display.
  void _selectScreen({required int index}) {
    if (_selected == index) { return; }
    setState(() => _selected = index);
  }
}

/// Widget responsible for handling the bottom navigation bar
/// structure and its interactions.
///
/// Wraps [TranslucidGate] with a [GestureDetector] to optionally support
/// horizontal swipe navigation when [BottomNavBarConfig.isSlidable]
/// is enabled.
class const BottomNavBarStructure({
  required final BottomNavBarConfig config,
  required final int selectedIndex,
  required final List<Item> itens,
  required final OnTap onTap,
  final TranslucidConfig? translucidConfig,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragEnd: (details) => _slide(details: details),
      child: TranslucidGate(
        translucidConfig: translucidConfig,
        config: config,
        selectedIndex: selectedIndex,
        itens: itens,
        onTap: onTap,
      ),
    );
  }

  /// Handles horizontal swipe gestures.
  /// If [BottomNavBarConfig.isSlidable] is disabled, no action is performed.
  ///
  /// A rightward swipe selects the next item, while a leftward swipe
  /// selects the previous item.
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