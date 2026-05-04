# Mock App

A production-grade Flutter application built on **Clean Architecture**, fully
backed by mocks. The auth, profile and settings features each ship with their
own three-layer slice (domain → data → presentation) so swapping the mocks for
real services is a one-line change in the DI module — nothing else moves.

---

## Running

```bash
flutter pub get
flutter gen-l10n               # regenerate ARB-driven localizations
dart run build_runner build    # freezed for BLoC events/states
flutter run
```

### Verifying the build

```bash
dart analyze                   # passes with zero issues
dart format --set-exit-if-changed .
flutter test                   # 16 sample tests across all layers
```

### Smoke checklist

- Sign in with **any** well-formed email + password ≥ 6 chars (e.g.
  `you@example.com` / `hunter22`).
- Sign in with `error@test.com` to exercise the **invalid credentials** error
  path.
- Mocks have a **10 % built-in failure rate** (`AppConstants.mockFailureRate`)
  to keep error UI visible during development. Set it to `0` to disable.
- Pull-to-refresh on the Main tab; observe the request go through the same
  failure window.
- Switch theme & language under Settings → both persist across restart.
- Logout clears stored tokens and returns to Sign in.

---

## Architecture

### Layering — strict & enforceable

```
presentation  ── BLoC / Cubit, widgets
        │  depends on
        ▼
   domain     ── pure Dart entities, repository interfaces, use cases
        ▲
        │  is implemented by
data          ── models (extend entities), datasources, repository impls
```

- **Domain has zero Flutter / 3rd-party imports.** Verified by:
  ```bash
  grep -rE "package:(flutter|dio|shared_preferences|...)" lib/features/*/domain
  # → no output
  ```
- **Repositories return `Either<Failure, T>`** (`dartz`). Exceptions never
  cross layer boundaries; data-layer code translates them to `Failure`s once,
  in `XxxRepositoryImpl`.
- **Use cases are single-purpose** (`SignInWithEmail`, `GetProfile`, …) with
  one `call()` method. BLoCs depend on use cases, never on repositories.
- **Models live in `data/models/`**, extend domain entities, and own
  `fromJson` / `toJson`. JSON never appears in domain or presentation.

### Folder layout

```
lib/
├── core/
│   ├── constants/    storage keys, mock-tuning constants
│   ├── di/           hand-rolled GetIt registration (one place to swap mocks)
│   ├── errors/       Failure hierarchy + Exception types
│   ├── localization/
│   ├── network/      Dio client (wired but unused while mocked) + NetworkInfo
│   ├── router/       GoRouter with AuthBloc-driven guards
│   ├── storage/      SecureStorage + Preferences (owned interfaces)
│   ├── theme/        AppTheme, AppColors, AppTypography
│   ├── usecases/     UseCase<R, P> + NoParams base
│   ├── utils/        Validators, Formatters, MockLatency
│   └── widgets/      AppButton, AppTextField, SectionHeader, EmptyState,
│                     ErrorView, SkeletonBlock / SkeletonGroup
├── features/
│   ├── auth/         email + Google + Apple, mocked, with refresh & restore
│   ├── home/         shell only — bottom nav / adaptive rail
│   ├── profile/      user header + business list, skeletons, refresh
│   └── settings/     theme + locale cubits, persisted; logout w/ confirm
├── l10n/             ARB sources + generated AppLocalizations
├── app.dart
└── main.dart
```

### State management

- `flutter_bloc` for any flow with multiple states (auth, profile).
- `Cubit` for trivial single-value state (theme, locale).
- States/events are sealed unions via `freezed` so the compiler enforces
  exhaustiveness in `switch` expressions.
- BLoCs are listened to from widgets via `BlocBuilder` / `BlocConsumer`; side
  effects (snackbars, navigation) live in `BlocListener`, never inside
  `build`.

### Dependency injection

`lib/core/di/injection.dart` wires everything by hand. The decision *not* to
use `injectable` is deliberate — the registration list is small enough that
explicit code reads better than annotations + codegen, and it makes "swap a
mock for a real impl" obvious:

```dart
// today
getIt.registerLazySingleton<AuthRemoteDataSource>(MockAuthRemoteDataSource.new);

// tomorrow — when the API is real
getIt.registerLazySingleton<AuthRemoteDataSource>(
  () => RestAuthRemoteDataSource(getIt<DioClient>().dio),
);
```

### Routing & guards

`buildAppRouter` listens to `AuthBloc.stream` via a `ChangeNotifier` bridge.
The `redirect` callback maps the current `AuthState` to a destination:

| State                   | Redirect target                          |
| ----------------------- | ---------------------------------------- |
| `AuthInitial` / `Restoring` | `/` (splash)                          |
| `Authenticated`         | `/home` (if currently on auth/splash)    |
| `Unauthenticated` / `Authenticating` | `/sign-in`                  |

A `SessionExpired` failure surfaces as `Unauthenticated(errorKind: sessionExpired)`,
clearing the cached token and redirecting back through the same path.

---

## Mocks

- All datasources implement an interface; `MockXxxRemoteDataSource` is the
  current binding.
- Latency: 600 – 1400 ms via `MockLatency.simulate`.
- Failure rate: `AppConstants.mockFailureRate` (default 10 %).
- Realistic data — business names like *Khorezm Textile Co.*, *Tashkent
  Coffee Roasters*, *Silk Road Logistics LLC*. No `lorem ipsum`, no `Business 1`.

## Design language

Editorial / Swiss with a brutalist-lite edge:

- Off-white / off-black surfaces, never pure `#FFF` / `#000`.
- Single warm accent (`#C2410C` light, `#FB923C` dark).
- IBM Plex Serif for display, Inter for body, JetBrains Mono for numerics so
  revenue and employee figures align in dense rows.
- Hairline 1 px dividers, square 4 px corners — no glassmorphism, no
  gradients, no floating pills, no emoji UI.
- Skeletons mirror the real layout's geometry so nothing shifts when data
  arrives.

Dark mode shifts ink, paper, accent, and reduces contrast — it is not the
light theme with inverted colours.

## Testing

Sample tests provided as templates per feature per layer:

| File                                                     | Layer              |
| -------------------------------------------------------- | ------------------ |
| `test/features/auth/domain/sign_in_with_email_test.dart` | domain (use case)  |
| `test/features/auth/data/auth_repository_impl_test.dart` | data (repository)  |
| `test/features/auth/presentation/auth_bloc_test.dart`    | presentation (bloc) |
| `test/features/auth/presentation/sign_in_page_test.dart` | presentation (widget) |
| `test/features/profile/profile_bloc_test.dart`           | presentation (bloc) |
| `test/features/settings/settings_repository_test.dart`   | data (repository)  |

Full coverage is intentionally out of scope — these prove the architecture is
testable; everything in the codebase follows the same shape and can be tested
the same way.

## Notable deliberate decisions

1. **Hand-rolled JSON, hand-rolled DI.** `freezed` is great for sealed unions
   in BLoC events/states; pulling in `freezed` *and* `json_serializable` *and*
   `injectable` for ten data classes is overkill. The schemas are the source
   of truth — a generator would just hide them behind annotations.
2. **`AuthSession` is one entity, not two.** Sign-in and refresh always
   produce a `(user, token)` pair; splitting them at the domain boundary
   would force every caller to recombine.
3. **`ProfileSnapshot` bundles user + businesses.** The mock fetches them
   together; splitting into two requests today would be premature, and the
   bloc would have to coordinate two loading states for no user-visible win.
4. **BLoC failure → `errorKind` enum, not raw message.** The bloc keeps the
   `Failure` type out of presentation; the page maps `errorKind` to
   localised strings.
5. **Mocks are deterministic where it matters, random where it helps.** The
   `error@test.com` address always fails; everything else has the random
   failure rate baked in. This makes the demo predictable without making it
   boring.

## Swapping mocks for a real backend

For each feature:

1. Create `RestXxxRemoteDataSource implements XxxRemoteDataSource` using the
   already-wired `DioClient`.
2. In `lib/core/di/injection.dart`, change the binding line:
   ```dart
   getIt.registerLazySingleton<XxxRemoteDataSource>(
     () => RestXxxRemoteDataSource(getIt<DioClient>().dio),
   );
   ```
3. Done. Repositories, use cases, blocs, and UI do not change.
