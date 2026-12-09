// #TODO - affichage solo de la carte (et de son gear)
import 'package:material_ui/material_ui.dart';

class Weapon extends StatelessWidget {
  final int number;

  const Weapon({super.key, required this.number});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 200,
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.orange,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Center(
        child: Text(
          'Weapon $number',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
