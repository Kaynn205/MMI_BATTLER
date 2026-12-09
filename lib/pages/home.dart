import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mmi_battler/stores/profiders/catalog_profider.dart';
import 'package:mmi_battler/stores/profiders/game_provider.dart';

import './local_lobby.dart';
import './online_lobby.dart';

class MyHomePage extends ConsumerWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(catalogProvider, (previous, next) {
      if (next.hasValue) {
        ref.read(gameProvider.notifier).hitPlayer1(10);
      }
    });

    final catalog = ref.watch(catalogProvider);
    final game = ref.watch(gameProvider);

    return catalog.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text('Erreur : $err')),
      data: (weapons) => Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Text(
                'MMI Battler ${game.player1.hp}',
                style: TextStyle(fontSize: 128, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.read(gameProvider.notifier).hitPlayer1(10);
                },
                child: const Text(
                  'Jouer contre un ordinateur',
                  style: TextStyle(fontSize: 32),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LocalLobbyPage(),
                    ),
                  );
                },
                child: const Text(
                  'Jouer en local',
                  style: TextStyle(fontSize: 32),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OnlineLobbyPage(),
                    ),
                  );
                },
                child: const Text(
                  'Jouer en ligne',
                  style: TextStyle(fontSize: 32),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    // return Scaffold(
    //   body: Center(
    //     child: Column(
    //       mainAxisAlignment: .center,
    //       children: [
    //         const Text(
    //           'MMI Battler',
    //           style: TextStyle(fontSize: 128, fontWeight: FontWeight.bold),
    //         ),
    //         const SizedBox(height: 16),
    //         ElevatedButton(
    //           onPressed: () {},
    //           child: const Text(
    //             'Jouer contre un ordinateur',
    //             style: TextStyle(fontSize: 32),
    //           ),
    //         ),
    //         const SizedBox(height: 16),
    //         ElevatedButton(
    //           onPressed: () {
    //             Navigator.push(
    //               context,
    //               MaterialPageRoute(
    //                 builder: (context) => const LocalLobbyPage(),
    //               ),
    //             );
    //           },
    //           child: const Text(
    //             'Jouer en local',
    //             style: TextStyle(fontSize: 32),
    //           ),
    //         ),
    //         const SizedBox(height: 16),
    //         ElevatedButton(
    //           onPressed: () {
    //             Navigator.push(
    //               context,
    //               MaterialPageRoute(
    //                 builder: (context) => const OnlineLobbyPage(),
    //               ),
    //             );
    //           },
    //           child: const Text(
    //             'Jouer en ligne',
    //             style: TextStyle(fontSize: 32),
    //           ),
    //         ),
    //       ],
    //     ),
    //   ),
    // );
  }
}
