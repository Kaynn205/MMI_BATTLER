// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameState _$GameStateFromJson(Map<String, dynamic> json) => _GameState(
  player1: Player.fromJson(json['player1'] as Map<String, dynamic>),
  player2: Player.fromJson(json['player2'] as Map<String, dynamic>),
  round: (json['round'] as num?)?.toInt() ?? 1,
  status:
      $enumDecodeNullable(_$GameStateStatusEnumMap, json['status']) ??
      GameStateStatus.waiting,
);

Map<String, dynamic> _$GameStateToJson(_GameState instance) =>
    <String, dynamic>{
      'player1': instance.player1,
      'player2': instance.player2,
      'round': instance.round,
      'status': _$GameStateStatusEnumMap[instance.status]!,
    };

const _$GameStateStatusEnumMap = {
  GameStateStatus.choosing: 'choosing',
  GameStateStatus.placing: 'placing',
  GameStateStatus.waiting: 'waiting',
  GameStateStatus.fighting: 'fighting',
};
