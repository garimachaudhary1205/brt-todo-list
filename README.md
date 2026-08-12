# To-Do App

A simple to-do app built with Flutter for the BRT Multi Software LLP Flutter intern assignment.

## What it does

- Add a task by typing in the box and tapping the add button (or hitting done on the keyboard).
- See all your tasks in a scrollable list, with the newest one on top.
- Tap a task (or its checkbox) to mark it done or undone. Completed tasks get a strikethrough.
- Delete a task with the trash icon. There's a short "Undo" option in case you tap it by mistake.
- When there are no tasks, the screen shows a short empty message instead of a blank list.
- The app bar shows how many tasks are still pending.

Tasks are stored in memory only, so closing the app clears the list. The assignment said local or in-memory data is fine, so I kept it simple and did not add a database.

## Project structure

```
lib/
  main.dart                 App entry point and theme
  models/
    task.dart               Task model (title + done flag)
  screens/
    todo_screen.dart        Main screen: state, list and input bar
  widgets/
    task_tile.dart          One task row
    empty_state.dart        The "no tasks" view
```

I used a plain StatefulWidget with setState for the state, since the app is small and does not need a state management package.

## Running the project

You need the Flutter SDK installed. See https://docs.flutter.dev/get-started/install if you don't have it.

```bash
flutter pub get          # get dependencies
flutter run              # run on a connected device or emulator
flutter build apk        # build a release APK
```

The built APK ends up at `build/app/outputs/flutter-apk/app-release.apk`.

## Versions

- Flutter 3.44.9 (stable)
- Dart 3.12.x (comes with that Flutter version)

## Packages

No extra packages. Just the Flutter SDK and the built-in Material components.

## Answers to the questions

**1. Difference between StatelessWidget and StatefulWidget?**
A StatelessWidget never changes on its own once it is built, so it is used for things that only depend on the values passed into it. A StatefulWidget can hold data that changes while the app is running and rebuild itself when that data changes, like the task list in this app.

**2. What is setState() used for?**
setState() tells Flutter that some data in a StatefulWidget has changed. Flutter then runs build() again so the screen shows the new values. You put the change inside the setState callback so the update and the rebuild happen together.

**3. Difference between ListView and Column?**
A Column places its children in a vertical line but does not scroll, so it overflows if the content is taller than the screen. A ListView scrolls, and ListView.builder only builds the items that are visible, which makes it the right choice for long or changing lists like this one.

**4. How would you handle an API call in Flutter?**
I would write an async function and use a package like http or dio to send the request, await the response inside a try/catch, and decode the JSON into model objects. In the UI I would show loading, error and success states, usually with a FutureBuilder for something small or a state management solution for a bigger app.

**5. What is the purpose of pubspec.yaml?**
It is the config file for the project. It holds the app name, version, the Dart and Flutter SDK versions, the packages the project depends on, and any assets or fonts. Running `flutter pub get` reads it and downloads everything the project needs.

**6. A Flutter project or feature you are most proud of, and your contribution?**
_(Write your own answer here.)_
