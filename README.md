# To-Do App — Flutter Intern Assignment

A simple, clean To-Do application built with Flutter for the **BRT Multi Software LLP**
Flutter Developer Intern assignment.

## Features

- **Add Task** — type a task and add it via the button or the keyboard's "done" action.
- **Task List** — all tasks shown in a clean, scrollable list (newest on top).
- **Complete Task** — tap a row or its checkbox to toggle completed / uncompleted (completed tasks are struck through).
- **Delete Task** — delete any task, with an **Undo** option via a snackbar.
- **Empty State** — a friendly message is shown when there are no tasks.
- **Remaining counter** — the app bar shows how many tasks are still pending.
- **Clean, responsive UI** — Material 3, safe-area aware, works across screen sizes.

## Screens / Behavior

Data is kept **in memory** only (no backend, no persistence) as permitted by the assignment.
Restarting the app clears the list.

## Project Structure

```
lib/
├── main.dart                  # App entry point + theme
├── models/
│   └── task.dart              # Task model (title + completed flag)
├── screens/
│   └── todo_screen.dart       # Main screen: state + list + input bar
└── widgets/
    ├── task_tile.dart         # Single task row
    └── empty_state.dart       # Empty-list placeholder
```

State is managed with the built-in `StatefulWidget` + `setState()` — appropriate for
an app of this size, keeping it simple with no extra state-management packages.

## Setup & Run

Requires the Flutter SDK ([install guide](https://docs.flutter.dev/get-started/install)).

```bash
# 1. Get dependencies
flutter pub get

# 2. Run on a connected device / emulator
flutter run

# 3. Build a release APK
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

## Flutter Version

- **Flutter:** 3.44.9 (stable channel)
- **Dart:** 3.12.x (bundled with the above Flutter)

## Packages Used

No third-party packages — only the Flutter SDK and Material components.
(No packages were required for this scope.)

---

## Short Questions

**1. Difference between `StatelessWidget` and `StatefulWidget`?**
A `StatelessWidget` is immutable — it has no internal state that changes over time and
rebuilds only when its inputs change (e.g. an icon or a label). A `StatefulWidget` keeps
a mutable `State` object that can change during the widget's lifetime and trigger rebuilds
(e.g. the task list that grows and updates here).

**2. What is `setState()` used for in Flutter?**
`setState()` tells the framework that a `StatefulWidget`'s state has changed, marking the
widget dirty so Flutter re-runs its `build()` method and repaints the UI. You mutate the
state inside the `setState(() { ... })` callback so the change and the rebuild stay in sync.

**3. Difference between `ListView` and `Column`?**
Both arrange children vertically, but a `Column` lays out all children at once and does
**not** scroll — overflowing content throws an error. A `ListView` is scrollable and, with
`ListView.builder`, lazily builds only the visible items, making it the right choice for
long or dynamic lists (like the task list).

**4. How would you handle an API call in Flutter?**
Use an async function with a client such as the `http` package (or `dio`), `await` the
response inside a `try/catch`, decode the JSON, and map it to model objects. In the UI I'd
drive it with a `FutureBuilder` (or a state-management solution for larger apps) to show
loading, error, and success states without blocking the UI thread.

**5. What is the purpose of `pubspec.yaml`?**
It's the project's manifest: it declares the app name, description, version, the Dart/Flutter
SDK constraints, dependencies (packages) and dev dependencies, plus assets and fonts. Running
`flutter pub get` reads it to resolve and download everything the project needs.

**6. A Flutter project/feature you're most proud of, and your contribution?**
_(Answer in your own words.)_ Example: I built the task-management screen of this app —
designing a clean Material 3 UI, structuring the code into models/screens/widgets, and
implementing add/toggle/delete with an undo action. My focus was keeping the state handling
simple and the layout responsive and readable.
