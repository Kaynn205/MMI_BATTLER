import 'package:material_ui/material_ui.dart';

class Game extends StatelessWidget {
  const Game({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ma partie'), centerTitle: true),
      body: const Center(
        child: Text(
          'Bienvenue dans la partie !',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
