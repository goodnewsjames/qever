# Qevers Project Documentation

## Introduction
Qevers is a high-performance, offline-first productivity application built with Flutter. The project is engineered to provide an instantaneous user experience by leveraging local persistence as the primary data source, coupled with a robust real-time synchronization engine powered by Firebase.

## Technical Architecture
The application employs a layered modular architecture to ensure separation of concerns, testability, and scalability.

### Core Architectural Layers
*   Presentation Layer: Flutter widgets and pages optimized for reactive UI updates.
*   Logic Layer (Controllers): ChangeNotifiers that manage business logic and UI state while remaining independent of widgets.
*   Infrastructure Layer (Services): Low-level services for data persistence, authentication, and network synchronization.

## Tech Stack and Dependencies
The project utilizes a curated selection of industry-standard packages to provide specific functionality.

### Core Framework and State
*   Flutter/Dart: Cross-platform development framework.
*   Provider: Facilitates dependency injection and state management.
*   UUID: Generates unique identifiers for notes to ensure consistency across synchronized devices.

### Data Persistence
*   Hive and Hive Flutter: A lightweight, high-performance NoSQL key-value store used for local-first persistence.
*   Cloud Firestore: NoSQL document database used for real-time cloud storage and cross-device data mirroring.
*   Hive Generator and Build Runner: Automates the creation of TypeAdapters for model serialization.

### User Authentication
*   Firebase Core and Auth: Scalable authentication backend.
*   Google Sign In: Optional Google authentication provider.
*   Anonymous authentication: Guest access before account registration.

### UI and Content
*   Fleather: A rich-text editor supporting the Delta format for structured content storage.
*   Google Fonts: Integration for modern typography.
*   Font Awesome Flutter: Enhanced iconography system.

### Connectivity
*   Connectivity Plus: Monitors the device network state to trigger background synchronization.

## Service Infrastructure (Logic Engine)
The following infrastructure services handle the core "behind the scenes" operations of the application.

### AuthService
*   Manages user lifecycles, including sign-up, login, logout, and password resets.
*   Handles multi-provider authentication (Email, Google, Facebook).
*   Provides a persistent authentication stream for the application to react to session changes.

### HiveService
*   Interfaces directly with the local Hive database.
*   Manages note indexing for high-speed retrieval of large datasets.
*   Handles type-safe storage of Note objects using custom TypeAdapters.

### CloudService
*   Abstracts interaction with Firestore collections.
*   Uses User UID-based path isolation to ensure data security and privacy.
*   Provides reactive streams for real-time cloud data monitoring.

### SyncService
*   The coordination hub of the application.
*   Implements the "Last-Write-Wins" conflict resolution logic based on timestamps.
*   Monitors local changes via Hive box watchers.
*   Triggers automated "Push" operations when transitioning from offline to online states.

## State Management and Controllers (UI Engine)
These components translate business logic into reactive UI updates.

### NotesProvider
*   Manages the primary local list of active notes.
*   Implements deep-search algorithms for filtering titles, content, and tags.
*   Handles sorting logic (Date Created, Date Modified) and view toggling (Grid vs List).

### TrashController
*   Manages "Soft-Deleted" notes.
*   Handles restoration logic and permanent "Hard-Delete" triggers for cloud and local storage.

### NewNoteController
*   Manages the state of the active rich-text editor instance.
*   Handles formatting logic and content serialization to the Delta format.

### RegistrationController
*   Coordinates the onboarding and authentication UI flows.
*   Implements a critical safety mechanism that clears all local data before new session initialization.

## Key Feature Implementation

### Offline-First Philosophy
Every user action is committed to Hive immediately. This ensures that the UI never lags due to network latency. The SyncService works in the background to mirror these changes to the cloud once a connection is verified.

### Robust Synchronization
The synchronization engine handles complex scenarios:
*   Real-time Remote Updates: Remote changes are processed immediately via Firestore snapshots.
*   Hard Delete Synchronization: Physical deletions on the server are mirrored to the local storage.
*   Conflict Resolution: If a note is edited on multiple devices, the version with the most recent `dateModified` timestamp is retained.

### Data Privacy and Security
*   Multi-layered authentication prevents unauthorized access.
*   Explicit data-clearing protocols ensure that local Hive storage is wiped during logout and login sessions to protect user privacy.

## Clone and Run

### Requirements

* Flutter with Dart SDK 3.9.2 or newer (`flutter doctor` can check the local setup).
* Android SDK and Java 17 for Android builds.
* A Firebase project for app startup, authentication, and cloud sync.

Clone the repository, change into its root directory, then install packages:

```sh
flutter pub get
```

### Configure Firebase

1. Create a Firebase project and register an Android app with application ID `com.devgoodnews.qever` (the current ID in `android/app/build.gradle.kts`). If you change the Android application ID, register that ID instead.
2. Install Node.js, then install the Firebase CLI and FlutterFire CLI and sign in:

   ```sh
  npm install -g firebase-tools
   firebase login
   dart pub global activate flutterfire_cli
   ```

   Ensure the Dart pub cache `bin` directory is on your `PATH` if the `flutterfire` command is not found.
3. From the repository root, configure the platforms you intend to run. For Android:

   ```sh
   flutterfire configure --project=your-firebase-project-id --platforms=android
   ```

   This generates `lib/firebase_options.dart` and the Android `google-services.json`. Configure additional platforms with FlutterFire if needed. These generated, project-specific client files are ignored by Git; do not commit them.
4. In Firebase Console, enable the Authentication providers the app uses: Anonymous and Email/Password. Enable Google if you want Google sign-in.
5. If enabling Google sign-in for Android, get the debug signing fingerprints with `(cd android && ./gradlew signingReport)`, register the SHA-1 and SHA-256 fingerprints on the Firebase Android app, then rerun `flutterfire configure` from the repository root.
6. Create a Cloud Firestore database and apply the owner-only rules below. The app stores notes at `users/{userId}/notes/{noteId}`. These rules ensure a signed-in user can access only their own notes:

   ```firestore
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /users/{userId}/notes/{noteId} {
         allow read, write: if request.auth != null
           && request.auth.uid == userId;
       }
     }
   }
   ```

   Publish the rules from Firebase Console under Firestore Database > Rules. Do not use open rules such as `allow read, write: if true`.

After configuring Firebase, run the app on a connected device or emulator:

```sh
flutter run
```

### Build an Android APK

Build a debug APK (no release signing key needed):

```sh
flutter build apk --debug
```

The APK is written to `build/app/outputs/flutter-apk/app-debug.apk`.

For a distributable release APK, create and protect your own signing key. The Android Gradle configuration reads `android/key.properties` and expects these entries:

```properties
storePassword=your-keystore-password
keyPassword=your-key-password
keyAlias=upload
storeFile=upload-keystore.jks
```

Place the keystore at `android/app/upload-keystore.jks`, keep both it and `android/key.properties` private, then build:

```sh
flutter build apk --release
```

The release APK is written to `build/app/outputs/flutter-apk/app-release.apk`. Never commit signing keys or passwords.

## Repository Configuration

Firebase client configuration is generated for each developer and is not included in the repository. Firebase client API keys identify an app; they are not substitutes for database security. Keep Firestore rules restrictive, and never commit Firebase Admin service-account keys, signing keys, or passwords. `firebase.json` contains Firebase CLI project/hosting configuration; review its target before deploying hosting or other Firebase resources.

UserOrient integration is optional. Provide your own key at run or build time with `--dart-define=USERORIENT_API_KEY=your-key`; without it, the integration remains disabled. Values compiled into a client app can be extracted, so use only a client-restricted key, never an administrative credential.

If you change Hive model annotations, regenerate the adapters with:

```sh
dart run build_runner build --delete-conflicting-outputs
```

