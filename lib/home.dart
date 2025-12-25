import 'package:flutter/material.dart';
import 'package:test_assignment/character_card.dart';
import 'package:test_assignment/models.dart';

class Home extends StatelessWidget {
  const Home({super.key, required this.characters});

  final List<Character> characters;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Wrap(
        alignment: WrapAlignment.spaceAround,
        direction: Axis.horizontal,
        spacing: 30.0,
        runSpacing: 30.0,
        children: characters.map((character) => CharacterCard(character: character)).toList(),
      ),
    );
  }
}