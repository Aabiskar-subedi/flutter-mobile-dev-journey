# Flutter Learning Journey & Practice Projects

A collection of Dart and Flutter exercises and small applications I built while learning Flutter. The repository follows my progress from basic layout widgets to forms, lists, navigation, reusable UI components, and an audio sleep-timer application.

These projects are practice work. They are kept as a record of what I explored, what I understood by implementing it, and what I still need to improve. Some screens are complete practice pieces, some are UI-only experiments, and a few parts are honestly unfinished; the status of each project is documented below instead of being presented as finished work. File timestamps place this practice between December 2025 and March 2026.

This repository is the Flutter chapter of the same learning journey as my [Kotlin Learning Journey](https://github.com/Aabiskar-subedi/kotlin-learning-journey).

---

## Learning roadmap

| Stage | Topics explored | Practical examples |
|---|---|---|
| 1. Flutter basics | `main()`, `runApp()`, `MaterialApp`, `Scaffold`, `AppBar`, themes | Layout practice, recap app |
| 2. Widgets and layout | `Column`, `Row`, `Stack`, `Expanded`, `Padding`, `Center`, `ConstrainedBox` | Login, profile and settings pages |
| 3. State | `StatelessWidget`, `StatefulWidget`, `setState()`, `dispose()` | Counter template, todo app, settings switches |
| 4. Lists and user input | `ListView.builder`, `TextField`, controllers, `Checkbox`, `Dismissible` | Todo app |
| 5. Navigation | `Navigator.push()`, `MaterialPageRoute`, `NavigationBar`, `Drawer` | UI practice menu, 8085 screens |
| 6. Reusable UI | Custom widgets, shared colors and text styles, button components | UI kit in the UI practice app |
| 7. Dart in applications | Classes, constructors, collections, null safety, callbacks, string interpolation | Todo model, menu items, register rows |
| 8. Asynchronous work | `Future`, `async`/`await`, `try`/`catch`, `Timer.periodic` | Audio controller, sleep timer |
| 9. Assets and packages | `Image.asset`, `AssetImage`, `audioplayers` | Profile and simulator screens, sleep app |

Topics such as API integration, databases, local storage, streams, and state-management packages are **not** in this repository yet, because I have not practised them in these projects.

---

## Concepts and what I learned

The definitions below explain each concept briefly. The learning notes connect the concept to the examples in this repository rather than treating them as unrelated theory.

### 1. Flutter program structure and widgets

**Definition:** A Flutter app starts from `main()`, which calls `runApp()` with the root widget. Almost everything in the UI is a widget, and screens are built by composing smaller widgets inside larger ones. `MaterialApp` provides the Material Design structure, theme, and navigation for the app.

**What I learned:**

- I created the entry point with `void main() { runApp(const MyApp()); }` and also used the shorter arrow form `void main() => runApp(const MyApp());`.
- I used `MaterialApp` with `debugShowCheckedModeBanner: false` and a theme built from `ColorScheme.fromSeed()`.
- I learned that a screen is normally a `Scaffold`, which gives named places for the `appBar`, `body`, `drawer`, `floatingActionButton`, and `bottomNavigationBar` instead of positioning everything manually.
- In my earliest layout practice the floating action button and navigation destinations do nothing yet; that file records layout exploration, not a working app.

**Examples:** `01_basics/master_layout_day_2.dart`, `03_recap_app/lib/main.dart`, `05_ui_practice_app/lib/main.dart`.

### 2. StatelessWidget, StatefulWidget and setState

**Definition:** A `StatelessWidget` describes UI that does not change by itself. A `StatefulWidget` owns a separate `State` object that can hold changing values; calling `setState()` tells Flutter to rebuild the widget with the new values. `dispose()` releases resources such as controllers and timers when the widget leaves the tree.

**What I learned:**

- I used stateless widgets for fixed screens and reusable pieces such as the profile header, info rows, and the navigation bar widget.
- I used stateful widgets where the UI changes: the todo list, settings switches and sliders, the login form, and the sleep timer screen.
- I learned that changing a variable is not enough; the change must happen inside `setState()` for the screen to update, for example when toggling a todo item or a Wi-Fi switch.
- I practised disposing `TextEditingController`s and cancelling timers in `dispose()`. In `loginpage_ui_kits.dart` I only disposed the email controller and missed the name and phone controllers, which is one of the small mistakes still visible in this archive.

**Examples:** `04_todo_app/lib/pages/todo_homepage.dart`, `05_ui_practice_app/lib/pages/settings_page.dart`, `06_sleep_on_time/lib/main.dart`.

### 3. Layout: rows, columns, stacks and constraints

**Definition:** Layout widgets arrange their children. `Column` stacks children vertically, `Row` places them horizontally, and `Stack` layers them on top of each other. `Expanded` gives a child the remaining space, while `ConstrainedBox` limits how wide content can grow, which keeps forms readable on wide screens.

**What I learned:**

- I combined `Center`, `Padding`, and `ConstrainedBox(maxWidth: 420)` so forms and lists stay in a phone-like column instead of stretching across the whole window.
- I used `Expanded` inside rows so text fields and list content take the available space next to fixed-size buttons and icons.
- In the sleep app I layered a background image, a dark gradient, and the content using `Stack` with `Positioned.fill`.
- In the 8085 processor screen I used `LayoutBuilder` to show the register tables side by side on wide screens and stacked on narrow screens.

**Examples:** `05_ui_practice_app/lib/pages/login_page.dart`, `05_ui_practice_app/lib/features/simulator8085/processor.dart`, `06_sleep_on_time/lib/main.dart`.

### 4. Lists and building UI from data

**Definition:** `ListView` displays a scrollable list. `ListView.builder` creates items on demand from an index, which suits lists whose length changes. `ListView.separated` adds a divider or spacing widget between items.

**What I learned:**

- I rendered the todo list with `ListView.builder`, using the list length as `itemCount` and building a card for each task.
- I showed an empty-state message when the todo list had no items instead of showing a blank screen.
- I built the UI practice menu with `ListView.separated` from a list of menu-item objects, so adding a screen means adding one entry to the list.
- In the processor screen I generated register rows from data with `List.generate` and the spread operator (`...`) instead of writing every row by hand.

**Examples:** `04_todo_app/lib/pages/todo_homepage.dart`, `05_ui_practice_app/lib/main.dart`, `05_ui_practice_app/lib/features/simulator8085/processor.dart`.

### 5. User input: text fields, switches, sliders and checkboxes

**Definition:** Input widgets collect values from the user. A `TextEditingController` reads and controls the text in a `TextField`. Switches, checkboxes, and sliders report their new value through an `onChanged` callback.

**What I learned:**

- I read task text from a controller, trimmed it, ignored empty input, and cleared the field after adding the task.
- I used `obscureText: true` for password fields and suitable `keyboardType` values for email, name, and phone input.
- I connected switches, a checkbox, and sliders to state variables in the settings page, including converting the checkbox's nullable value with `v ?? false`.
- I learned the difference between a form that only looks complete and one that works: the first login page has no controllers or login logic, while the UI-kit login page reads the fields and shows the entered values in a `SnackBar`. Neither performs real authentication.

**Examples:** `05_ui_practice_app/lib/pages/login_page.dart`, `05_ui_practice_app/lib/ui_kits/loginpage_ui_kits.dart`, `05_ui_practice_app/lib/pages/settings_page.dart`.

### 6. Navigation between screens

**Definition:** `Navigator.push()` places a new screen (route) on top of the current one, and `MaterialPageRoute` builds that screen with the platform transition. Drawers and bottom navigation bars offer other ways to move around an app.

**What I learned:**

- I built a menu page that opens six practice screens with `Navigator.push()` and `MaterialPageRoute`.
- I practised `NavigationBar` in the recap app, but that version has no selected-index state and no page body yet, so tapping destinations does not change anything.
- In the 8085 simulator I used a `BottomNavigationBar` where the Processor tab pushes the processor-state screen.
- I added drawers to the layout practice and settings page, including a `UserAccountsDrawerHeader`.

**Examples:** `05_ui_practice_app/lib/main.dart`, `03_recap_app/lib/widget/navigation_bar.dart`, `05_ui_practice_app/lib/features/simulator8085/simulator.dart`.

### 7. Reusable widgets and a small UI kit

**Definition:** Extracting repeated UI into custom widgets keeps screens consistent and shorter. Shared constants for colors and text styles give an app one place to change its look.

**What I learned:**

- I created `AppColors` and `AppText` classes with `static const` values for the primary color, background, border, and title/body/hint text styles.
- I made an `AppButton` widget that takes `text` and an `onTap` callback, so the same full-width button can be reused with different actions.
- I split the profile page into `ProfileHeader`, `ProfileInfoCard`, `InfoRow`, and `ProfileActions` widgets instead of one long build method.
- I learned that a callback type such as `VoidCallback?` lets a button be disabled by passing `null`, which I used for Play/Pause and Start/Stop buttons in the sleep app.

**Examples:** `05_ui_practice_app/lib/ui_kits/app_colors.dart`, `05_ui_practice_app/lib/ui_kits/app_text.dart`, `05_ui_practice_app/lib/ui_kits/app_button.dart`, `05_ui_practice_app/lib/profile_page.dart`.

### 8. Dart classes, constructors and models

**Definition:** A class groups data and behaviour. Constructors create objects; named parameters with `required` must be supplied, parameters with default values are optional, and `final` fields cannot be reassigned after creation. A leading underscore makes a name private to its library.

**What I learned:**

- I modelled a task with a `Todo` class: a `final String id`, a mutable `title`, and `isDone` defaulting to `false`.
- I used small data classes for menu items (`_MenuItem`) and register rows (`_RegRow`) so UI code works with named fields instead of loose values.
- I practised `const` constructors with `super.key`, which is the standard widget constructor pattern in Flutter.
- I used private names such as `_todos`, `_controller`, and `_incrementCounter` for state that should stay inside its class.
- My Dart practice in this repository is embedded in Flutter apps; there are no separate pure-Dart exercise files here. Concepts such as custom inheritance hierarchies, abstract classes, and interfaces are not demonstrated yet.

**Examples:** `04_todo_app/lib/models/todo.dart`, `05_ui_practice_app/lib/main.dart`, `05_ui_practice_app/lib/features/simulator8085/processor.dart`.

### 9. Collections and list operations

**Definition:** A `List` is an ordered collection. Methods such as `add`, `indexWhere`, and `removeWhere` change or search the list, and generics such as `List<Todo>` state what type the list holds.

**What I learned:**

- I stored tasks in a `final _todos = <Todo>[]` list and added, toggled, and deleted items by their unique id.
- I used `indexWhere` to find a task before toggling it, and `removeWhere` to delete it, including through swipe-to-delete with `Dismissible`.
- I generated unique ids from `DateTime.now().millisecondsSinceEpoch`.
- I used string interpolation such as `'Added: ${todo.title}'` and `'$_counter'` to display values inside text.

**Examples:** `04_todo_app/lib/pages/todo_homepage.dart`, `02_demo_app/lib/main.dart`.

### 10. Null safety

**Definition:** Dart is null-safe: a type such as `String` cannot hold `null` unless it is declared nullable with `?`, for example `String?`. The `??` operator supplies a fallback when a value is null, and `?.` calls a method only when the value exists.

**What I learned:**

- I handled the nullable checkbox value with `v ?? false`.
- I declared the button callback as `VoidCallback?` so it can be `null` when the button should be disabled.
- I checked picker and menu results for `null` before using them, because the user can dismiss a time picker or popup menu without choosing anything.
- I used `Theme.of(context).textTheme.titleLarge?.copyWith(...)` to style text only when that text style exists.

**Examples:** `05_ui_practice_app/lib/pages/settings_page.dart`, `05_ui_practice_app/lib/ui_kits/app_button.dart`, `06_sleep_on_time/lib/main.dart`.

### 11. Asynchronous programming, timers and audio

**Definition:** A `Future` represents work that completes later. Marking a function `async` lets it `await` futures without blocking the UI, and `try`/`catch` handles failures. `Timer.periodic` runs a callback repeatedly at a fixed interval.

**What I learned:**

- I wrote an `Audiocontroller` class around the `audioplayers` package with `playAsset`, `pause`, `stop`, and `setVolume` methods, using a private constructor and a single shared instance (`Audiocontroller.I`).
- I normalised asset paths because `AssetSource` expects a path relative to the `assets` folder.
- I separated the countdown logic into a `SleepTimerController` that reports remaining time through an `onTick` callback and calls `onFinished` at zero, which stops the audio.
- I wrapped playback in `try`/`catch` and showed an error status instead of crashing when playback failed.
- The sleep app files still contain large commented-out earlier versions above the active code. I kept them because they show how the design changed from separate screens to one combined screen, but they make the files longer than they need to be.

**Examples:** `06_sleep_on_time/lib/audiocontroller.dart`, `06_sleep_on_time/lib/timer_screen.dart`, `06_sleep_on_time/lib/main.dart`.

### 12. Assets and packages

**Definition:** Files such as images and audio are declared in `pubspec.yaml` and loaded at runtime with `Image.asset` or `AssetImage`. Third-party packages are also declared in `pubspec.yaml` and fetched with `flutter pub get`.

**What I learned:**

- I declared asset folders in `pubspec.yaml` and loaded a profile image, a simulator logo, and a sleep background image from them.
- I added the `audioplayers` package to play a local MP3 asset and control its volume.
- I also declared `just_audio` in the sleep app but never used it; the active code uses `audioplayers` only. An unused dependency is something to remove in a cleanup pass.
- I learned that an asset path in code must match a real file: the profile and settings pages reference `assets/image/profile.jpg`, which is my personal photo and is intentionally not published in this repository, so those avatars will not load from a fresh clone.

**Examples:** `06_sleep_on_time/pubspec.yaml`, `05_ui_practice_app/lib/features/simulator8085/simulator.dart`, `05_ui_practice_app/lib/profile_page.dart`.

---

## Projects

| Project | Description | Concepts explored | Status |
|---|---|---|---|
| `01_basics` | First layout practice: app bar, drawer, floating action button, navigation bar | Scaffold structure, theming | Experimental |
| `02_demo_app` | The default Flutter counter app, kept as generated | StatefulWidget, `setState` | Template |
| `03_recap_app` | Recap screen with a custom navigation bar widget | Custom widgets, navigation bar | Incomplete |
| `04_todo_app` | Todo list with add, complete, swipe-to-delete, and snackbar feedback | Models, lists, forms, state | Working prototype |
| `05_ui_practice_app` | Menu of UI screens: login, profile, settings, UI-kit login, 8085 simulator UI | Navigation, forms, reusable UI, responsive layout | Working prototype (UI only for 8085) |
| `06_sleep_on_time` | Sleep audio player combined with a countdown timer that stops playback | Async, timers, audio package, assets | Working prototype |

### 01_basics

My earliest layout experiments. `master_layout_day_2.dart` builds a `Scaffold` with an app bar titled "Flutter map", a drawer, a floating action button, and a two-destination `NavigationBar`. `recap.dart` is a `StatefulWidget` skeleton returning an empty `MaterialApp`.

- **Important files:** `01_basics/master_layout_day_2.dart`, `01_basics/recap.dart`
- **Status:** Experimental. The button and navigation destinations have no actions, both files define a class named `MyApp`, and `recap.dart` imports `package:my_apps/master_layout_day_2.dart` from the original project, so these files are reference practice rather than a runnable app on their own.

### 02_demo_app

The standard Flutter counter template, kept unchanged as a record of the starting point. It demonstrates the generated project structure, a `StatefulWidget`, and `setState` through the increment counter.

- **Important files:** `02_demo_app/lib/main.dart`, `02_demo_app/pubspec.yaml`
- **Status:** Template. This is generated starter code, not an app I designed.

### 03_recap_app

A small recap project: a themed `MaterialApp` with an app bar and a separate `Navigation` widget containing Home and Profile destinations.

- **Important files:** `03_recap_app/lib/main.dart`, `03_recap_app/lib/widget/navigation_bar.dart`
- **Status:** Incomplete. There is no page body and no selected-index handling, so the navigation bar is visual only.

### 04_todo_app

A todo application. The user can add a task, mark it complete with a checkbox (shown with a strikethrough), delete it with the trash icon or by swiping, and sees a snackbar confirmation when a task is added. An empty-state message appears when there are no tasks.

- **Important files:** `04_todo_app/lib/main.dart`, `04_todo_app/lib/models/todo.dart`, `04_todo_app/lib/pages/todo_homepage.dart`
- **Status:** Working prototype. Tasks are kept in memory only, so they disappear when the app closes; there is no editing or persistence yet. The same app also exists as its own repository: [todo-app](https://github.com/Aabiskar-subedi/todo-app).

### 05_ui_practice_app

A menu-driven collection of UI practice screens:

1. **Login Page** — email/password form layout ("Tesla Dealership Account"); buttons are placeholders and there is no authentication.
2. **Profile Page** — avatar, name, bio, and an info card built from reusable row widgets; Edit Profile and Settings buttons do nothing yet.
3. **Settings Page** — working switches, sliders, and a checkbox with local state, plus a drawer with account header.
4. **Login UI Page (UI kit)** — the same kind of form rebuilt with shared `AppColors`, `AppText`, and `AppButton` components; Sign In shows the entered values in a snackbar.
5. **8085 Simulator UI** — a dark editor-style screen with a code text field, popup menu, settings drawer, and bottom navigation.
6. **8085 Processor Screen UI** — registers, flags, and memory sections with responsive tables.

- **Important files:** `05_ui_practice_app/lib/main.dart`, `05_ui_practice_app/lib/pages/login_page.dart`, `05_ui_practice_app/lib/profile_page.dart`, `05_ui_practice_app/lib/pages/settings_page.dart`, `05_ui_practice_app/lib/ui_kits/`, `05_ui_practice_app/lib/features/simulator8085/simulator.dart`, `05_ui_practice_app/lib/features/simulator8085/processor.dart`
- **Status:** Working prototype as a UI collection. The 8085 screens are interface only: Run/Add/Clear/Delete menu actions are empty, register and flag values are fixed at zero, and no assembly code is executed. The profile photo asset is not published, so avatars will not load from a fresh clone.

### 06_sleep_on_time

My largest Flutter project so far: a sleep-session screen combining an audio player and a countdown timer. The user can play, pause, and stop a sleep audio asset, adjust volume with a slider, choose a duration with a time picker, and when the timer finishes the playback stops automatically and a snackbar confirms it. The screen uses a background image with a dark gradient and glass-style cards.

- **Important files:** `06_sleep_on_time/lib/main.dart`, `06_sleep_on_time/lib/audiocontroller.dart`, `06_sleep_on_time/lib/timer_screen.dart`, `06_sleep_on_time/pubspec.yaml`
- **Status:** Working prototype. The 61 MB `sleep.mp3` audio file is kept only on my PC and excluded from this repository (see `.gitignore`), so playback needs a local audio file at `assets/audio/sleep.mp3` before it can work from a clone. The files also contain large commented-out earlier versions, and `just_audio` is declared but unused.

---

## Project structure

```text
flutter-mobile-dev-journey/
|-- 01_basics/
|   |-- master_layout_day_2.dart
|   `-- recap.dart
|-- 02_demo_app/
|   |-- lib/main.dart
|   `-- pubspec.yaml
|-- 03_recap_app/
|   |-- lib/
|   |   |-- main.dart
|   |   `-- widget/navigation_bar.dart
|   `-- pubspec.yaml
|-- 04_todo_app/
|   |-- lib/
|   |   |-- main.dart
|   |   |-- models/todo.dart
|   |   `-- pages/todo_homepage.dart
|   `-- pubspec.yaml
|-- 05_ui_practice_app/
|   |-- assets/image/logo.png
|   |-- lib/
|   |   |-- main.dart
|   |   |-- profile_page.dart
|   |   |-- pages/
|   |   |   |-- login_page.dart
|   |   |   `-- settings_page.dart
|   |   |-- ui_kits/
|   |   |   |-- app_button.dart
|   |   |   |-- app_colors.dart
|   |   |   |-- app_text.dart
|   |   |   `-- loginpage_ui_kits.dart
|   |   `-- features/simulator8085/
|   |       |-- processor.dart
|   |       `-- simulator.dart
|   `-- pubspec.yaml
|-- 06_sleep_on_time/
|   |-- assets/image/
|   |   |-- logo.jpg
|   |   `-- sleep_bg.jpg
|   |-- lib/
|   |   |-- main.dart
|   |   |-- audiocontroller.dart
|   |   `-- timer_screen.dart
|   `-- pubspec.yaml
|-- .gitignore
`-- README.md
```

Platform folders (`android/`, `ios/`, `web/`, `windows/`, `linux/`, `macos/`) and build output from the original projects are not included; this archive preserves the Dart source, configuration, and small assets. Personal and large assets listed in `.gitignore` exist only on my PC.

---

## Installation and running projects

Prerequisites:

- Flutter SDK (the projects declare Dart SDK `^3.10.1`, except `04_todo_app`, which allows `>=3.0.0 <4.0.0`)
- Android Studio or VS Code with the Flutter extension
- An Android emulator, a physical device, or another Flutter target

Check your setup:

```bash
flutter doctor
```

Each numbered app folder is a separate project. Because platform scaffolding is not included in this archive, regenerate it once inside the app folder, then fetch dependencies and run:

```bash
cd 04_todo_app
flutter create .
flutter pub get
flutter run
```

Notes:

- `01_basics` has no `pubspec.yaml`; treat those files as reference snippets to copy into a Flutter project's `lib/` folder, not as a standalone app.
- `06_sleep_on_time` needs an audio file at `06_sleep_on_time/assets/audio/sleep.mp3` before playback can work, because the original 61 MB file is not published.
- `05_ui_practice_app` references `assets/image/profile.jpg` for avatars; that personal photo is not published, so add your own image at that path or expect the avatar image to fail to load.

---

## Testing and code quality

The original projects contained only the default generated `widget_test.dart` template tests (in the root project, demo, recap, and UI practice projects), and the sleep app's `test/` folder was empty. There are no custom tests for my own logic yet, so the template tests were not copied into this archive.

`flutter analyze` and `flutter test` were not run while preparing this repository, because no Flutter SDK was available in the environment used to organize it. I am not claiming the code is analysis-clean; known issues visible from reading the code include the undisposed controllers in `loginpage_ui_kits.dart`, the unused `just_audio` dependency, missing published assets noted above, and large commented-out code blocks in the sleep app.

---

## Tools and technologies represented

- **Language:** Dart
- **Framework:** Flutter with Material Design
- **State approach:** built-in `setState` only; no state-management package yet
- **Packages:** `audioplayers` (used), `just_audio` (declared, unused), `cupertino_icons`, `flutter_lints`, `flutter_launcher_icons`
- **IDE/project environment:** IntelliJ IDEA / Android Studio project files in the original workspace
- **Version control:** Git and GitHub

---

## Current status and items to fix

- `01_basics/recap.dart` imports from the original `my_apps` package and shows an empty `MaterialApp`.
- `03_recap_app` navigation destinations do not switch pages.
- `04_todo_app` tasks are not persisted and cannot be edited.
- `05_ui_practice_app` login/profile actions are placeholders, the 8085 simulator has no execution engine, and the profile photo asset is not published.
- `06_sleep_on_time` needs a local `sleep.mp3`, contains large commented-out earlier versions, and declares an unused `just_audio` dependency.
- No custom tests and no API, database, or local-storage practice yet.

---

## Learning principle

I am using this repository as a practical learning journal: write a small example, understand the widget or language feature behind it, run it, identify what is unfinished or wrong, and improve the implementation. The goal is not only to collect screens, but to understand why each part works and how the concepts combine inside a real application.

---

## About

I am a final-year Electronics and Communication Engineering student from Nepal, interested in embedded systems, firmware, and application development. This repository preserves my Flutter learning progress alongside my [Kotlin Learning Journey](https://github.com/Aabiskar-subedi/kotlin-learning-journey) and hardware projects.
