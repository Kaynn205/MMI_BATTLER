import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mmi_battler/stores/models/weapon.dart';

final catalogProvider = FutureProvider<List<Weapon>>((ref) async {
  final raw = await rootBundle.loadString('assets/data/cards.json');
  return (jsonDecode(raw) as List)
      .map((e) => Weapon.fromJson(e as Map<String, dynamic>))
      .toList();
});
