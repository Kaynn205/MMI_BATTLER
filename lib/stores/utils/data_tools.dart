import 'package:mmi_battler/stores/models/weapon.dart';

class DataTools() {
  Weapon getWeapon(List<Weapon> weaponsList, int id) {
    Weapon weapon = weaponsList.firstWhere((weapon) => weapon.id == id);

    return weapon;
  }
}
