import 'dart:math';

import 'package:flutter/material.dart';
import 'package:test_assignment/characters_state.dart';
import 'package:test_assignment/models.dart';

const cardMaxWidth = 300.0;

Widget buildStatusWidget(BuildContext context, Status status) {
  const TextStyle statusTextStyle = TextStyle(
    fontFamily: "SpaceMono",
  );
  if (status == Status.alive) {
    return Text("Alive", style: statusTextStyle.copyWith(color: Colors.teal));
  } else if (status == Status.dead) {
    return Text("Dead", style: statusTextStyle.copyWith(color: Colors.red));
  } else if (status == Status.unknown) {
    var color = Theme.of(context).brightness == Brightness.light ? Color.fromARGB(255, 40, 40, 40) : Colors.white;
    return Text("Unknown", style: statusTextStyle.copyWith(color: color));
  } else {
    throw UnimplementedError("Unimplemented $status");
  }
}

class CharacterCard extends StatelessWidget {
  const CharacterCard({super.key, required this.character, required this.state});

  final Character character;
  final CharactersState state;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        padding: EdgeInsets.all(5.0),
        constraints: BoxConstraints(maxWidth: min(MediaQuery.of(context).size.width * 0.4, cardMaxWidth)),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(child: Text(character.name, style: TextStyle(fontWeight: FontWeight.bold))),
                // Spacer(),
                IconButton(
                  onPressed: () => state.setFavourite(character.id, !character.favourite), 
                  icon: Icon(Icons.star, color: character.favourite ? Colors.amber : Theme.of(context).disabledColor,),
                  isSelected: character.favourite,
                )]
            ),
            // SizedBox(height: 300, width: 300, child: ColoredBox(color: Color.fromARGB(255, Random(character.image.hashCode).nextInt(255), 0, 0)),),
            Image.network(character.image),
            buildStatusWidget(context, character.status)
          ],
        ),
      ),
    );
  }
}