import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:test_assignment/characters_state.dart';
import 'package:test_assignment/home.dart';
import 'package:test_assignment/models.dart';
import 'package:test_assignment/storage.dart' as storage;

void main() async {
  await storage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    super.initState();
    const baseUrl = 'https://rickandmortyapi.com/api';
    var resultPromise = http.get(Uri.parse('$baseUrl/character'));
    
    resultPromise.then((result) {
      if (result.statusCode != 200) {
        throw HttpException("Could not fetch character data");
      }

      var json = (jsonDecode(result.body) as Map<String, dynamic>);

      setState(() {  
        var charactersIter = (json['results'] as List<dynamic>)
          .map((character) => Character.fromJSON(character));
        var characters = Map<int, Character>.fromIterable(charactersIter, key: (element) => element.id);
        charactersState.add(characters);
      });
    });
  }

  var charactersState = CharactersState();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, 
      child: Scaffold(
        appBar: TabBar(
          tabs: [
            Tab(icon: Icon(Icons.home),),
            Tab(icon: Icon(Icons.star),),
          ]
        ),
        body: TabBarView(
          children: [
            Home(characters: charactersState),
            Text("Not Implemented yet :(")
          ]
        ),
      )
    );
  }
}
