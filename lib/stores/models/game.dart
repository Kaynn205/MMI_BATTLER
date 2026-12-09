import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mmi_battler/stores/models/player.dart';

part 'game.freezed.dart';
part 'game.g.dart';

enum GameStatus { waiting, playing, finishing }

@freezed
abstract class Game with _$Game {
  const factory Game({
    required Player player1,
    required Player player2,
    @Default(1) int round,
    @Default(GameStatus.waiting) GameStatus status,
  }) = _Game;

  factory Game.fromJson(Map<String, dynamic> json) => _$GameFromJson(json);
}
