# SUBMISSION.md

## Architecture

Followed a Controller → Service → API layered structure:

- **Models** (`lib/models/`): `Store`, `Product`, `CartItem`, `StoreWithDistance` — plain Dart classes with `fromMap`/`toMap` for Firestore serialization.
- **API layer** (`lib/api/`): `StoreApi`, `ProductApi` — raw Firestore reads/writes only, no business logic. Kept deliberately "dumb" so this layer could be swapped for a REST API later without touching anything above it.
- **Service layer** (`lib/services/`): `StoreService`, `ProductService`, `CartService`, `LocationService` — all business logic lives here: distance calculation, nearby-radius filtering, store prioritization, search filtering, single-store cart enforcement.
- **Controllers** (`lib/controllers/`): Provider `ChangeNotifier`s exposed to the UI — `NearbyStoresController`, `ProductListController`, `CartController`, `StoreManagementController`, `RoleController`. Each owns a `ViewStatus` (loading/loaded/empty/error) consumed by a shared `StateHandler` widget.
- **Screens** (`lib/screens/`): one screen per required screen in the brief (Store Dashboard, Product Management, Nearby Stores, Product Listing, Product Detail, Cart, Order Summary), plus a Role Select entry screen.

## Store Prioritization Logic

**Approach:** when a customer views a product that's out of stock at the current store, the app looks up all products sharing the same `name` across all stores, filters to ones with `stockQty > 0`, computes each candidate store's distance from the user, and surfaces the nearest one (e.g. "Available at [Store B], 2.1 km away").

**Assumptions:**
- Products are matched across stores by exact name string match — there is no shared product catalog with a canonical product ID in this scope. A production version would need a canonical catalog to match reliably (e.g. handling "Milk 1L" vs "Milk (1 Litre)").
- This is computed client-side, fine at the demo scale of a handful of stores. At real scale this would move server-side (e.g. a Cloud Function or indexed query) to avoid pulling all name-matching products to the client.
- The "nearby" radius cutoff for the main store list is 10km, a reasonable default for a hyperlocal delivery-style app; not specified in the brief.

## Key Trade-offs

- **Firestore instead of a custom REST API + `http` package.** The brief specifies using the `http` package, but no actual API was provided to call — building a REST backend from scratch (Node/Express + hosting) was out of scope for the time available. Firestore was chosen instead because it's the only realistic option that makes the core premise of the app true across devices: a store owner adding a product on one device is immediately visible to a customer on another device, with no server code to write. The API layer (`StoreApi`/`ProductApi`) is still abstracted behind its own classes, so swapping to a REST implementation later only requires changing that layer.
- **Firestore security rules left in test mode** (open read/write) for the duration of the assignment — no auth was in scope, so proper rules tied to user identity weren't applicable. Documented here as a known limitation, not a silent gap.
- **One store per app session/device.** The brief lists only a Store Dashboard and Product Management screen for the Store module, with no store-switcher screen. Supporting multiple stores per owner would need an additional "My Stores" screen and, realistically, real authentication — out of scope.
- **Single-store cart.** Adding a product from a different store than what's currently in the cart replaces the cart, matching how Zomato/Blinkit-style apps behave. The brief doesn't specify multi-store carts, and mixing stores would complicate the order summary and prioritization logic without a clear ask for it.
- **Cart does not decrement store stock.** The brief's cart requirements stop at "show an order summary" — there's no explicit checkout/place-order action. Decrementing stock on add-to-cart would require reservation/release logic for abandoned carts, which wasn't scoped or built.
- **Product matching for prioritization is name-based**, not ID-based (see above).

## Completed Features

- Store creation (using live GPS as store location)
- Product CRUD (add/edit/delete) with stock quantity
- Customer GPS fetch + nearby stores list, sorted by distance, radius-filtered
- Product listing per store with search
- Product detail screen with stock status
- Store prioritization: out-of-stock product detail view surfaces the nearest in-stock alternative store
- Cart: add/update quantity/remove, single-store enforcement
- Order summary with itemized total
- Loading / Empty / Error states via a shared `StateHandler` widget across all data-driven screens
- Clean architecture: Controller → Service → API throughout

## Pending Features (not implemented — ran out of time)

- **Flutter-side caching (TTL-based local cache)** to reduce redundant Firestore calls — this was scoped (see `AppConstants.cacheTtl`) but not wired up due to time constraints. The intended approach: cache the nearby-stores list and per-store product list in `shared_preferences` as JSON with a timestamp, and skip the Firestore fetch if the cache is younger than 5 minutes.
- No-Internet-specific state handling (`ViewStatus.noInternet` exists in the enum but isn't actively triggered by a connectivity check — errors currently fall through to the generic error state, which is functionally similar but not distinguished in the UI).
- No automated tests (unit or widget) — not attempted given the time budget.

## AI Usage

Used Claude (Anthropic) throughout the development process to speed things up — planning, code generation, and debugging (e.g. resolving Firestore setup issues around the API not being enabled and the database not being provisioned). All architectural and scoping decisions — such as choosing Firestore over a REST API, single-store carts, and not implementing stock reservation — were made deliberately and are documented above rather than left as unexplained gaps.

## Time Taken

Approximately 5 hours, including environment/Firebase setup, architecture planning, implementation, and debugging.
