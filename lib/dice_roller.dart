import 'package:first_app/heading.dart';
import "package:flutter/material.dart";
import "dart:math";

final randomNumberGenerator = Random();

class DiceRoller extends StatefulWidget {
  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller> {
  var randNum = randomNumberGenerator.nextInt(6) + 1;
  rollDice() {
    setState(() {
      randNum = randomNumberGenerator.nextInt(6) + 1;
    });
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          "assets/images/dice-$randNum.png",
          width: 200,
        ),
        const SizedBox(height: 50),
        TextButton(
            onPressed: rollDice,
            style: TextButton.styleFrom(
              // padding: EdgeInsets.only(
              //     top: 20, left: 50, right: 50, bottom: 20),
              foregroundColor: Colors.purple,
              textStyle: const TextStyle(
                fontSize: 100,
              ),
            ),
            child: Heading("asdas"))
      ],
    );
  }
}
