import 'package:shared_preferences/shared_preferences.dart';

late SharedPreferences _storage;

const _favouritesKey = 'favourites';

var _favourites = <int>{};

Future<void> init() async {
  _storage = await SharedPreferences.getInstance();
  if (!_storage.containsKey(_favouritesKey)) {
    _storage.setStringList(_favouritesKey, []);
  }
  _favourites = _storage.getStringList(_favouritesKey)!.map((el) => int.parse(el)).toSet();
}

void addFavourite(int characterId) async {
  _favourites.add(characterId);
  _storage.setStringList(_favouritesKey, _favourites.map((el) => el.toString()).toList());
}

bool removeFavourite(int characterId) {
  var removeResult = _favourites.remove(characterId);
  // TODO: maybe add exception for cases when there already was no such id in the list?
  _storage.setStringList(_favouritesKey, _favourites.map((el) => el.toString()).toList());
  return removeResult;
}

Set<int> getFavourites() {
  return _favourites.toSet();
}

bool isFavourite(int characterId) {
  return _favourites.contains(characterId);
}