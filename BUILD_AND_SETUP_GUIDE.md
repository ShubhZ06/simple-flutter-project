# Student Firebase App - Build & Setup Guide

This guide details every step required to build, configure, and run this Flutter application with Firebase integration.

## 1. Prerequisites
Ensure you have the following installed on your system:
- **Flutter SDK**: [Download & Install](https://docs.flutter.dev/get-started/install)
- **Node.js & npm**: [Download & Install](https://nodejs.org/) (Required for Firebase CLI)
- **Git**: (Optional but recommended)

## 2. Install Firebase CLI Tools
1.  Open your terminal/command prompt.
2.  Install the global Firebase CLI:
    ```bash
    npm install -g firebase-tools
    ```
3.  Login to Firebase:
    ```bash
    firebase login
    ```

## 3. Install FlutterFire CLI
1.  Run the following command to activate the FlutterFire CLI:
    ```bash
    dart pub global activate flutterfire_cli
    ```
2.  **Crucial Step**: Ensure the pub cache bin directory is in your system's `PATH`.
    - Path to add (Windows): `C:\Users\<YourUser>\AppData\Local\Pub\Cache\bin`
    - Verify by running: `flutterfire --version`

## 4. Project Initialization (If starting from scratch)
*Skip this if you already have the project files.*
```bash
flutter create student_firebase_app
cd student_firebase_app
```

## 5. Add Dependencies
Add the necessary Firebase packages to your `pubspec.yaml`:
```bash
flutter pub add firebase_core cloud_firestore
```

## 6. Configure Firebase
1.  Run the configuration command to link your Flutter app with your Firebase project:
    ```bash
    flutterfire configure
    ```
    - Select your Firebase project (e.g., `student-portal-adf16`).
    - Select the platforms you want to support (Android, iOS, Web, Windows).
    - This generates `lib/firebase_options.dart`.

3.  Initialize Firebase in `lib/main.dart`:
    ```dart
    import 'package:firebase_core/firebase_core.dart';
    import 'firebase_options.dart';

    void main() async {
      WidgetsFlutterBinding.ensureInitialized();
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      runApp(const MyApp());
    }
    ```

## 7. Setup Firestore Database
1.  Go to the [Firebase Console](https://console.firebase.google.com/).
2.  Select your project -> Build -> Firestore Database -> Create Database.
3.  **Security Rules**: To allow development access, ensure your rules allow read/write.
    - Run: `firebase init firestore` (select default options).
    - Edit `firestore.rules` to:
      ```javascript
      rules_version = '2';
      service cloud.firestore {
        match /databases/{database}/documents {
          match /{document=**} {
            allow read, write: if true; // WARNING: Secure this before production!
          }
        }
      }
      ```
    - Deploy rules: `firebase deploy --only firestore:rules`

## 8. Run the Application
You can now run the associated Flutter app on your desired device:

**For Windows:**
```bash
flutter run -d windows
```

**For Web (Chrome):**
```bash
flutter run -d chrome
```

## Common Issues & Troubleshooting
- **Command not found (flutterfire)**: usually means the Pub Cache bin path is not in your environment variables.
- **Permission Denied**: Check your Firestore Security Rules in the Firebase Console or `firestore.rules` file.
- **CardTheme Error**: Ensure you use `CardThemeData` instead of `CardTheme` in `main.dart` for newer Flutter versions.
