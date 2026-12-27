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

## Android project

The `android/` folder here was regenerated from a standard Flutter template, not exported with the original course project, so it has not been build-verified. If it gives you trouble, delete `android/` and run `flutter create .` in the project root to regenerate the platform folders for your own Flutter version.

```
flutter pub get
flutter run
```
