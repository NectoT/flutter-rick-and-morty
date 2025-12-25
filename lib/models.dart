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
  Character({required this.name, required this.image, required this.status});

  String name;

  /// Url pointing to character's image
  String image;

  Status status;
}