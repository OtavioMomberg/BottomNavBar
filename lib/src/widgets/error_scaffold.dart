import 'package:material_ui/material_ui.dart';

class const ErrorScaffold({
  required final int screenLength,
  required final int itemLength,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Padding(
            padding: .symmetric(horizontal: 10),
            child: Text(
              "[ERROR]: Lists provided must be the same length "
              "and can't be empty.\n",
              style: TextStyle(
                color: Colors.yellow,
                fontSize: 20,
                fontWeight: .bold,
              ),
            ),
          ),
          Padding(
            padding: .symmetric(horizontal: 10),
            child: Align(
              alignment: .centerLeft,
              child: Text(
                "[Screens List Length]: $screenLength\n"
                "[Itens List Length]: $itemLength",
                style: TextStyle(
                  color: Colors.yellow,
                  fontSize: 18,
                  fontWeight: .bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
