# Scoutaway: Mobile Event Companion App - Business Requirements Document (BRD)

## 1. Project Overview

This document outlines the functional and non-functional requirements for the "Scoutaway" mobile application. The app's primary purpose is to enhance the attendee experience at large-scale events by providing a dynamic, real-time map, schedule, and social platform. The app will be developed using `Flutter` for cross-platform deployment on iOS and Android, with `Firebase` serving as the backend.

## 2. Business Objectives

- Improve attendee navigation and wayfinding at events.
- Facilitate social connections and group coordination among friends at events.
- Provide a sustainable, digital alternative to printed event maps and schedules.
- Offer event organisers a platform to deliver real-time information to attendees.
- Establish a scalable foundation for future enhancements and features.

## 3. Functional Requirements

### 3.1 User Interface (UI) & Navigation

- **App Bar:** The app's main app bar will be a custom, extended bar with a centered logo, a Menu button on the left, and a User Profile icon on the right. A Search bar will be positioned below the main bar for easy event lookup.
- **Menu Drawer:** The drawer, accessible from the Menu button, will contain:
    - The App Logo.
    - A Sign In / Sign Up button (if the user is anonymous).
    - A list of the user's Saved Events (only for logged-in users).
    - App Settings.
    - A Share App button.
- **User Profile:** Tapping the User Profile icon will navigate to the user's profile page if logged in; otherwise, it will prompt them to sign in or create an account.

#### 3.1.1 Anonymous & Authenticated Users
- **Anonymous Access:** Users can open and use the app without creating an account. They can browse events, view maps, and see schedules.
- **Authenticated Access:** To use personalized features, users must sign in. Anonymous users will be prompted to create an account or log in when they attempt to use these features.

#### 3.1.2 Design System & Theming
- **Design System:** The application will adhere to Google's **Material 3** design guidelines to ensure a modern, consistent, and accessible user interface.
- **Theming:** A centralized theme file will be created to manage the application's color palette, typography, and component styles. This will allow for easy updates to the app's look and feel and will support both light and dark modes.

- **Event Cards:** The home page will feature a vertically scrolling grid of cards, 2 across, for events. Each card will display an event's image, date, name, a "Save as Favourite" icon, and a "Share Event" button.
- **Event Page:** Upon selecting an event, the user is taken to the Event Page. This page has a dedicated app bar with the event logo, a user icon, and a back/close arrow. A bottom navigation bar will contain four sections: Information, Map, Schedule, and Friends.

### 3.2 Core App Features

- **QR Code Scanner:** A Floating Action Button (FAB) on the home screen will open the device's camera to scan a QR code, which will deep link to a specific event page.
- **Event Management:** Users can add an event to their "My Events" list by clicking the "Save as Favourite" icon on an event card.
    - **Note:** This feature requires the user to be logged in. Anonymous users will be prompted to create an account or sign in.

### 3.3 Map Functionality

- **Mapping Engine:** The app will use `Mapbox` as the core mapping engine for all events.
- **Initial View:** When the user navigates to the Map page, the map will automatically load and center on the specific event's coordinates.
- **User Controls:**
    - A button to show the user's current location on the map.
    - A button to reset the map's view back to the event's default coordinates.
- **Points of Interest (POIs):**
    - A filter button will be available in the app bar next to the user icon.
    - Tapping the filter button will display a list of POI categories.
    - Selecting a category will highlight the corresponding POIs on the map with custom icons.
    - Tapping a custom POI icon will display a bottom sheet with detailed information.
- **POI Data:** The information for POIs will be provided via a `GeoJSON` file. The bottom sheet will dynamically display the following content, only showing what's provided in the file:
    - Image
    - Text
    - Website Link
    - Audio File
    - Video File
- **Polygons and Polylines:** A separate `GeoJSON` file will be used to render custom polygons (e.g., event boundaries, building footprints) and polylines (e.g., footpaths) on the map.
- **Friend Location Sharing:** A toggle will be available to show the real-time location of friends who have granted location-sharing permission for that specific event.

### 3.4 Social & Friend Features

- **Note:** All features in this section require the user to be logged in. Anonymous users will be prompted to create an account or sign in if they attempt to access them.
- **Friends List:** The "Friends" tab on the Event Page will display a list of friends the user has invited or who have invited the user for that specific event.
- **Invite Friends:** The app will have a button to "Invite Friends" to the event via a shareable link.
- **Location Sharing Protocol:**
    - Location sharing is explicitly opt-in and requires the user to approve a request from a friend.
    - Location sharing is only enabled within the app and is not shared with any external services.
    - Location sharing is event-specific and is only active for the event for which permission was granted.
    - Location sharing is time-limited and will automatically end when the event concludes.

### 3.5 Schedule Functionality

- **Event Schedule:** The "Schedule" tab will display a list of all scheduled events for the day, ordered by time.
- **Multi-Day Events:** If the event spans multiple days, tabs for each day will appear below the app bar to filter the schedule list.

## 4. Database Schema (Firebase Firestore)

The following high-level schema outlines the collections and key fields for a `Firebase Firestore` backend. Firebase Anonymous Authentication will be used to generate a `uid` for users who have not signed up.

```json
// users (Collection)
{
  "uid": "User ID from Firebase Auth", 
  "is_anonymous": true, 
  "name": "User's display name", 
  "email": "User's email address", 
  "profile_image_url": "Link to user's profile picture" 
}

// events (Collection)
{
  "event_id": "Unique ID for each event", 
  "name": "Event name",
  "date": "Event date(s)",
  "location_address": "Event location address",
  "about": "Event description",
  "cover_image_url": "URL for the event card image",
  "logo_url": "URL for the event page logo",
  "coordinates": "Latitude and Longitude for map centering",
  "map_geojson_url": "URL to the GeoJSON file for POIs",
  "map_features_geojson_url": "URL to the GeoJSON file for polylines/polygons"
}

// user_events (Collection)
{
  "doc_id": "Unique ID for the relationship",
  "user_id": "Reference to the users document",
  "event_id": "Reference to the events document",
  "is_favourite": true 
}

// event_schedules (Collection)
{
  "schedule_id": "Unique ID", 
  "event_id": "Reference to the events document",
  "day": "Day of the week or date",
  "time": "Time of the scheduled item",
  "title": "Title of the scheduled item",
  "description": "Description of the item"
}

// friends (Collection)
{
  "doc_id": "Unique ID for the relationship", 
  "requester_id": "Reference to the user who sent the invite",
  "recipient_id": "Reference to the user who received the invite",
  "status": "pending" 
}

// friend_locations (Collection)
{
  "doc_id": "Unique ID for the relationship", 
  "user_id": "Reference to the user whose location is being shared",
  "event_id": "Reference to the events document",
  "location": "Geopoint object storing latitude and longitude",
  "timestamp": "Time of the last location update",
  "shared_with": [
    "user_id_1",
    "user_id_2"
  ] 
}
```

## 5. Non-Functional Requirements

- **Performance:** The map must load quickly and render smoothly, even with a high number of POIs and attendees. Real-time location updates should be near-instantaneous.
- **Security:** User data, especially location information, must be handled with the highest level of security. `Firebase Security Rules` must be implemented to ensure users can only see their own data and locations of friends who have explicitly granted permission.
- **Scalability:** The architecture must be scalable to handle thousands of events and concurrent users without performance degradation.
- **Offline Functionality:** The app should cache basic event information (e.g., map data, schedules) to allow for offline viewing in areas with poor network connectivity.
- **Cross-Platform:** The app must be fully functional and provide a consistent user experience on both `iOS` and `Android`.