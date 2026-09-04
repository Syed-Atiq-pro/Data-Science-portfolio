# Nano Habits — Flutter

Nano Habits is a complete Flutter starter for a private, offline-first habit tracker. It supports Android, iOS, and web from one Dart codebase.

## Stack and prerequisites

- **Language/runtime:** Dart 3.3+ and Flutter stable.
- **Package manager/build tool:** Flutter (`flutter pub`).
- **Backend:** Supabase Auth + Postgres with versioned SQL/RLS migrations.
- **Platforms:** Android, iOS, and web. iOS builds require macOS/Xcode; Android builds require Android Studio/SDK.

Install the [Flutter SDK](https://docs.flutter.dev/get-started/install), run `flutter doctor`, then configure a Supabase project with Email, Google, and Apple providers. Copy the environment template; do not place service-role or AI-provider secrets in the application.

```bash
cp .env.example .env
flutter pub get
flutter run                 # selected connected device
flutter run -d chrome       # web
flutter build apk           # Android release
flutter build ios           # iOS archive prerequisites apply
flutter build web           # web release
```

If this checkout does not yet include generated native runners, run `flutter create .` once after `flutter pub get`; Flutter will generate the platform runners from the Dart application.

Pass `SUPABASE_URL` and `SUPABASE_ANON_KEY` via secure build-time configuration (for example `--dart-define`) and apply `supabase/migrations/0001_initial.sql` before enabling sign-in. `nanohabits://` is the deep-link scheme for verification/recovery and OAuth redirects.

## Architecture

- `lib/domain` is the canonical contract for habits, schedules, skips, partial completion, grace days, stable completion IDs, and streak calculation.
- `lib/data/local` is a transactional SQLite source of truth with a deterministic outbox. `lib/data/sync` retries idempotent upserts when connectivity returns, records sync status, and uses `updated_at` as last-write-wins metadata.
- `lib/data/remote` owns the Supabase client. `lib/features/auth` supplies email/password, verified email, reset/recovery, Google, Apple, session persistence, profile, and deletion operations.
- `lib/core` provides the reusable Nano Liquid Glass system: light/dark themes, accessible controls and states. The bottom-navigation flow includes Home, habit creation, goals, insights, profile/settings, notifications, QR sharing, cheers/gamification extension points, and an AI-provider interface.
- `supabase/migrations` isolates every private record with RLS. A share token is resolved only through an expiry/revocation-filtered projection and never exposes completions, ownership, schedules, or credentials.

## Quality checks

```bash
flutter format --set-exit-if-changed .
flutter analyze
flutter test
flutter build web
```

CI runs these checks plus server-rule validation on every push and pull request.
