import 'package:flutter/material.dart';
import 'package:test_assignment/widgets/card_view.dart';
import 'package:test_assignment/characters.dart';
import 'package:test_assignment/widgets/tab_screen.dart';

class Home extends StatefulWidget {
  const Home({super.key, required this.characters, required this.pagination, this.actions = const []});

  final CharactersState characters;
  final CharacterPagination pagination;
  final List<Widget> actions;

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  bool _loading = false;

  /// Maximum height of all cards that are currently in a grid
  double maxCardHeight = 0.0;

  List<int> charactersIds = [];

  Future<void> loadMoreCharacters() async {
    assert(_loading);
    var characters = await widget.pagination.getNextPage();
    if (characters == null) {
      throw Exception("No more character to load from remote API");
    }
    widget.characters.add(characters); 
    charactersIds.addAll(characters.map((el) => el.id));
    setState(() {
      _loading = false;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    charactersIds = widget.characters.getAll().map((el) => el.id).toList();
    return TabScreen(
      actions: widget.actions,
      child: RefreshIndicator(
        onRefresh: () async {
          widget.pagination.reset();
          var characters = await widget.pagination.getNextPage();
          widget.characters.clear();
          widget.characters.add(characters!);
          charactersIds.clear();
          charactersIds.addAll(characters.map((el) => el.id));
        },
        child: CardView(
          characters: widget.characters, 
          characterProvider: (index) {
            if (charactersIds.length <= index) {
            if (!_loading && widget.pagination.hasMorePages()) {
                _loading = true;
                loadMoreCharacters();
              }
              return null;
            }
            return widget.characters.get(charactersIds[index])!;
          }
        )
      ),
    );
  }
}
