import 'dart:math';

import 'package:flutter/material.dart';
import 'package:test_assignment/character_card.dart';
import 'package:test_assignment/characters_state.dart';
import 'package:test_assignment/models.dart';

class CardView extends StatelessWidget {

  const CardView({super.key, this.itemCount = 826, required this.characters, required this.characterProvider});

  final CharactersState characters;
  final Character? Function(int index) characterProvider;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: characters,
      builder: (BuildContext context, Widget? child) {
        return GridView.builder(
          itemCount: 826, // total amount of characters as of writing this comment, from API docs
          cacheExtent: MediaQuery.of(context).size.height * 0.5,
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: min(MediaQuery.of(context).size.width * 0.4, cardMaxWidth),
            childAspectRatio: 0.8 // FIXME: Magic number, should probably be derived from an average card aspect ratio
          ),
          itemBuilder: (context, index) {
            var character = characterProvider(index);

            if (character == null) {
              return null;
            }

            return FittedBox(
              fit: BoxFit.contain,
              child: CharacterCard(character: character, state: characters),
            );
          },
        );
      },
    );
  }
}