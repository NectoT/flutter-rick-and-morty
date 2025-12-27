import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:test_assignment/card_view.dart';
import 'package:test_assignment/characters_state.dart';
import 'package:test_assignment/main.dart';
import 'package:test_assignment/models.dart';
import 'package:test_assignment/storage.dart' as storage;
import 'package:test_assignment/storage.dart';

int compareByName(Character a, Character b) {
  return a.name.compareTo(b.name);
}

int compareByStatus(Character a, Character b) {
  return a.status.index - b.status.index;
}

int compareByTimeAdded(Character a, Character b) {
  // This is just the order favourite ids are stored in shared preferences. It's not obvious, but oh well
  return 0;
}

enum SortBy {
  name(comparator: compareByName), 
  status(comparator: compareByStatus), 
  added(comparator: compareByTimeAdded);

  const SortBy({required this.comparator});

  final Comparator<Character> comparator; 
}

class FavouritesScreen extends StatefulWidget {

  const FavouritesScreen({super.key, required this.charactersState});

  final CharactersState charactersState;

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {

  SortBy sortMethod = SortBy.added;

  List<int> sortedFavouritesIds = [];

  /// Loads characters that are favourited, but are not yet in app state, from remote API
  void loadMissingCharacters() async {
    var missingCharactersIds = storage.getFavourites().where((id) => !widget.charactersState.has(id));
    if (missingCharactersIds.isEmpty) {
      return;
    }

    // TODO: send several requests since one only gives 20 entries at max
    var response = await http.get(Uri.parse('$baseUrl/character/[${missingCharactersIds.join(',')}]'));
    if (response.statusCode != 200) {
      throw HttpException("Could not fetch character data");
    }

    var json = jsonDecode(response.body) as List;
    var characters = json.map((characterJson) => Character.fromJSON(characterJson));
    widget.charactersState.add(characters);
  }

  @override
  Widget build(BuildContext context) {
    var characters = widget.charactersState.getAll().where((el) => el.favourite).toList();
    characters.sort(sortMethod.comparator);
    sortedFavouritesIds = characters.map((el) => el.id).toList();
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
        Expanded(
          child: CardView(
            itemCount: getFavourites().length,
            characters: widget.charactersState, 
            characterProvider: (index) {
              if (sortedFavouritesIds.length <= index) {
                return null;
              }
              return widget.charactersState.get(sortedFavouritesIds[index])!;
            }
          )
        )
      ],
    );
  }
}