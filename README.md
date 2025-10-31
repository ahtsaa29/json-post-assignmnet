Flutter Assignment with GetX & SQLite
A Flutter application demonstrating API integration with GetX state management and SQLite local database storage.

Features

1. Fetch + List + Detail + Update
   • Fetch posts from: https://jsonplaceholder.typicode.com/posts
   • Display a list of posts showing title & body.
   • On tapping a post, navigate to a Details Screen.
   • Allow editing the title in the detail screen.
   • When saved, return back and update the list without re-fetching the API.

2. Local Data Caching
   • Fetch data once and save it locally
   • On app restart, load the cached data first.
   • Provide pull-to-refresh to update fresh data.

3. Form + Validation
   • Create a form with Name, Email, and Phone fields.
   • Validate fields in real-time (highlight errors visually).
   • The submit button should be enabled only when all fields are valid.
   • Show loading indicator on submit and display success message.

Technology Stack

State Management: GetX
Local Database: SQLite (sqflite package)
API Integration: HTTP package
Navigation: GetX Navigation
Reactive Programming: GetX Observables

Flutter SDK (3.35.2)

Installation Steps

1. Clone the repository
2. Install dependencies
   flutter pub get
3. Run the app

Data Flow

App Startup:

Initialize SQLite database
Inject PostController with GetX
Load cached posts from database

Data Fetching:

Check SQLite for existing data
If empty, fetch from API
Save fetched data to SQLite

Data Update:

Update post in SQLite
Update observable list
UI automatically rebuilds

Pull-to-Refresh:

Fetch fresh data from API
Replace SQLite data
Update observable list
