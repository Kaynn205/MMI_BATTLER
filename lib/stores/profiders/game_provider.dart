import 'package:flutter_riverpod/flutter_riverpod.dart';

class GameNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void add(int points) {
    state = state + points;
  }

  void reset() {
    state = 0;
  }
}

final gameProvider = NotifierProvider<GameNotifier, int>(GameNotifier.new);
