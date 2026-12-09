import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mmi_battler/stores/models/player_board.dart';

part 'player.freezed.dart';
part 'player.g.dart';

@freezed
abstract class Player with _$Player {
  const factory Player({
    required String pseudo,
    required PlayerBoard playerBoard,
    @Default(0) int hp,
  }) = _Player;

  factory Player.fromJson(Map<String, dynamic> json) => _$PlayerFromJson(json);
}
