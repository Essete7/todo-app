<<<<<<< HEAD
# todo_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
=======
# Simple Todo 📝

A small Flutter app for keeping track of things to do. It has two screens, a light and dark theme, and a few animations.

▶️ **Watch the demo (1 min):https://www.loom.com/share/b1c923002ccf446990e43d805b31fce9

---

## Try it in 60 seconds

1. Open the app. The list is empty, so tap **Add your first todo**.
2. Type a title. Notice that **Save** stays greyed out until you do.
3. Add a note and pick a due date, then save.
4. Tick the checkbox and watch the title get crossed out.
5. Press the bin icon (or swipe left), then tap **Undo** to bring it back.
6. Tap the todo to reopen it, change something, and save again.
7. Tap the sun/moon icon to switch themes.

## The two screens

| Screen | Route | What you can do |
|---|---|---|
| **List** | `/` | See all todos, tick them off, delete with Undo, open one, or add a new one |
| **Detail** | `/todo/new` and `/todo/:id` | Write a title (required), a note, and a due date, then save or delete |

If you open a todo id that doesn't exist, the detail screen shows **"Todo not found"** instead of crashing.

## How each requirement is covered

**Theme.** The app has a light and a dark Material 3 theme built from one indigo seed colour. A `ThemeProvider` holds the current mode, and the icon in the app bar flips it.

**Routing.** All routes live in `router.dart`, using `go_router`. `/todo/new` is listed before `/todo/:id` so the word "new" is never mistaken for an id.

**Animation.**
- Todos fade and grow into the list
- The title strike-through fades in instead of snapping
- The theme icon rotates when it changes
- Screens slide and fade into each other

**State management.** `TodoProvider` keeps the list and tells the UI when it changes. Deleting a todo remembers its position, so Undo puts it back in the same place.

**Navigation.** `context.push` opens the detail screen and `context.pop` returns to the list after saving or deleting.

## Folder layout

```
lib/
├─ main.dart            starts the app and sets up providers
├─ router.dart          routes and page transitions
├─ theme.dart           light and dark themes
├─ models/              the Todo class
├─ providers/           TodoProvider, ThemeProvider
├─ screens/             list_screen, detail_screen
└─ widgets/             todo_tile (the animated list item)
```

## Running it yourself

You need Flutter installed. From the project folder:

```
flutter pub get
flutter run -d chrome
```

## A note on AI

I used **Claude**, an AI assistant from Anthropic, on this project, and I want to be upfront about how much.

**What AI did**
- **Wrote most of the code.** That includes the first version of the screens, providers, router, theme and animated tile.
- **Reworked the app to fit the assignment.** It added the detail screen with note and due date, the `/todo/new` and `/todo/:id` routes, tap-to-open, the "Add your first todo" button and the "Todo not found" screen.
- **Helped fix errors.** It gave corrected versions of files when the app wouldn't compile.
- **Drafted this README.**

**What I did**
- Created the Flutter project and organised the files into the folders above.
- Put the AI-generated code into the project, replaced files when errors appeared, and reported the compiler errors back until the app built.
- Ran the app in Chrome and tested it against the assignment: add, mark done, delete with Undo, edit, the date picker, the empty state, and the theme toggle.

**Why I used AI.** The assignment is about how theming, routing, animation, state management and navigation work together, and writing all of the boilerplate by hand would have taken most of my time. Using AI got me a working app faster, but the code is largely AI-generated and I'm not claiming otherwise.
>>>>>>> ee3123541555e59cd135f643299eba6f17f18a89
