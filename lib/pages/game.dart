import 'package:material_ui/material_ui.dart';

import '../components/game/player_board.dart';
import '../components/game/no_mans_land.dart';

class Game extends StatelessWidget {
  const Game({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: const [
          // Plateau du joueur 1 (haut)
          Expanded(flex: 4 , child: PlayerBoard()),

          // Zone centrale
          Expanded(flex: 2, child: NoMansLand()),

          // Plateau du joueur 2 (bas)
          Expanded(flex: 4, child: PlayerBoard()),
        ],
      ),
    );
  }
}
