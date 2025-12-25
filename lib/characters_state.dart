import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:test_assignment/models.dart';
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

  Character? get(int characterId) {
    return _characters[characterId];
  }

  List<Character> getAll() {
    return _characters.values.toList();
  }

  void add(Map<int, Character> characters) {
    _characters.addEntries(characters.entries);
    notifyListeners();
  }
}