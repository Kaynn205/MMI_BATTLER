// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Game _$GameFromJson(Map<String, dynamic> json) => _Game(
  player1: Player.fromJson(json['player1'] as Map<String, dynamic>),
  player2: Player.fromJson(json['player2'] as Map<String, dynamic>),
  round: (json['round'] as num?)?.toInt() ?? 1,
  status:
      $enumDecodeNullable(_$GameStatusEnumMap, json['status']) ??
      GameStatus.waiting,
);

Map<String, dynamic> _$GameToJson(_Game instance) => <String, dynamic>{
  'player1': instance.player1,
  'player2': instance.player2,
  'round': instance.round,
  'status': _$GameStatusEnumMap[instance.status]!,
};

const _$GameStatusEnumMap = {
  GameStatus.waiting: 'waiting',
  GameStatus.playing: 'playing',
  GameStatus.finishing: 'finishing',
};
