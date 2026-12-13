# Bottom Nav Bar

A customizable Flutter package for creating bottom navigation bars, featuring screen navigation, horizontal swipe gestures, translucent effects, and flexible positioning.

## ✨ Features

- Navigate between multiple screens using `IndexedStack`.
- Customizable navigation bar items.
- Horizontal swipe gesture navigation.
- Translucent effect using `BackdropFilter` and `ImageFilter`.
- Floating navigation bar with elevation support.
- Customizable colors, borders, dimensions, and border radius.
- Flexible navigation bar positioning.
- Set the initially selected screen.

## 📦 Installation

Add the package to your Flutter project:

```bash
flutter pub add bottom_translucid_navbar
```

## 🚀 Getting Started

First, import the package:

```dart
import 'package:material_ui/material_ui.dart';
import 'package:bottom_translucid_navbar/bottom_translucid_navbar.dart';
```

### Creating a Navigation Bar

The main component is `NavigationScaffold`. It receives a list of screens, a list of navigation items, and a configuration object.

```dart
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: NavigationScaffold(
        screens: const [
          Screen1(),
          Screen2(),
          Screen3(),
        ],
        bottomNavBarItens: const [
          Item(
            text: 'Home',
            icon: Icons.home,
          ),
          Item(
            text: 'Favorites',
            icon: Icons.favorite,
          ),
          Item(
            text: 'Settings',
            icon: Icons.settings,
          ),
        ],
        config: BottomNavBarConfig(
          height: 70,
          borderRadius: BorderRadius.circular(20),
          itemBorderRadius: BorderRadius.circular(12),
          backgroundColor: Colors.white,
          borderColor: Colors.grey,
          selectedItemColor: Colors.blue,
          foregroundColor: Colors.black,
        ),
      ),
    );
  }
}
```

`NavigationScaffold` automatically manages the selected index and switches between screens using `IndexedStack`.

## ⚙️ Configuration

`BottomNavBarConfig` allows you to customize the navigation bar's appearance and behavior.

| Property | Type | Default | Description |
|---|---|---|---|
| `height` | `double` | Required | Navigation bar height. |
| `isSlidable` | `bool` | `false` | Enables horizontal swipe navigation. |
| `isTranslucid` | `bool` | `false` | Enables the translucent effect. |
| `isFloating` | `bool` | `false` | Enables elevation for the navigation bar. |
| `borderRadius` | `BorderRadius` | `BorderRadius.zero` | Navigation bar border radius. |
| `itemBorderRadius` | `BorderRadius` | `BorderRadius.zero` | Navigation item border radius. |
| `borderColor` | `Color` | `Colors.white` | Navigation bar border color. |
| `backgroundColor` | `Color` | `Colors.white` | Navigation bar background color. |
| `selectedItemColor` | `Color` | `Colors.blue` | Selected item color. |
| `foregroundColor` | `Color` | `Colors.black` | Unselected item color. |
| `filter` | `ImageFilter?` | `null` | Filter used by the translucent effect. |

### Swipe Navigation

To allow users to switch between screens by swiping horizontally over the navigation bar, enable `isSlidable`:

```dart
config: BottomNavBarConfig(
  height: 70,
  isSlidable: true,
),
```

When enabled:
- Swipe right to left select the previous item.
- Swipe left to right select the next item.

Navigation respects the available screen boundaries.

### Translucent Effect

To enable the translucent and blurred background effect:

```dart
config: BottomNavBarConfig(
  height: 70,
  isTranslucid: true,
  borderRadius: BorderRadius.circular(25),
),
```

You can also customize the blur filter:

```dart
import 'dart:ui';

config: BottomNavBarConfig(
  height: 70,
  isTranslucid: true,
  filter: ImageFilter.blur(
    sigmaX: 5,
    sigmaY: 5,
  ),
),
```

If no filter is provided, the package uses a default blur effect.

### Floating Navigation Bar

To enable elevation:

```dart
config: BottomNavBarConfig(
  height: 70,
  isFloating: true,
),
```

## 📍 Custom Positioning

The `values` property allows you to control the navigation bar's position inside the `Stack`.

Use `PositionedValues` to specify the desired offsets:

```dart
NavigationScaffold(
  screens: screens,
  bottomNavBarItens: itens,
  config: config,
  values: const PositionedValues(
    left: 10,
    right: 10,
    bottom: 10,
  ),
)
```

Available properties:

- `top`
- `right`
- `bottom`
- `left`

All positioning values are optional.

## 🎯 Initially Selected Screen

The `selectedIndex` property allows you to define which screen is displayed initially:

```dart
NavigationScaffold(
  screens: screens,
  bottomNavBarItens: itens,
  config: config,
  selectedIndex: 1,
)
```

Indexes start at zero, so `1` selects the second item.

## 🛠️ NavigationScaffold Properties

| Property | Type | Description |
|---|---|---|
| `screens` | `List<Widget>` | List of application screens. |
| `bottomNavBarItens` | `List<Item>` | Navigation items corresponding to the screens. |
| `config` | `BottomNavBarConfig` | Navigation bar configuration. |
| `values` | `PositionedValues?` | Custom positioning values. |
| `appbar` | `AppBar?` | Application AppBar. |
| `backgroundColor` | `Color?` | Scaffold background color. |
| `fit` | `StackFit?` | Stack sizing behavior. |
| `selectedIndex` | `int?` | Initially selected screen index. |

## ⚠️ Important Notes

- The number of screens must match the number of navigation items.
- Neither list can be empty.
- Indexes start at zero.
- When using a `ListView` or another scrollable widget, it is recommended to add bottom padding to prevent the last element from being obscured by the navigation bar.

Example:

```dart
ListView(
  padding: const EdgeInsets.only(bottom: 90),
  children: [
    // Your screen content
  ],
)
```

## 📄 License

This project is available under the MIT License.