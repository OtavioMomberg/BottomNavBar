import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:bottom_translucid_navbar/bottom_nav_bar.dart';
import 'package:bottom_translucid_navbar/example/screens/s1.dart';
import 'package:bottom_translucid_navbar/example/screens/s2.dart';
import 'package:bottom_translucid_navbar/example/screens/s3.dart';
import 'package:bottom_translucid_navbar/example/screens/s4.dart';

void main() {
  runApp(const NavBar());
}

class const NavBar({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "BottomNavBar",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: NavigationScaffold(
        appbar: AppBar(
          toolbarHeight: 0,
          surfaceTintColor: Colors.transparent,
          backgroundColor: Colors.blue,
          systemOverlayStyle: SystemUiOverlayStyle(
            systemNavigationBarColor: Colors.blue,
            systemNavigationBarContrastEnforced: false
          ),
        ),
        backgroundColor: Colors.blue,
        screens: const [
          S1(),
          S2(),
          S3(),
          S4(),
        ], 
        bottomNavBarItens: [
          Item(text: "Home", icon: Icons.home),
          Item(text: "Contact", icon: Icons.contact_page),
          Item(text: "Alarm", icon: Icons.access_alarm_outlined),
          Item(text: "Landscape", icon: Icons.landscape),
        ],
        values: PositionedValues(
          right: 10,
          left: 10,
          bottom: 10,
        ),
        config: BottomNavBarConfig(
          height: 70,
          isSlidable: true,
          isTranslucid: true,
          borderRadius: const .all(.circular(30)),
          itemBorderRadius: const .all(.circular(12)),
          foregroundColor: Colors.white,
          selectedItemColor: Colors.blue.shade900,
        ),
      ),
    );
  }
}