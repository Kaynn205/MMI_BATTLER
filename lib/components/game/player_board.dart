import 'package:material_ui/material_ui.dart';

import 'weapon.dart';

class PlayerBoard extends StatelessWidget {
  const PlayerBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.red,
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(7, (index) => Weapon(number: index + 1)),
        ),
      ),
    );
  }
}
