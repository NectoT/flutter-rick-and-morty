import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:test_assignment/character_card.dart';
import 'package:test_assignment/characters_state.dart';
import 'package:test_assignment/main.dart';
import 'package:test_assignment/models.dart';
import 'package:test_assignment/storage.dart' as storage;

int compareByName(CharacterCard a, CharacterCard b) {
  return a.character.name.compareTo(b.character.name);
}

int compareByStatus(CharacterCard a, CharacterCard b) {
  return a.character.status.index - b.character.status.index;
}

int compareByTimeAdded(CharacterCard a, CharacterCard b) {
  // This is just the order favourite ids are stored in shared preferences. It's not obvious, but oh well
  return 0;
}

enum SortBy {
  name(comparator: compareByName), 
  status(comparator: compareByStatus), 
  added(comparator: compareByTimeAdded);

  const SortBy({required this.comparator});

  final Comparator<CharacterCard> comparator; 
}

class FavouritesScreen extends StatefulWidget {

  const FavouritesScreen({super.key, required this.characters});

  final CharactersState characters;

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {

  SortBy sortMethod = SortBy.added;

  @override
  void initState() {
    super.initState();

    // THe only time there can be characters not loaded into app state is the first time we load this screen.
    var missingCharactersIds = storage.getFavourites().where((id) => !widget.characters.has(id));
    if (missingCharactersIds.isEmpty) {
      return;
    }

    var responseFuture = http.get(Uri.parse('$baseUrl/character/${missingCharactersIds.join(',')}'));
    responseFuture.then((response) {
      // TODO: send several requests since one only gives 20 entries at max
      if (response.statusCode != 200) {
        throw HttpException("Could not fetch character data");
      }
      var json = jsonDecode(response.body) as List;
      var characters = json.map((characterJson) => Character.fromJSON(characterJson));
      widget.characters.add(characters);
    });
  }



  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppBar(
          elevation: 5.0,
          actionsPadding: EdgeInsets.only(right: 10.0),
          actions: [
            PopupMenuButton(
              icon: Icon(Icons.sort),
              tooltip: 'Sort By',
              itemBuilder: (context) {
                return [
                  PopupMenuItem(value: SortBy.added, child: Text('Time added')),
                  PopupMenuItem(value: SortBy.name, child: Text('Name')),
                  PopupMenuItem(value: SortBy.status, child: Text('Status'))
                ];
              },
              onSelected: (value) => setState(() {
                sortMethod = value;
              }),
            )
          ],
        ),
        SingleChildScrollView(
          child: ListenableBuilder(
            listenable: widget.characters,
            builder: (BuildContext context, Widget? child) {
              var cards = widget.characters
                .getAll()
                .where((el) => storage.isFavourite(el.id))
                .map((character) => CharacterCard(character: character, state: widget.characters),)
                .toList();
              cards.sort(sortMethod.comparator);
              
              return Wrap(
                alignment: WrapAlignment.spaceAround,
                direction: Axis.horizontal,
                spacing: 30.0,
                runSpacing: 30.0,
                children: cards,
              );
            },
          ),
        ),
      ],
    );
  }
}