import 'package:flutter/material.dart';
import 'package:test_assignment/character_card.dart';
import 'package:test_assignment/characters_state.dart';

class Home extends StatelessWidget {
  const Home({super.key, required this.characters});

  final CharactersState characters;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ListenableBuilder(
        listenable: characters,
        builder: (BuildContext context, Widget? child) {
          return Wrap(
            alignment: WrapAlignment.spaceAround,
            direction: Axis.horizontal,
            spacing: 30.0,
            runSpacing: 30.0,
            children: characters
                .getAll()
                .map((character) => CharacterCard(character: character, state: characters),)
                .toList(),
          );
        },
      ),
    );
  }
}
