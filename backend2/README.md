# backend2 — django-oidc-provider (OpenID Connect server)

Turns this Django project into a fully working OpenID Provider (OP) using
`django-oidc-provider`, following the Week 12 lab.

## Setup

```bash
pip install -r requirements.txt
python manage.py migrate
python manage.py creatersakey          # generates the RS256 signing key
python manage.py shell < seed.py       # creates admin + student01 + OIDC client
python manage.py runserver 0.0.0.0:8002
```

## What you get

- `admin / admin1234` — Django admin superuser (manage Clients/Users at `/admin/`)
- `student01 / test1234` — end-user account used to log in from the Flutter app
- OIDC client `flutter-web-app` (`public`, RS256, redirect_uri `http://localhost:50000`)

## Endpoints (auto-registered by django-oidc-provider)

- `GET /.well-known/openid-configuration` — discovery document
- `GET /authorize/` — authorization endpoint (Authorization Code + PKCE)
- `POST /token/` — token endpoint
- `GET /userinfo/` — returns `name`, `email`, `preferred_username`, etc.
- `GET /jwks/` — RS256 public signing key(s)
- `/admin/` — manage Clients (Relying Parties) and Users

## Quick test

```bash
http :8002/.well-known/openid-configuration
http :8002/jwks/
```

Used as the backend for `frontend2` (Flutter app doing OIDC / Authorization
Code + PKCE login via the `openid_client` package).
