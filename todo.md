# Scoutaway Development Checklist

## Phase 1: Project Foundation & Core UI Shell

- [x] **Project Initialization:** Create a new Flutter project.
- [x] **Theming & Styling:**
  - [x] Enable **Material 3** in the Flutter project's `MaterialApp`.
  - [x] Create a dedicated theme file (e.g., `lib/theme/app_theme.dart`).
  - [x] In the theme file, define the application's `ThemeData`. (Final design files will be provided separately.)
  - [ ] **Figma Design Files:** Supply Figma design files for UI implementation as early as possible, ideally before or during Phase 1, to guide initial UI scaffolding and theming.
- [x] **Firebase Integration:**
  - [x] Create a new Firebase project.
  - [x] Configure the Flutter app to connect with Firebase for both iOS and Android.
- [x] **UI Scaffolding:**
  - [x] Build the main app shell with a `Scaffold`.
  - [x] Implement the custom extended `AppBar`.
  - [x] Create the `Menu Drawer` with static items.
  - [x] Create the `Event Page` structure with a `BottomNavigationBar`.
- [x] **Basic Navigation:** Set up routing between the home screen and the Event Page and User Profile page.

## Phase 2: User Authentication & Anonymous Access

- [ ] **Firebase Auth Setup:**
  - [ ] Enable **Anonymous Authentication** in the Firebase console.
  - [ ] Enable Email/Password and potentially Google/Apple sign-in methods.
- [ ] **Anonymous Login:** Automatically sign users in anonymously when they first open the app.
- [ ] **UI/UX for Auth:**
  - [ ] Design and build the full login and registration screens.
  - [ ] Create non-intrusive UI prompts for anonymous users.
- [ ] **Account Linking:** Implement logic to link an anonymous user's data to a new, permanent account.
- [ ] **State Management:** Manage user state (anonymous, logged in) and reflect this in the UI.
- [ ]

- [ ] **Profile Page:** Build the user profile page to display user information.

## Phase 3: Event Display & Management

- [ ] **Data Modeling:** Create Dart models for `events` and `user_events`.
- [ ] **Backend Data:** Populate the `events` collection in Firestore with sample data.
- [ ] **Home Page Feed:** Fetch and display events from Firestore in a vertically scrolling grid of cards, 2 across, on the home screen.
- [ ] **Event Page (Information)::** Display detailed event information.
- [ ] **"Save as Favourite" Feature:** Implement the "Save as Favourite" functionality.
- [ ] **Drawer Integration:** Populate the "Saved Events" list in the drawer.
- [ ] **Search Functionality:** Implement search for events by name and location.

## Phase 4: Mapbox Integration & Core Map Features

- [ ] **SDK Setup:** Add and configure the Mapbox Flutter SDK.
- [ ] **Basic Map Display:** Load and center the map on the Event Page.
- [ ] **GeoJSON Rendering:**
  - [ ] Fetch and parse GeoJSON data from Firestore.
  - [ ] Render POIs with custom icons.
  - [ ] Render polygons and polylines.
- [ ] **POI Interaction:**
  - [ ] Create a POI filter UI.
  - [ ] Implement filtering logic.
  - [ ] Display POI details in a bottom sheet.
- [ ] **Map Controls:** Add buttons for user location and resetting the map view.

## Phase 5: Schedule & Friends Functionality

- [ ] **Schedule Display:**
  - [ ] Create a Dart model for `event_schedules`.
  - [ ] Fetch and display the event schedule.
  - [ ] Implement a tabbed view for multi-day events.
- [ ] **Friends List UI:** Build the UI for the "Friends" tab.
- [ ] **Invitation System:**
  - [ ] Implement the "Invite Friends" button with a deep link.
  - [ ] Create the backend logic for handling friend requests.

## Phase 6: Advanced Features & Real-Time

- [ ] **QR Code Scanner:**
  - [ ] Integrate a QR code scanning package.
  - [ ] Implement the FAB to open the scanner.
  - [ ] Handle the scanned data for deep linking.
- [ ] **Friend Location Sharing:**
  - [ ] Implement the permissions flow for location sharing.
  - [ ] Set up the backend to handle location updates.
  - [ ] Display friend locations on the map in real-time.

## Phase 7: Finalization & Non-Functional Requirements

- [ ] **Security:** Write and deploy Firebase Security Rules.
  - [ ] Offline Caching: Implement a caching strategy for offline use.
  - [ ] Performance Tuning: Profile and optimize the app.
  - [ ] Testing: Conduct thorough end-to-end testing.
  - [ ] App Store Prep: Prepare for deployment to the App Store and Google Play.
