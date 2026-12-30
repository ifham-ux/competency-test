# competency-test

The screen resolution for the application is 376 x 812 running on Edge Web Developer Tools (for UI testing).

## Requirements

- Flutter SDK (with Dart SDK `3.14.4` or newer in the `3.x` series)
- An editor such as VS Code or Android Studio
- A browser for web, or an emulator/device for mobile

For Android development, install Android Studio and its Android SDK, then start an emulator or connect a device. iOS builds require macOS and Xcode.

## Run the app

From the project directory, install dependencies:

```sh
flutter pub get
```

See available targets, then run the app on one of them:

```sh
flutter devices
flutter run -d <device-id>
```

For example, to run in Chrome:

```sh
flutter run -d chrome
```

The app calls its configured API at `https://competency-test-sigma.vercel.app`. An internet connection is needed to load user data. The backend is not required to run the Flutter app locally.

## Screenshots
Here are the following documentation for the application

<p align="center">
  <img src="assets/images/1.png" width="250">
  <img src="assets/images/2.png" width="250">
  <img src="assets/images/3.png" width="250">
  <img src="assets/images/4.png" width="250">
</p>
