// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_board.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlayerBoard _$PlayerBoardFromJson(Map<String, dynamic> json) => _PlayerBoard(
  weapons:
      (json['weapons'] as List<dynamic>?)
          ?.map((e) => Weapon.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$PlayerBoardToJson(_PlayerBoard instance) =>
    <String, dynamic>{'weapons': instance.weapons};
