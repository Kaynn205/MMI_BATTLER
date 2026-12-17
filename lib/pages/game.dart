import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mmi_battler/stores/models/weapon.dart';
import 'package:mmi_battler/stores/profiders/game_provider.dart';

import '../components/game/player_board.dart';
import '../components/game/no_mans_land.dart';

import 'package:mmi_battler/stores/profiders/catalog_profider.dart';

class Game extends ConsumerWidget {
  const Game({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(catalogProvider, (previous, next) {
      if (next.hasValue) {
        ref.read(gameProvider.notifier).hitPlayer1(10);
      }
    });

    final functionsGame = ref.read(gameProvider.notifier);

    final catalog = ref.watch(catalogProvider);
    final game = ref.watch(gameProvider);
    final gameFunc = ref.watch(gameProvider.notifier);

    final player1 = game.player1;
    final player2 = game.player2;

    final matchupList = gameFunc.calculateMatchup(player1, player2);

    return catalog.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text('Erreur : $err')),
      data: (weapons) => Scaffold(
        body: Stack(
          children: [
            // Ton jeu
            Column(
              children: [
                Expanded(flex: 4, child: PlayerBoard(player: player1)),
                // Zone centrale
                Expanded(flex: 2, child: NoMansLand(matchupList: matchupList)),

                Expanded(flex: 4, child: PlayerBoard(player: player2)),
              ],
            ),

            // Bouton sur le côté droit
            Positioned(
              //absolute
              left: 10,
              top: 200,
              child: FloatingActionButton(
                onPressed: () {
                  game.player1.addWeapon(
                    Weapon(id: 10, name: 'TEST', matchup: [5], rarity: 2),
                  );
                },
                child: const Icon(Icons.settings),
              ),
            ),

            // Deuxième bouton
            Positioned(
              right: 10,
              top: 200,
              child: FloatingActionButton(
                onPressed: () {
                  print('Deuxième bouton cliqué');
                },
                child: const Icon(Icons.refresh),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
