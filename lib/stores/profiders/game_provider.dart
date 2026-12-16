import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mmi_battler/stores/models/game_state.dart';
import 'package:mmi_battler/stores/models/player.dart';
import 'package:mmi_battler/stores/models/player_board.dart';
import 'package:mmi_battler/stores/models/weapon.dart';

class GameNotifier extends Notifier<GameState> {
  @override
  GameState build() => GameState(
    player1: Player(
      pseudo: 'Resnov',
      playerBoard: PlayerBoard(
        weapons: <Weapon>[
          //données de test
          Weapon(id: 0, name: 'Pierre', matchup: [2], rarity: 0),
          Weapon(id: 1, name: 'Feuille', matchup: [0], rarity: 0),
          Weapon(id: 1, name: 'Feuille', matchup: [0], rarity: 0),
          Weapon(id: 1, name: 'Feuille', matchup: [0], rarity: 0),
          Weapon(id: 1, name: 'Feuille', matchup: [0], rarity: 0),
          Weapon(id: 1, name: 'Feuille', matchup: [0], rarity: 0),
          Weapon(id: 1, name: 'Feuille', matchup: [0], rarity: 0),
        ],
      ),
    ),
    player2: Player(
      pseudo: 'Dimitri',
      playerBoard: PlayerBoard(
        weapons: <Weapon>[
          //données de test
          Weapon(id: 0, name: 'Feuille', matchup: [2], rarity: 0),
          Weapon(id: 2, name: 'Ciseaux', matchup: [1], rarity: 0),
          Weapon(id: 2, name: 'Ciseaux', matchup: [1], rarity: 0),
          Weapon(id: 2, name: 'Ciseaux', matchup: [1], rarity: 0),
          Weapon(id: 2, name: 'Ciseaux', matchup: [1], rarity: 0),
          Weapon(id: 2, name: 'Ciseaux', matchup: [1], rarity: 0),
          Weapon(id: 2, name: 'Ciseaux', matchup: [1], rarity: 0),
        ],
      ),
    ),
  );

  void choiceValidate() {
    state = state.copyWith(status: GameStateStatus.placing);
  }

  void placementValidate() {
    state = state.copyWith(status: GameStateStatus.waiting);
  }

  void playerReady() {
    state = state.copyWith(status: GameStateStatus.fighting);
  }

  void fightEnd() {
    state = state.copyWith(
      round: state.round + 1,
      status: GameStateStatus.choosing,
    );
  }

  void hitPlayer1(int damage) {
    state = state.copyWith(
      player1: state.player1.copyWith(hp: state.player1.hp - damage),
    );
  }

  void hitPlayer2(int damage) {
    state = state.copyWith(
      player2: state.player2.copyWith(hp: state.player2.hp - damage),
    );
  }
}

final gameProvider = NotifierProvider<GameNotifier, GameState>(
  GameNotifier.new,
);
