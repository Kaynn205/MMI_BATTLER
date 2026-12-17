import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mmi_battler/stores/models/player_board.dart';
import 'package:mmi_battler/stores/models/weapon.dart';

part 'player.freezed.dart';
part 'player.g.dart';

@freezed
abstract class Player with _$Player {
  const Player._();

  const factory Player({
    required String pseudo,
    required PlayerBoard playerBoard,
    @Default(0) int hp,
  }) = _Player;

  Player addWeapon(Weapon weapon) => copyWith(
    playerBoard: playerBoard.copyWith(
      weapons: [...playerBoard.weapons, weapon],
    ),
  );

  factory Player.fromJson(Map<String, dynamic> json) => _$PlayerFromJson(json);
}
