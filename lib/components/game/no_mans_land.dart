import 'package:material_ui/material_ui.dart';

class NoMansLand extends StatelessWidget {
  const NoMansLand({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.blue,
      child: const Center(
        child: Text(
          'NO MANS LAND',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}