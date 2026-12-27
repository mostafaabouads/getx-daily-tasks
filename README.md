# GetX Daily Tasks

The daily-tasks project from the Codivex GetX course, built with Flutter and GetX 4.7.3.

## What it does

- Today's tasks, all tasks, and an add-task screen
- Each task can be toggled done, edited and deleted
- Tasks are stored on the device with get_storage
- Settings screen with theme (light/dark/system) and language (Arabic / English, Arabic is right-to-left)
- Clean architecture folders: `features/tasks/{data,domain,presentation}` with use cases, repositories, controllers and bindings; shared code in `core/` (theme, localization, date helpers, widgets)

## Run

```
flutter pub get
flutter run
```

## Tests

```
flutter test
```
