import 'package:flutter/material.dart';
import '../modules/product/product_model.dart';

class TeamColors {
  static Color fromTeam(F1Team team) {
    switch (team) {
      case F1Team.ferrari:
        return Colors.redAccent;
      case F1Team.redbull:
        return Colors.blueAccent;
      case F1Team.mercedes:
        return Colors.tealAccent;
      case F1Team.mclaren:
        return Colors.orangeAccent;
      case F1Team.audi:
        return Colors.grey;
      case F1Team.williams:
        return Colors.lightBlueAccent;
      case F1Team.astonmartin:
        return Colors.greenAccent;    

      
    }
  }
}
