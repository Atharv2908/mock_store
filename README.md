# Mock Store

A Flutter app where customers browse products from nearby stores based on GPS location, and store owners manage their own store's product catalog.

## How to Run

1. Clone the repo:
   ```bash
   git clone <your-repo-url>
   cd mock_store
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Firebase setup (already configured in this repo via `firebase_options.dart`, but if you want to point it at your own Firebase project):
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
4. Ensure a Firestore database is created in the Firebase console (Build → Firestore Database → Create database → test mode).
5. Run the app:
   ```bash
   flutter run
   ```

## Permissions

The app requests GPS location permission on launch (customer flow). Location permission and internet access are declared in `android/app/src/main/AndroidManifest.xml`.

## Tech Stack

- Flutter + Provider (ChangeNotifier) for state management
- Firebase Firestore as the backend (see SUBMISSION.md for reasoning vs. a REST API)
- `geolocator` for GPS
- `cached_network_image` for product images

## App Flow

1. On launch, choose **Store Owner** or **Customer**.
2. **Store Owner**: create a store (uses current GPS as store location) → manage products (add/edit/delete/stock).
3. **Customer**: grants location permission → sees nearby stores sorted by distance → selects a store → browses/searches products → views product detail → adds to cart → views order summary.

See `SUBMISSION.md` for architecture, trade-offs, and completed/pending features.
