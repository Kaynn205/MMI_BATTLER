import 'package:material_ui/material_ui.dart';

class NoMansLand extends StatelessWidget {
  final List<bool?> matchupList;
  const NoMansLand({super.key, required this.matchupList});

  @override
  Widget build(BuildContext context) {
    // Tableau de test : true, false ou null

    return Container(
      width: double.infinity,
      color: const Color.fromARGB(255, 255, 255, 255),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: matchupList.map((result) {
            IconData icon;
            Color color;
            if (result == true) {
              icon = Icons.keyboard_double_arrow_up;
              color = Colors.green;
            } else if (result == false) {
              icon = Icons.keyboard_double_arrow_down;
              color = Colors.red;
            } else {
              color = const Color.fromARGB(255, 0, 0, 0);
              icon = Icons.drag_handle;
            }
            return Container(
              width: 150,
              height: 65,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              child: Icon(icon, size: 35, color: color),
            );
          }).toList(),
        ),
      ),
    );
  }
}
