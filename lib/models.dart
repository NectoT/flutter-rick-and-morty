import 'package:test_assignment/storage.dart' as storage;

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