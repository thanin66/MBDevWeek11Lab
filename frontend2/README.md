# frontend2 — Flutter Web client for backend2 (OpenID Connect)

A minimal Flutter Web app that authenticates against `backend2`
(django-oidc-provider) using the Authorization Code Flow + PKCE, via the
`openid_client` package — following the Week 12 lab.

## Setup

```bash
flutter pub get
flutter run -d chrome --web-port 50000
```

The `--web-port 50000` is required: it must exactly match the
`redirect_uris` registered on the OIDC client in `backend2`.

## Before running

1. Start backend2:
   ```bash
   cd ../backend2
   python manage.py runserver 0.0.0.0:8002
   ```
2. Run `backend2/seed.py` (see its README) to create the `flutter-web-app`
   OIDC client and the `student01 / test1234` end user.
3. Copy the printed `client_id` into `lib/main.dart` (`clientId` constant),
   replacing `REPLACE_WITH_CLIENT_ID_FROM_BACKEND2`.

## Flow

1. Tap **Sign in with OIDC** → redirects to Django's `/authorize/` page.
2. Log in as `student01 / test1234` and accept consent.
3. Django redirects back to `http://localhost:50000?code=...`.
4. `openid_client` exchanges the code (+ PKCE verifier) for tokens and
   calls `/userinfo/` to show the signed-in user's name and email.

## Success checklist (from the lab)

- [ ] Can log in through Django's login page
- [ ] Returns to the Flutter app showing the user's name/email
- [ ] The `id_token` (printable via `credential.idToken`) decodes on
      [jwt.io](https://jwt.io) with `alg: RS256` and the expected claims
