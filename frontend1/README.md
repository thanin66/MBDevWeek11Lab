# frontend1 — Flutter client for backend1 (JWT login)

A minimal Flutter app that logs a user in against `backend1`'s
`/api/token/` endpoint, stores the access/refresh tokens in memory, and
lists the protected `/api/bookings/` data.

## Setup

```bash
flutter create . --project-name frontend1   # if lib/pubspec.yaml need regenerating for your Flutter version
flutter pub get
flutter run   # or: flutter run -d chrome
```

Make sure `backend1` is running first (`python manage.py runserver 0.0.0.0:8001`),
and that the demo user exists (`python manage.py shell < seed.py`).

## Configuration

Edit `lib/api_service.dart` -> `baseUrl` if needed:
- Android emulator → `http://10.0.2.2:8001`
- iOS simulator / desktop / Chrome → `http://127.0.0.1:8001`

## Demo login

- username: `student01`
- password: `test1234`

## Flow

1. `LoginPage` posts credentials to `/api/token/`.
2. On success, navigates to `BookingsPage`, which calls the protected
   `/api/bookings/` endpoint with `Authorization: Bearer <access_token>`.
3. If the access token has expired, the app calls `/api/token/refresh/`
   with the stored refresh token and retries automatically.
