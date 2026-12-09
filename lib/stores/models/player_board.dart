import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mmi_battler/stores/models/weapon.dart';

part 'player_board.freezed.dart';
part 'player_board.g.dart';

@freezed
abstract class PlayerBoard with _$PlayerBoard {
  const factory PlayerBoard({@Default([]) List<Weapon> weapons}) = _PlayerBoard;

  factory PlayerBoard.fromJson(Map<String, dynamic> json) =>
      _$PlayerBoardFromJson(json);
}
