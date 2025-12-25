import 'dart:math';

import 'package:flutter/material.dart';
import 'package:test_assignment/models.dart';

const cardMaxWidth = 300.0;

Widget buildStatusWidget(Status status) {
  const TextStyle statusTextStyle = TextStyle(
    fontFamily: "SpaceMono",
  );
  if (status == Status.alive) {
    return Text("Alive", style: statusTextStyle.copyWith(color: Colors.teal));
  } else if (status == Status.dead) {
    return Text("Dead", style: statusTextStyle.copyWith(color: Colors.red));
  } else if (status == Status.unknown) {
    return Text("Unknown", style: statusTextStyle.copyWith(color: Color.fromARGB(255, 40, 40, 40)));
  } else {
    throw UnimplementedError("Unimplemented $status");
  }
}

class CharacterCard extends StatelessWidget {
  const CharacterCard({super.key, required this.character});

  final Character character;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        padding: EdgeInsets.all(5.0),
        constraints: BoxConstraints(maxWidth: min(MediaQuery.of(context).size.width * 0.4, cardMaxWidth)),
        child: Column(
          children: [
            Row(children: [
              Text(character.name, style: TextStyle(fontWeight: FontWeight.bold),),
              Spacer(),
              IconButton(onPressed: () {}, icon: Icon(Icons.star))
            ]),
            Image.network(character.image),
            buildStatusWidget(character.status)
          ],
        ),
      ),
    );
  }
}