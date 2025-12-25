import 'package:shared_preferences/shared_preferences.dart';

late SharedPreferences storage;

const _favouritesKey = 'favourites';

var _favourites = <int>{};

Future<void> init() async {
  storage = await SharedPreferences.getInstance();
  if (!storage.containsKey(_favouritesKey)) {
    storage.setStringList(_favouritesKey, []);
  }
  _favourites = storage.getStringList(_favouritesKey)!.map((el) => int.parse(el)).toSet();
}

void addFavourite(int characterId) async {
  _favourites.add(characterId);
  storage.setStringList(_favouritesKey, _favourites.map((el) => el.toString()).toList());
}

bool removeFavourite(int characterId) {
  var removeResult = _favourites.remove(characterId);
  // TODO: maybe add exception for cases when there already was no such id in the list?
  storage.setStringList(_favouritesKey, _favourites.map((el) => el.toString()).toList());
  return removeResult;
}

Set<int> getFavourites() {
  return _favourites.toSet();
}

bool isFavourite(int characterId) {
  return _favourites.contains(characterId);
}