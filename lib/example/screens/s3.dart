import 'package:material_ui/material_ui.dart';

class S3 extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const .only(bottom: 80),
            itemCount: 500,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text("ITEM 3: $index"),
              );
            }
          ),
        )
      ],
    );
  }
}
