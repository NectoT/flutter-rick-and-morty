import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:test_assignment/main.dart';
import 'package:test_assignment/storage.dart' as storage;

// I feel like it would be more effective to implement my own observer pattern...

class CharactersState with ChangeNotifier {
  CharactersState();

  final Map<int, Character> _characters = {};

  void set(int characterId, Character state) {
    _characters[characterId] = state;
    notifyListeners();
  }

  void setFavourite(int characterId, bool favourite) {
    _characters[characterId]!.favourite = favourite;
    if (favourite) {
      storage.addFavourite(characterId);
    } else {
      storage.removeFavourite(characterId);
    }
    notifyListeners();
  }

  /// Does `CharacterState` store a character with provided id. 
  /// *This does not imply that there is no character with such id, just that it isn't stored in the local app state*
  bool has(int characterId) {
    return _characters.containsKey(characterId);
  }

  Character? get(int characterId) {
    return _characters[characterId];
  }

  List<Character> getAll() {
    return _characters.values.toList();
  }

  void add(Iterable<Character> characters) {
    for (var character in characters) {
      _characters[character.id] = character;
    }
    notifyListeners();
  }

  void clear() {
    _characters.clear();
    notifyListeners();
  }
}

/// Exposes a method to get the next page of characters from remote API, where after each call a new page is fetched.
class CharacterPagination {
  String? _next = '$baseUrl/character';

  bool hasMorePages() {
    return _next != null;
  }

  Future<Iterable<Character>?> getNextPage() async {
    if (_next == null) {
      return null;
    }

    var response = await http.get(Uri.parse(_next!));
    var json = jsonDecode(response.body);
    _next = json['info']['next'];
    return (json['results'] as List<dynamic>).map((character) => Character.fromJSON(character));
  }

  /// Resets to the first page the api provides
  void reset() {
    _next = '$baseUrl/character';
  }
}

enum Status {
  alive, dead, unknown;

  static Status fromString(String string) {
    if (string == 'Alive') {
      return Status.alive;
    }
    if (string == 'Dead') {
      return Status.dead;
    }
    if (string == 'unknown') {
      return Status.unknown;
    }
    throw ArgumentError("unexpected status value");
  }
}

/// Data class containing information about a character
class Character {
  Character({required this.id, required this.name, required this.image, required this.status, required this.favourite});

  int id;

  String name;

  /// Url pointing to character's image
  String image;

  Status status;

  /// Is it user's favourite character
  bool favourite;

  /// Converts json data to a Character object. **Searches local storage to see if character is favourite**
  static Character fromJSON(Map<String, dynamic> json) {
    return Character(
      id: json['id'],
      name: json['name'], 
      image: json['image'], 
      status: Status.fromString(json['status']), 
      favourite: storage.isFavourite(json['id'])
    );
  }
}