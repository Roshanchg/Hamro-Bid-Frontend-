# Hamro Bid — Flutter Client

Flutter client for **Hamro Bid**, a real-time auction platform.

Backend (FastAPI + PostgreSQL + Redis + WebSocket): [hamro_bid_backend](https://github.com/Roshanchg/Hamro-Bid-Backend-)

## Demo

| Feature                             | Preview                            |
| ----------------------------------- | ---------------------------------- |
| Homepage + search / category filter | ![Homepage](docs/homepage.gif)     |
| Create auction                      | ![Add item](docs/add_item.gif)     |
| Live bidding (1)                    | ![Live bid](docs/live_bid.gif)     |
| Live bidding (2)                    | ![Live bid 2](docs/live_bid_2.gif) |
| Place bid                           | ![Create bid](docs/create_bid.gif) |
| Watchlist                           | ![Watchlist](docs/watchlist.gif)   |
| Register                            | ![Register](docs/register.gif)     |
| Login / logout                      | ![Logout](docs/logout.gif)         |
| Google OAuth                        | ![OAuth](docs/oauth.gif)           |
| Password reset (OTP)                | ![OTP](docs/otp.gif)               |
| Edit profile picture                | ![Edit PFP](docs/edit_pfp.gif)     |

## Features

- Email/password authentication with access + refresh tokens stored in secure storage
- Google Sign-In via `google_sign_in`, exchanging the Google ID token for app JWTs
- Password reset flow using an emailed OTP (resend/rate-limit/attempt errors surfaced inline)
- Browse auctions with category chips and debounced title search
- Create auctions with up to 5 images and a read-only confirmation step
- Live bidding screen with countdown, current price, minimum increment, top-5 bid stream and live watcher count via WebSocket
- Watchlist toggle and watchlist screen
- My Bids tabs: Active Bids, Lost Bids, Won Bids, My Auctions
- Profile stats, profile picture upload, logout
- Automatic token refresh on 401, WebSocket reconnect with subscription replay and REST resync

## Tech stack

- **Flutter** (Android target)
- `http` — REST requests
- `web_socket_channel` — WebSocket (`wss://`)
- `flutter_secure_storage` — JWT access/refresh tokens
- `shared_preferences` — cached user profile
- `cached_network_image` — image caching
- `image_picker` — avatar and item images
- `google_sign_in` — Google OAuth
- State: `ValueNotifier` / `ValueListenableBuilder` + singleton services (no external state-management dependency)

## Architecture (client side)

lib/
classes/ models (PublicItems, OwnedItems, ActiveBidItem, TopBidItem, User, UserStats)
enums/ ItemCategory, ItemCondition
services/
auth.dart Session, TokenStore, UserCache, authState, login/logout
network/
requiredConstants.dart Api.base, Api.items, Api.ws, ...
refreshAuth.dart refresh-on-401 helper
errors/ APIError + ValidationError / NotFoundError / InternalError
websocket.dart Wsservice singleton
... request functions per resource
pages/ screens (home, item detail, my bids, watchlist, profile, create item, auth)

- **Session / TokenStore / UserCache** — `Session` keeps the current user and access token in memory for synchronous reads; `TokenStore` persists tokens in `flutter_secure_storage`; `UserCache` persists the profile in `shared_preferences`.
- **APIError** — every failed request is converted into an `APIError` (`statusCode`, `msg`, `fieldErrors`), so forms can map server validation errors to individual fields.
- **Navigation** — `RootPage` swaps pages via `ValueNotifier<int>` (`activePage`) and listens to `authState`; when auth fails, it clears the navigation stack and returns to login. Global notifiers are never disposed by pages — pages only call `removeListener` in `dispose`.
- **Global refresh** — pages that depend on mutable app data (`pfpVersion`, `authState`) use `ValueListenableBuilder` so changes propagate without passing callbacks around.

## WebSocket

`Wsservice` is a singleton that owns a single WebSocket connection for the whole app.

- **Connect:** lazy, on the first `subscribe(itemId)`. The handshake sends `Cookie: access_token=<jwt>`.
- **Subscribe/unsubscribe:** the client keeps its subscription intent in a `Set<String>` and sends `{"type":"subscribe","item_id":...}` / `{"type":"unsubscribe","item_id":...}` frames. Multiple item subscriptions share one socket.
- **Incoming messages:** every parsed message is pushed to a broadcast `StreamController<Map<String, dynamic>>` (`Wsservice.instance.events`). Screens listen, filter by `item_id` and handle `data` (top-5 bid snapshot + total bids), `watchers` (live watcher count), `subscribed` (triggers a REST resync) and ignore `pong` keepalives.
- **Ping:** every 15s the client sends `{"type":"ping"}` to refresh its presence score on the server and keep proxy connections alive.
- **Reconnect:** on unexpected close the service reconnects after 3s and replays its subscription intent. The `subscribed` acknowledgement triggers a REST refetch so anything missed while disconnected is recovered.
- **Auth failures:** close code `4401` triggers a token refresh and one reconnect attempt; if refresh fails, `authState.value = false` causes logout and navigation back to login. `_manualClose` ensures an intentional logout `disconnect()` does not schedule a reconnect.
- **Lifecycle:** pages only call `subscribe` / `unsubscribe` and cancel their own stream subscription in `dispose`. The socket is closed only on logout.

## Auth & session

- Login/register store access + refresh tokens in `flutter_secure_storage` and cache the user profile in `shared_preferences`.
- On app start, `isAuthenticated()` checks token presence/expiry, restores the cached profile into `Session`, and shows the app; otherwise the login page.
- Requests that receive `401` trigger one refresh attempt and then retry the request once. A failed refresh clears storage and routes back to login.
- Google Sign-In initializes `google_sign_in` with the **Web** OAuth client ID as `serverClientId`, sends the returned `idToken` to the backend, and stores the app tokens exactly like password login.

## Images

- `CachedNetworkImage` with the auth cookie for avatars and item images.
- Profile picture: picked with `image_picker`, uploaded as multipart `PATCH /users/pfp`, then the same URL is evicted from the image cache and a global `pfpVersion` notifier (with a `ValueKey`) forces avatar widgets to refetch.
- Item images: multi-pick up to 5 files with `pickMultiImage(limit: remaining)`; MIME type is set explicitly to `image/png` or `image/jpeg` on upload because the backend rejects other content types.

## Running locally

1. Start the backend (see the backend repository), or point the app at a running instance via `Api.base` and `Api.ws`.
2. Configure endpoints in `lib/services/network/requiredConstants.dart`:
   - `Api.base` — REST base URL (e.g. `https://your-backend`)
   - `Api.ws` — WebSocket URL (e.g. `wss://your-backend/ws`)
3. If using Google Sign-In on a physical Android device, register an **Android** OAuth client with the app's package name and debug SHA-1, and pass the **Web** client ID as `serverClientId` in `GoogleSignIn.initialize`.
4. Install and run:

```bash
flutter pub get
flutter run
```

## Not implemented / known limitations

- Push notifications when a watched auction ends (planned).
- Rotation is locked to portrait; landscape layouts were not implemented.
- The demo build points at a Cloudflare tunnel; a public deployment is not provided.
- No automated widget/integration tests; flows were verified manually and against the backend via APIdog.
