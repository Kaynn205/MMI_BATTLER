import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'weapon.freezed.dart';
part 'weapon.g.dart';

@freezed
abstract class Weapon with _$Weapon {
  const factory Weapon({
    required int id,
    required String name,
    required List<int> matchup,
    required int rarity,
  }) = _Weapon;

  factory Weapon.fromJson(Map<String, dynamic> json) => _$WeaponFromJson(json);
}
