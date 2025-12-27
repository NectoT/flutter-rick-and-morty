# A Flutter app for viewing Rick and Morty characters

This is a test assignment, where I was asked to create a simple flutter application that lets you view characters
from [rickandmortyapi.com](https://rickandmortyapi.com) API, add favourites and view them in a separate view, with an option to sort them.

The project was made using version **3.35.1** of Flutter. All of the dependencies can be seen in **pubspec.yaml**.

## Running the app

To download the project, use the following command:
```
git clone https://github.com/NectoT/flutter-rick-and-morty ./test_assignment
```

Currently this project only supports Web and Android builds. *All of the commands below should be run from the root directory
of the project.*

### Web

To build the web version, run the following command:
```
flutter build web
```
Note that you cannot just open the resulting `index.html` to see the result, and need to run it on a server instead.
*Also I haven't actually tested the web build, only the web debugging*.


To debug the app, run the following:
```
flutter run -d chrome --web-port 8000
```
By default flutter uses a random port, which means that persistent storage (shared preferences) would not work.

### Android

To build the android version, use the following command:
```
flutter build apk
```


To debug the app, you can either connect your device or use an emulator. Use `flutter devices` to see the list of 
available devices, where you should find your android phone/emulator.
```
flutter run -d <YOUR-DEVICE-NAME>
```
