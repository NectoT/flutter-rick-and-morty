import 'package:flutter/material.dart';
import 'package:test_assignment/character_card.dart';
import 'package:test_assignment/characters_state.dart';

class Home extends StatefulWidget {
  const Home({super.key, required this.characters, required this.pagination});

  final CharactersState characters;
  final CharacterPagination pagination;

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        var shouldLoadMoreEntries = notification.metrics.extentAfter < 600.0;
        if (!_loading && shouldLoadMoreEntries) {
          setState(() {
            _loading = true;
          });
          widget.pagination.getNextPage().then((characters) {
            widget.characters.add(characters);
            setState(() {
              _loading = false;
            });
          });
        }
        return false;
      },
      child: RefreshIndicator(
        onRefresh: () async {
          widget.pagination.reset();
          var characters = await widget.pagination.getNextPage();
          widget.characters.clear();
          widget.characters.add(characters);
        },
        child: SingleChildScrollView(
          child: ListenableBuilder(
            listenable: widget.characters,
            builder: (BuildContext context, Widget? child) {
              return Wrap(
                alignment: WrapAlignment.spaceAround,
                direction: Axis.horizontal,
                spacing: 30.0,
                runSpacing: 30.0,
                children: widget.characters
                    .getAll()
                    .map((character) => CharacterCard(character: character, state: widget.characters),)
                    .toList(),
              );
            },
          ),
        ),
      ),
    );
  }
}
