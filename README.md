# Task Manager

A Flutter internship assignment app with Firebase Authentication, Cloud Firestore task CRUD, and a motivational quote fetched from the Quotable REST API.

## Features

- Email/password sign up, login, and logout with Firebase Authentication.
- Per-user task storage in Cloud Firestore.
- Add, edit, delete, and mark tasks as completed.
- Task fields: title, description, date, and status.
- Random quote and author from `https://api.quotable.io/random`.
- Responsive Material 3 UI with validation, loading states, and error handling.

## Folder Structure

```text
lib/
  models/
  screens/
  services/
  widgets/
  firebase_options.dart
  main.dart
```

## Firebase Setup

1. Create a Firebase project.
2. Enable Authentication, then enable the Email/Password provider.
3. Create a Cloud Firestore database.
4. Install the FlutterFire CLI if needed:

```bash
dart pub global activate flutterfire_cli
```

5. Configure this app from the project root:

```bash
flutterfire configure
```

Use these app identifiers when adding platform apps:

- Android package: `com.internshala.assignment.task_manager`
- iOS bundle ID: `com.internshala.assignment.taskManager`

The generated `lib/firebase_options.dart` should replace the placeholder file in this repository.

## Firestore Rules

Use rules like these so each user can access only their own tasks:

```js
rules_version = '2';

service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId}/tasks/{taskId} {
      allow read, write: if request.auth != null
        && request.auth.uid == userId;
    }
  }
}
```

## Run Locally

```bash
flutter pub get
flutter run
```

## Build APK

```bash
flutter build apk --release
```

The APK is generated at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Test

```bash
flutter test
```

## Submission Checklist

- GitHub repository link
- APK file
- README with setup steps
- 2-3 minute demo video
