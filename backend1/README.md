# backend1 — DRF + Simple JWT API

A minimal Django REST Framework backend secured with `djangorestframework-simplejwt`.

## Setup

```bash
pip install -r requirements.txt
python manage.py migrate
python manage.py shell < seed.py     # creates student01 / test1234 + sample bookings
python manage.py runserver 0.0.0.0:8001
```

## Endpoints

| Method | Path                  | Auth        | Description                          |
|--------|-----------------------|-------------|--------------------------------------|
| POST   | `/api/token/`         | none        | Obtain access + refresh token pair    |
| POST   | `/api/token/refresh/` | none        | Exchange refresh token for new access |
| GET    | `/api/bookings/`      | Bearer      | List sample trip bookings             |
| GET    | `/api/me/`            | Bearer      | Identity of the authenticated user    |

## Quick test (HTTPie)

```bash
http POST :8001/api/token/ username=student01 password=test1234
http :8001/api/bookings/ "Authorization: Bearer <access_token>"
```

Used as the backend for `frontend1` (Flutter app doing username/password JWT login).
