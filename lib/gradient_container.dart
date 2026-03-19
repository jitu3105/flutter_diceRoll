import 'package:first_app/dice_roller.dart';
import "package:flutter/material.dart";
import "package:first_app/heading.dart";

class GradientContainer extends StatelessWidget {
  GradientContainer(this.colors, {super.key});
  List<Color> colors;

  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      child: Center(child: DiceRoller()),
    );
  }
}
