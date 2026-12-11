# Notice 101

A single-screen Flutter notice board app for students. Unread notices stand out clearly, tapping a notice expands it in place and marks it read right away, and any failed save rolls back with a retry snackbar.

## How to Run

Make sure you have Flutter (`3.44.x` / Dart `3.12.x`) installed.

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

### Useful Checks & Release Build

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
flutter build apk --release
```

The release APK is generated at `build/app/outputs/flutter-apk/app-release.apk`.

### Testing Error, Rollback, Language & Theme

To keep the top bar clean like the wireframes, there is no extra menu icon in the header. **Long-press the `Notices` title** at the top-left to open a bottom sheet with:

- **Fail next load once** — triggers a one-time `503` on the next fetch/pull-to-refresh so you can verify the error state and **Retry** button.
- **Fail next save once** — triggers a one-time `500` on the next read or **Mark all read** call so you can verify optimistic rollback and the `Couldn't mark as read` / `RETRY` snackbar.
- **Language switch** — toggles between English (`en`) and Bangla (`bn`).
- **Theme switch** — toggles between Light and Dark mode.

## Project Structure

Each feature follows `features/<name>/{data,domain,presentation}`. Files under `presentation/` only import from `domain/` and `core/`, never from `data/`.

```text
lib/
├── main.dart
├── app.dart
├── core/
│   ├── debug/debug_failure_controller.dart
│   ├── di/repository_overrides.dart
│   ├── error/app_failure.dart
│   ├── l10n/locale_keys.dart
│   ├── network/
│   │   ├── dio_client.dart
│   │   └── mock_notices_adapter.dart
│   ├── router/app_router.dart
│   ├── storage/local_storage_service.dart
│   ├── theme/
│   │   ├── app_colors.dart
│   │   ├── app_spacing.dart
│   │   ├── app_theme.dart
│   │   └── theme_mode_controller.dart
│   └── widgets/skeleton_box.dart
└── features/
    └── notices/
        ├── data/
        │   ├── datasources/
        │   │   ├── notices_local_data_source.dart
        │   │   └── notices_remote_data_source.dart
        │   ├── models/notice_dto.dart
        │   └── repositories/notices_repository_impl.dart
        ├── domain/
        │   ├── entities/notice.dart
        │   └── repositories/notices_repository.dart
        └── presentation/
            ├── providers/notices_notifier.dart
            ├── screens/notices_screen.dart
            └── widgets/
                ├── notice_card.dart
                ├── notice_filter_bar.dart
                ├── notices_controls_sheet.dart
                ├── notices_empty_view.dart
                ├── notices_error_view.dart
                ├── notices_feedback_snackbar.dart
                ├── notices_header.dart
                ├── notices_list_view.dart
                └── notices_skeleton_list.dart
```

## Mock API & Persistence

Data comes from [assets/mock/notices.json](assets/mock/notices.json) (12 notices in English and Bangla) served through `MockNoticesHttpAdapter` (`Dio` `HttpClientAdapter`).

| Endpoint | Response | Notes |
| --- | --- | --- |
| `GET /notices` | `200 { server_time, notices }` | 5-second delay so the loading skeleton is visible |
| `GET /notices?filter=unread` | `200 { server_time, notices }` | Returns notices with `is_read: false` |
| `POST /notices/{id}/read` | `200 { id, is_read: true }` | Marks one notice read in memory |
| `POST /notices/read-all` | `200 { updated }` | Marks all unread notices read in memory |

Read flags stay in memory inside `MockNoticesHttpAdapter` during the session and are written to `SharedPreferences` (`LocalStorageService`) after a successful save so read state survives an app restart.

## Key Decisions

1. **Dio `HttpClientAdapter` instead of a plain fake repository:** Using `MockNoticesHttpAdapter` lets `Dio`, `NoticesRemoteDataSource`, and `DioException` -> `AppFailure` error mapping run through the real client path without a backend or API keys.
2. **No auto-retry on `NoticesNotifier`:** Riverpod 3 retries failed async providers automatically by default. Disabling auto-retry via `@Riverpod(retry: _noAutoRetry)` ensures a failed fetch shows the Error screen right away and does not silently consume the one-shot debug switch.
3. **Keeping an opened notice visible in `Unread`:** Tapping an unread notice marks it read and updates the unread badge immediately, while keeping that single expanded card visible (`n.id == expandedNoticeId`) until collapsed or switched away so the user can finish reading it.
4. **Long-press controls instead of a header menu icon:** Keeping the debug toggles, language switch, and theme switch on a long-press of `"Notices"` preserves the exact header layout from the wireframes.
5. **Non-color unread indicators:** Unread items use bold text, a higher-contrast border, a tinted icon box, and a `"New"` label; read items drop to `0.48` opacity.
6. **Provider overrides in `core/di/repository_overrides.dart`:** `NoticesScreen` and `NoticesNotifier` depend only on the abstract `NoticesRepository` in `domain/`, keeping `data/` isolated.

## What Was Cut

- **Optional bonus items:** Left out the `General` filter chip, swipe-to-toggle with undo, and attachment link chips so the screen stays focused on the core spec and wireframes.
- **No external network or URL launcher:** Everything runs offline against the local JSON mock.

## What I Would Do With More Time

- Add golden tests for Light/Dark modes and English/Bangla layouts across all states.
- Add `server_time` / `updated_at` merge logic if connecting to a real API.
- Add an animated exit transition when an opened card collapses under the `Unread` filter.

## AI Usage Log

Prompts used across the build are recorded in order in [docs/AI_PROMPTS.md](docs/AI_PROMPTS.md).

## Screenshots & Recording

Device screenshots and the 30-second screen recording belong in [`docs/screenshots/`](docs/screenshots/).
