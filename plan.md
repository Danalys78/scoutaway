### Development Plan: Scoutaway Mobile App

**Phase 1: Project Foundation & Core UI Shell**

- **Goal:** Set up the project, configure Firebase, and build the main, static UI structure, establishing the app's visual identity with Material 3.
- **Tasks:**

  1.  **Project Initialization:** Create a new Flutter project.
  2.  **Theming & Styling:**

      - Enable **Material 3** in the Flutter project's `MaterialApp`.
      - Create a dedicated theme file (e.g., `lib/theme/app_theme.dart`).
      - In the theme file, define the application's `ThemeData`, including the core color scheme (`ColorScheme.fromSeed`), typography, and basic component themes for both light and dark modes. (Final design files will be provided separately.)

  3
  . **UI Scaffolding:** - Build the main app shell with a `Scaffold`, applying styles from the new theme file. - Implement the custom extended `AppBar` with a centered logo and placeholder icons for the menu and profile. - Create the `Menu Drawer` with static items. - Create the `Event Page` structure with a `BottomNavigationBar`. 4. **Basic Navigation:** Set up routing between the home screen and the (currently empty) Event Page and User Profile page.

**Phase 2: User Authentication & Anonymous Access**

- **Goal:** Implement a flexible authentication flow that allows for both anonymous and fully authenticated users.
- **Tasks:**
  1.  **Firebase Auth Setup:**
      - Enable **Anonymous Authentication** in the Firebase console to provide a seamless initial user experience.
      - Enable Email/Password and potentially Google/Apple sign-in methods.
  2.  **Anonymous Login:** Automatically sign users in anonymously when they first open the app.
  3.  **UI/UX for Auth:**
      - Design and build the full login and registration screens.
      - Create non-intrusive UI prompts that appear when an anonymous user tries to access a protected feature (e.g., "Save as Favourite," "Add Friend"). These prompts will encourage them to create an account.
  4.  **Account Linking:** Implement the logic to link an anonymous user's session and data to a new, permanent account when they decide to sign up.
  5.  **State Management:** Implement logic to manage user state (anonymous, logged in) and reflect this in the UI (e.g., showing "Sign In" vs. "User Profile").
  6.  **Firestore `users` Collection:** When a user registers (or is created anonymously), create a corresponding document for them in the `users` collection, including an `is_anonymous` flag.
  7.  **Profile Page:** Build the user profile page to display user information.

**Phase 3: Event Display & Management**

- **Goal:** Fetch event data from Firestore and display it to the user. Allow users to save their favorite events.
- **Tasks:**
  1.  **Data Modeling:** Create Dart models for the `events` and `user_events` collections to ensure type-safe data handling.
  2.  **Backend Data:** Manually populate the `events` collection in Firestore with sample data for testing.
  3.  **Home Page Feed:** Implement the logic to fetch events from Firestore and display them in a vertically scrolling grid of cards, 2 across, on the home screen.
  4.  **Event Page (Information):** When a user taps an event card, navigate to the Event Page and display the detailed event information (description, date, etc.) on the "Information" tab.
  5.  **"Save as Favourite" Feature:** Implement the functionality for the "Save as Favourite" icon. Tapping it should create/update a document in the `user_events` collection (for logged-in users).
  6.  **Drawer Integration:** Populate the "Saved Events" list in the main menu drawer by fetching the user's favorite events from the `user_events` collection (for logged-in users).

**Phase 4: Mapbox Integration & Core Map Features**

- **Goal:** Integrate the Mapbox SDK and display the event map with custom POIs and features.
- **Tasks:**
  1.  **SDK Setup:** Add the Mapbox Flutter SDK to the project and configure the necessary access tokens for iOS and Android.
  2.  **Basic Map Display:** On the "Map" tab of the Event Page, load the Mapbox map and have it automatically center on the event's coordinates fetched from Firestore.
  3.  **GeoJSON Rendering:**
      - Implement logic to fetch the `map_geojson_url` and `map_features_geojson_url` from the event's document.
      - Parse the GeoJSON data.
      - Render the POIs on the map using custom icons.
      - Render the polygons and polylines on the map.
  4.  **POI Interaction:**
      - Create the filter button and a UI to select POI categories.
      - Implement the filtering logic to show/hide POIs on the map.
      - When a POI icon is tapped, display its information in a bottom sheet.
  5.  **Map Controls:** Add the UI buttons for showing the user's current location and for resetting the map view.

**Phase 5: Schedule & Friends Functionality**

- **Goal:** Build out the event schedule and the foundational social features.
- **Tasks:**
  1.  **Schedule Display:**
      - Create a Dart model for the `event_schedules` collection.
      - On the "Schedule" tab, fetch and display the list of scheduled items for the event, ordered by time.
      - Implement the tabbed view for multi-day events.
  2.  **Friends List UI:** Build the UI for the "Friends" tab, which will initially be a static list.
  3.  **Invitation System:**
      - Implement the "Invite Friends" button to generate a shareable deep link.
      - Create the backend logic to handle friend requests using the `friends` collection (`pending`, `accepted`, `declined` states).

**Phase 6: Advanced Features & Real-Time**

- **Goal:** Implement the remaining core features, including QR scanning and real-time location sharing.
- **Tasks:**
  1.  **QR Code Scanner:**
      - Integrate a Flutter QR code scanning package.
      - Implement the Floating Action Button to open the camera scanner.
      - Handle the scanned data to deep link to the correct event page.
  2.  **Friend Location Sharing:**
      - **Permissions:** Implement the explicit, event-specific, opt-in flow for location sharing between friends.
      - **Backend:** Set up the logic for a user's device to periodically send their location to the `friend_locations` collection in Firestore.
      - **Frontend:** On the map, implement the toggle to subscribe to the location data of accepted friends for that event and display their locations in real-time.

**Phase 7: Finalization & Non-Functional Requirements**

- **Goal:** Polish the app, focusing on security, performance, and offline capabilities.
- **Tasks:**
  1.  **Security:** Write and deploy comprehensive Firebase Security Rules to protect all database collections, especially user and location data.
  2.  **Offline Caching:** Implement a caching strategy (e.g., using a local database like `sqflite` or by leveraging Firestore's built-in offline support) for event data, schedules, and map tiles.
  3.  **Performance Tuning:** Profile the app to identify and fix performance bottlenecks, paying close attention to map rendering speed and battery consumption from location services.
  4.  **Testing:** Conduct thorough end-to-end testing on both iOS and Android physical devices to ensure a consistent and bug-free experience.
  5.  **App Store Prep:** Prepare app store listings, screenshots, and other assets for deployment to the Apple App Store and Google Play Store.
