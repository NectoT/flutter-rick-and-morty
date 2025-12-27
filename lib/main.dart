import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:test_assignment/characters.dart';
import 'package:test_assignment/widgets/favourites_screen.dart';
import 'package:test_assignment/widgets/home.dart';
import 'package:test_assignment/storage.dart' as storage;

const baseUrl = 'https://rickandmortyapi.com/api';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await storage.init();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  var themeMode = ValueNotifier(
    SchedulerBinding.instance.platformDispatcher.platformBrightness == Brightness.dark ? ThemeMode.dark : ThemeMode.light
  );

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: themeMode,
      builder: (context, value, child) {
        return MaterialApp(
          title: 'Flutter Demo',
          themeMode: themeMode.value,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 38, 45, 59), brightness: Brightness.dark),
            brightness: Brightness.dark
          ),
          home: MyHomePage(title: 'Flutter Demo Home Page', themeMode: themeMode),
        );
      }
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title, required this.themeMode});

  final String title;
  final ValueNotifier<ThemeMode> themeMode;

  @override
  State<MyHomePage> createState() => _MyHomePageState();

  void test() {
    
  }
}

class _MyHomePageState extends State<MyHomePage> {

  var charactersState = CharactersState();
  var charactersPagination = CharacterPagination();

  Widget _getThemeAction() {
    return IconButton(
      onPressed: () {
        if (widget.themeMode.value == ThemeMode.dark) {
          widget.themeMode.value = ThemeMode.light;
        } else {
          widget.themeMode.value = ThemeMode.dark;
        }
      }, 
      icon: Icon(widget.themeMode.value == ThemeMode.light ? Icons.light_mode : Icons.dark_mode)
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, 
      child: Scaffold(
        bottomNavigationBar: TabBar(
          tabs: [
            Tab(icon: Icon(Icons.home),),
            Tab(icon: Icon(Icons.star),),
          ]
        ),
        body: TabBarView(
          children: [
            Home(characters: charactersState, pagination: charactersPagination, actions: [_getThemeAction()],),
            FavouritesScreen(charactersState: charactersState, actions: [_getThemeAction()],),
          ]
        ),
      )
    );
  }
}
