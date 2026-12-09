// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Player _$PlayerFromJson(Map<String, dynamic> json) => _Player(
  pseudo: json['pseudo'] as String,
  playerBoard: PlayerBoard.fromJson(
    json['playerBoard'] as Map<String, dynamic>,
  ),
  hp: (json['hp'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$PlayerToJson(_Player instance) => <String, dynamic>{
  'pseudo': instance.pseudo,
  'playerBoard': instance.playerBoard,
  'hp': instance.hp,
};
