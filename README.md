# Study Board

A Flutter checklist for the Mobile Computing deployment lab. Track study tasks in a browser or on Android. Each new session starts with four sample tasks.

[Live demo](https://uzair567c.github.io/study_board/) · [Download Android APK](https://github.com/uzair567C/study_board/releases/download/v1.0.0/app-release.apk) · [Release notes](https://github.com/uzair567C/study_board/releases/tag/v1.0.0)

## Features

- Add and delete tasks. Blank entries are ignored.
- Mark work complete and filter the list to show only pending tasks.
- See the completion count and progress bar change immediately.

## Screenshots

| All tasks | Pending tasks |
| --- | --- |
| <img src="docs/all.png" width="280" alt="Study Board showing four tasks"> | <img src="docs/pending.png" width="280" alt="Pending view showing three unfinished tasks"> |

## Run locally

Install Flutter 3.50.3. Start an Android emulator or connect a phone with USB debugging enabled.

```sh
flutter pub get
flutter run
```

For the browser, run `flutter run -d chrome`. Run `flutter analyze` and `flutter test` to check the code.

## Install on Android

Download the APK linked above, then open `app-release.apk` on your Android device. If Android prompts you, allow app installation from the source that opened the file. This classroom build uses Android's debug signing configuration.

## Deployment

Pushes to main run the Pages workflow. The feature-ui branch introduces the progress bar. Version tags starting with v trigger the Android workflow, which attaches app-release.apk to a GitHub release. The APK is intended for classroom testing.

## Student

Muhammad Uzair
