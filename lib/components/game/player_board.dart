import 'package:material_ui/material_ui.dart';
import 'package:mmi_battler/stores/models/player.dart';

import 'weapon.dart';

class PlayerBoard extends StatelessWidget {
  const PlayerBoard({super.key, required this.player});
  final Player player;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.red,
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            player.playerBoard.weapons.length,
            (index) => Weapon(name: player.playerBoard.weapons[index].name),
          ),
        ),
      ),
    );
  }
}
