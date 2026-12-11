# AI Usage Log

Prompts used one by one while building Notice 101.

---

## 1. Folder Structure
> "Look at `Assessment Brief.pdf` and create the folder structure first, following every requirement exactly."

Created `lib/features/notices/{data,domain,presentation}`, `lib/core/{debug,di,error,l10n,network,router,storage,theme,widgets}`, `assets/{mock,translations}`, `docs/screenshots`, and `test/features/notices/`.

---

## 2. Core Implementation & UI
> "Now that the folder structure is ready, implement the UI and functionality following the requirements, exact colors, and stack."

Added `flutter_riverpod`, `riverpod_annotation`, `go_router`, `dio`, `freezed`, `easy_localization`, and `shared_preferences`; wrote the 12-notice English/Bangla JSON, `MockNoticesHttpAdapter`, `LocalStorageService`, `NoticesRepositoryImpl`, `NoticesNotifier`, and single-screen UI with Loading, Empty, Error, and rollback states.

---

## 3. Match Reference Wireframes
> "Follow these two reference screen images and match the UI down to every pixel without layout mismatches."

Adjusted the light background to `#FFFFFF`, hid `Mark all read` and filter chips during `Loading`/`Empty`/`Error`, switched loading placeholders to 5 borderless skeleton rows, centered 2-line empty/error messages, used a pill-shaped `Retry` button, and styled the dark `#0F2530` snackbar with amber `RETRY`.

---

## 4. Requirements vs Extras Check
> "List what was in my requirements vs what extra UI you added (such as the three-dot menu) with exact code proof."

Checked every UI element against `Assessment Brief.pdf` and the wireframes, noting the three-dot header menu, `General` chip, saving spinner, swipe-to-toggle, and attachment chip.

---

## 5. Remove Extra UI Additions
> "Remove the extra additions and keep the app strictly matching my wireframes and requirements."

Removed the three-dot menu, `General` chip, saving spinner, swipe `Dismissible`, and attachment chip. Moved the debug failure switches, language toggle, and theme toggle to a long-press sheet on the `Notices` title.

---

## 6. Typography, Colors, Borders & Icons
> "Refine font sizes, font colors, borders, and icon sizes to match the images using the suggested palette (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`)."

Updated header, title, metadata, and `New` font sizes/colors, chip and card border contrast, `46x46` / `24px` card icons, and `92x92` state circles.

---

## 7. Clean Comments & Split `NoticesScreen`
> "Remove excessive comments and extract helper methods/sub-widgets from `NoticesScreen` into `presentation/widgets/` for maintainability."

Removed redundant comments and moved `NoticesHeader`, `NoticesListView`, `NoticesControlsSheet`, and `showNoticeFeedbackSnackbar` into `lib/features/notices/presentation/widgets/`.

---

## 8. Code Cleanup & Deduplication
> "Check the codebase so it reads cleanly like human-written Flutter code without boilerplate duplication or dead code."

Merged duplicate light/dark theme setup in `AppTheme`, trimmed duplicate color fields in `AppThemeColors`, removed unused `markAsUnread` and `clearReadOverrides` methods, split request handlers in `MockNoticesHttpAdapter`, and simplified collection copies in `NoticesNotifier`.

---

## 9. Final Comment Check
> "Verify and remove any remaining unnecessary comments across the project."

Verified zero comments in handwritten files under `lib/` and `test/`, and removed default template comments from `pubspec.yaml`.

---

## 10. Documentation & Handover
> "Prepare a clean README with how to run, key decisions, cuts, future work, AI prompt log, git commits, and release APK without buzzwords."

Updated `README.md` and `docs/AI_PROMPTS.md`, created clean commits on `main`, verified `dart format`, `flutter analyze`, and `flutter test`, and built `build/app/outputs/flutter-apk/app-release.apk`.
