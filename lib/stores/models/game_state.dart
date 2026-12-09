import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mmi_battler/stores/models/player.dart';

part 'game_state.freezed.dart';
part 'game_state.g.dart';

enum GameStateStatus { choosing, placing, waiting, fighting }

@freezed
abstract class GameState with _$GameState {
  const factory GameState({
    required Player player1,
    required Player player2,
    @Default(1) int round,
    @Default(GameStateStatus.waiting) GameStateStatus status,
  }) = _GameState;

  factory GameState.fromJson(Map<String, dynamic> json) =>
      _$GameStateFromJson(json);
}
