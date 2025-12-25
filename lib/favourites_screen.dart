import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:test_assignment/character_card.dart';
import 'package:test_assignment/characters_state.dart';
import 'package:test_assignment/main.dart';
import 'package:test_assignment/models.dart';
import 'package:test_assignment/storage.dart' as storage;

class FavouritesScreen extends StatelessWidget {

  FavouritesScreen({super.key, required this.characters});

  CharactersState characters;

  void initState() {
    // THe only time there can be characters not loaded into app state is the first time we load this screen.
    var missingCharactersIds = storage.getFavourites().where((id) => !characters.has(id));
    var responseFuture = http.get(Uri.parse('$baseUrl/characters/${missingCharactersIds.join(',')}'));

    responseFuture.then((response) {
      // TODO: send several requests since one only gives 20 entries at max
      if (response.statusCode != 200) {
        throw HttpException("Could not fetch character data");
      }
      var json = jsonDecode(response.body)['results'] as List;
      var characters = json.map((characterJson) => Character.fromJSON(characterJson));
      this.characters.add(characters);
    });
  }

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
                .where((el) => storage.isFavourite(el.id))
                .map((character) => CharacterCard(character: character, state: characters),)
                .toList(),
          );
        },
      ),
    );
  }
}