# 🎓 Student Firebase App - Workshop Guide

A simple Flutter application demonstrating Firebase Firestore integration for storing and managing student data. This project is designed for **Firebase Setup Workshop** demonstrations.

---

## 📋 Table of Contents

1. [Prerequisites](#prerequisites)
2. [Firebase Console Setup](#firebase-console-setup)
3. [Flutter Firebase Configuration](#flutter-firebase-configuration)
4. [Running the App](#running-the-app)
5. [Project Structure](#project-structure)
6. [Features](#features)
7. [Firestore Security Rules](#firestore-security-rules)
8. [Troubleshooting](#troubleshooting)

---

## 🔧 Prerequisites

Before starting, ensure you have the following installed:

- ✅ **Flutter SDK** (3.0 or higher) - [Install Flutter](https://docs.flutter.dev/get-started/install)
- ✅ **Dart SDK** (comes with Flutter)
- ✅ **Android Studio** or **VS Code** with Flutter extensions
- ✅ **Node.js** (for Firebase CLI) - [Install Node.js](https://nodejs.org/)
- ✅ **A Google Account** (for Firebase)

### Verify Flutter Installation

```bash
flutter doctor
```

All checkmarks should be green for your target platform.

---

## 🔥 Firebase Console Setup

### Step 1: Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click **"Create a project"** (or "Add project")
3. Enter project name: `student-firebase-app` (or your preferred name)
4. Enable/disable Google Analytics (optional for this workshop)
5. Click **"Create project"**
6. Wait for the project to be created, then click **"Continue"**

### Step 2: Enable Cloud Firestore

1. In the Firebase Console, select your project
2. In the left sidebar, click **"Build" → "Firestore Database"**
3. Click **"Create database"**
4. Choose **"Start in test mode"** (for workshop purposes)
   
   > ⚠️ **Warning**: Test mode allows anyone to read/write data. Use production rules in real apps!

5. Select a Cloud Firestore location (choose the nearest region)
6. Click **"Enable"**

### Step 3: Register Your App

#### For Android:

1. In Firebase Console, click the **Android icon** on the project overview page
2. Enter Android package name: `com.example.student_firebase_app`
   
   > 📝 Find this in `android/app/build.gradle` under `applicationId`

3. (Optional) Enter app nickname: `Student Firebase App`
4. (Optional) Enter SHA-1 for Google Sign-In (not needed for this workshop)
5. Click **"Register app"**
6. **Download `google-services.json`**
7. Place it in `android/app/` directory
8. Click **"Next"** through the remaining steps

#### For iOS (Optional):

1. Click the **iOS icon** in Firebase Console
2. Enter iOS bundle ID: `com.example.studentFirebaseApp`
3. Download `GoogleService-Info.plist`
4. Add it to `ios/Runner/` using Xcode

#### For Web (Optional):

1. Click the **Web icon** (</>) in Firebase Console
2. Enter app nickname: `Student Firebase Web`
3. No need to set up Firebase Hosting
4. Click **"Register app"**
5. Copy the Firebase configuration (we'll use FlutterFire CLI instead)

---

## ⚡ Flutter Firebase Configuration

### Step 1: Install Firebase CLI

```bash
npm install -g firebase-tools
```

### Step 2: Login to Firebase

```bash
firebase login
```

This will open a browser window - sign in with your Google account.

### Step 3: Install FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

> 📝 Make sure Dart's pub cache bin is in your PATH:
> - **Windows**: `%LOCALAPPDATA%\Pub\Cache\bin`
> - **macOS/Linux**: `~/.pub-cache/bin`

### Step 4: Configure Firebase in Your Flutter Project

Navigate to your project directory and run:

```bash
flutterfire configure
```

1. Select your Firebase project from the list
2. Select the platforms you want to configure (Android, iOS, Web)
3. This will:
   - Create `lib/firebase_options.dart`
   - Update platform-specific files automatically
   - Download and configure `google-services.json` (Android)
   - Download and configure `GoogleService-Info.plist` (iOS)

### Step 5: Get Dependencies

```bash
flutter pub get
```

---

## 🚀 Running the App

### Android Emulator or Device

```bash
flutter run
```

### Chrome (Web)

```bash
flutter run -d chrome
```

### iOS Simulator (macOS only)

```bash
flutter run -d ios
```

### List Available Devices

```bash
flutter devices
```

---

## 📁 Project Structure

```
lib/
├── main.dart                      # App entry point & Firebase init
├── firebase_options.dart          # Generated Firebase config (auto-created)
├── models/
│   └── student.dart               # Student data model
├── services/
│   └── firebase_service.dart      # Firebase CRUD operations
└── screens/
    ├── home_screen.dart           # Student list screen
    └── add_student_screen.dart    # Add/Edit student form
```

### Key Files Explained

| File | Description |
|------|-------------|
| `main.dart` | Initializes Firebase and sets up the app theme |
| `student.dart` | Defines the Student model with toJson/fromJson methods |
| `firebase_service.dart` | Contains all Firestore CRUD operations |
| `home_screen.dart` | Displays real-time list of students with edit/delete options |
| `add_student_screen.dart` | Form for adding or editing student data |

---

## ✨ Features

- ➕ **Add Students**: Create new student records with name, roll number, course, and email
- 📖 **View Students**: Real-time list of all students
- ✏️ **Edit Students**: Update existing student information
- 🗑️ **Delete Students**: Remove students with confirmation dialog
- 🔄 **Real-time Sync**: Changes reflect instantly across all devices
- ✅ **Form Validation**: Input validation for all fields

---

## 🔐 Firestore Security Rules

### Development/Workshop Rules (Test Mode)

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if true;
    }
  }
}
```

> ⚠️ **Never use test mode rules in production!**

### Production Rules (Recommended for real apps)

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Students collection
    match /students/{studentId} {
      // Allow read for authenticated users
      allow read: if request.auth != null;
      
      // Allow write for authenticated users
      allow create: if request.auth != null;
      allow update: if request.auth != null;
      allow delete: if request.auth != null;
    }
  }
}
```

### Applying Security Rules

1. Go to Firebase Console → Firestore → Rules
2. Replace the existing rules with your desired rules
3. Click **"Publish"**

---

## 🐛 Troubleshooting

### Common Issues

#### 1. `firebase_options.dart` not found

**Solution**: Run `flutterfire configure` to generate this file.

```bash
flutterfire configure
```

#### 2. "No Firebase App '[DEFAULT]'" error

**Solution**: Ensure Firebase is initialized in `main.dart`:

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}
```

#### 3. Gradle build fails on Android

**Solution**: Update `android/build.gradle`:

```gradle
buildscript {
    dependencies {
        classpath 'com.google.gms:google-services:4.4.0'
    }
}
```

And `android/app/build.gradle`:

```gradle
apply plugin: 'com.google.gms.google-services'
```

> 📝 FlutterFire CLI usually handles this automatically.

#### 4. "Permission denied" errors

**Solution**: Check Firestore security rules. For testing, ensure you're in test mode.

#### 5. Web: CORS or Network Issues

**Solution**: Ensure your Firebase project has the web app registered and configured properly.

#### 6. FlutterFire CLI not found

**Solution**: Add Dart's pub cache to your PATH:

**Windows PowerShell:**
```powershell
$env:Path += ";$env:LOCALAPPDATA\Pub\Cache\bin"
```

**macOS/Linux:**
```bash
export PATH="$PATH":"$HOME/.pub-cache/bin"
```

---

## 📚 Firestore Data Structure

This app uses the following Firestore structure:

```
students (collection)
│
├── {auto-generated-id} (document)
│   ├── name: "John Doe"
│   ├── rollNumber: "CS2024001"
│   ├── course: "Computer Science"
│   └── email: "john.doe@example.com"
│
├── {auto-generated-id} (document)
│   ├── name: "Jane Smith"
│   ├── rollNumber: "EC2024002"
│   ├── course: "Electronics"
│   └── email: "jane.smith@example.com"
│
└── ... more documents
```

---

## 🎯 Workshop Exercise Ideas

1. **Add a new field**: Add "phone number" to the student model
2. **Search functionality**: Implement student search by name
3. **Sorting options**: Add sorting by name, roll number, or course
4. **Batch delete**: Allow deleting multiple students at once
5. **Export data**: Export student list to CSV

---

## 📖 Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Firebase Documentation](https://firebase.google.com/docs)
- [FlutterFire Documentation](https://firebase.flutter.dev/)
- [Cloud Firestore Guide](https://firebase.google.com/docs/firestore)

---

## 📄 License

This project is created for educational/workshop purposes. Feel free to use and modify!

---

**Happy Coding! 🚀**
