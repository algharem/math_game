# Math Heroes – Remote Resume Handoff

**Date:** 2026-12-03  
**Repo:** `/home/open5g/sgs/SGS_meter/projects/OpenCode_projects/math_game`  
**Branch/HEAD:** `main` @ `2684ed3` (`Make startup seeding testable and cover its launch contract`)  
**Purpose:** Resume fix/validation work on a remote server with full context of what is verified, what is pending, and what must be cleaned up on the test device.

## 1) Current high-level status

### Verified locally (actually executed)
- `flutter analyze` → **No issues found** (11.4s).
- `flutter test` → **All tests passed: 193 tests**.
- `flutter build apk --release` → **EXIT 0** (`build/app/outputs/flutter-apk/app-release.apk`, ~87.3MB). First release build attempt was harness-aborted; retry succeeded.
- `flutter build apk --debug --target-platform android-arm64` → **EXIT 0** for temporary fixtest build (`build/app/outputs/flutter-apk/app-debug.apk`).

### Not verified / not completed
- **Interactive biometric checks** on real device: enable, cancel, lockout, and specific Arabic error messages.
- **Visual/layout check** for `امتحان حسب المواضيع` prompt on device (fixed build).
- **Interactive SAF backup UI round-trip** on device: export/import/restore, `content://` handling, safety backup behavior in real flow.
- **“App sometimes closes unexpectedly”**: unproven/unresolved. No fixtest app crash found in logcat during prior checks; observed crashes were system/other processes.

### Device-validation caveat
Prior on-device automation was unreliable due to focus stealing (notification shade/launcher/other apps) and later screen dozing/lock. Do **not** report any interactive device check as passed unless it is executed and observed with real evidence.

## 2) Critical device cleanup / risk state (check on reconnect)

> **Before doing anything else when SM-G970U is reconnected, verify and clean up this state.**

- **Temporary fixtest package may still be installed:** `com.sgs.kids_math_heros.fixtest`.
  - It was installed during the last session and **not** confirmed uninstalled before the screen-doze interruption.
- **Original app must remain untouched:** `com.sgs.kids_math_heros`.
  - Last known good read-only snapshot: `versionName=1.0.0`, `versionCode=1`, signature `26caf72c`, `firstInstallTime=2026-11-22 17:01:40`, `lastUpdateTime=2026-11-22 17:01:40`.
  - Do not uninstall/replace/clear data of original package.
- **Device screen timeout was changed** during troubleshooting:
  - Original value recorded locally: `/tmp/opencode/screen_timeout_original.txt` contains `600000`.
  - Device was set to `2147483647` to keep it awake. **Restore it after validation/cleanup**.
- **Possible temp files on device:** `/sdcard/ui.xml`, `/sdcard/shot.png`.
- **Possible temp files on host:** `/tmp/opencode/math_game_fixtest.apk`, `/tmp/opencode/ui.xml`, `/tmp/opencode/shot.png`, `/tmp/opencode/fixtest_nav.sh`, `/tmp/opencode/fixtest_fast.sh`, `/tmp/opencode/screen_timeout_original.txt`.

### Cleanup commands (after reconnect, verify device serial)

```bash
adb devices -l
# Use the correct serial/transport for SM-G970U.

# 1) Verify packages
adb -s <SERIAL> shell pm list packages | grep -E 'com\.sgs\.kids_math_heros(\.fixtest)?$'

# 2) Uninstall fixtest only
adb -s <SERIAL> uninstall com.sgs.kids_math_heros.fixtest

# 3) Restore screen timeout (if file exists)
adb -s <SERIAL> shell settings put system screen_off_timeout "$(cat /tmp/opencode/screen_timeout_original.txt)"

# 4) Remove temp files
adb -s <SERIAL> shell rm -f /sdcard/ui.xml /sdcard/shot.png
rm -f /tmp/opencode/math_game_fixtest.apk /tmp/opencode/ui.xml /tmp/opencode/shot.png \
      /tmp/opencode/fixtest_nav.sh /tmp/opencode/fixtest_fast.sh

# 5) Verify original app unchanged
adb -s <SERIAL> shell dumpsys package com.sgs.kids_math_heros | \
  grep -E 'versionName|versionCode|firstInstallTime|lastUpdateTime|signatures=' | head -10
```

## 3) Repo state / worktree notes

- `git status` shows **existing staged/untracked user work** unrelated to this handoff; **do not overwrite or clean it**.
- `android/app/build.gradle` currently has correct app id: `com.sgs.kids_math_heros` (no fixtest patch left in repo).
- There are local docs/scripts/curriculum/question-bank/test changes in the worktree; inspect before committing/pushing.
- Push state of `2684ed3` was not verified in this session.

## 4) Environment / toolchain (verified)

- Flutter `3.27.1` stable, Dart `3.6.0`, DevTools `2.40.2`.
- Java/OpenJDK `17.0.13`.
- Android Gradle Plugin `8.1.0`, Gradle wrapper `8.3-all`, Kotlin `1.8.22` (from `android/settings.gradle` / wrapper).
- Key deps (pubspec): `drift`, `sqlite3`, `sqlite3_flutter_libs`, `shared_preferences`, `local_auth 2.2.1`, `file_picker 11.0.3`.

## 5) What was fixed (code-level, prior commits in history)

Relevant commits already in history:
- `1a7714a` Fix backup export/restore, biometrics, quiz prompt sizing, and release build
- `f896e97` Add SAF backup folder selection with persistent in-app management
- `fdbc89e` Clean up temporary cache files after content URI backup reads
- `00e6720` Enable R8 minify and resource shrinking for release builds
- `7434ef8` Centralize adaptive question prompt sizing and cap prompt height

Key implementation decisions/constraints:
- **Backups:** SAF/user-chosen storage; handle `content://`; filename `math_heroes_backup_YYYYMMDD_HHMMSS.sqlite`; validate before restore; keep pre-restore safety backup.
- **Biometrics:** keep `FlutterFragmentActivity`; `local_auth 2.2.1` requires it. Added `USE_BIOMETRIC`; authenticate before persisting enable; typed `BiometricFailure`/`BiometricOutcome` with Arabic messages.
- **Question font/layout:** centralized adaptive sizing in `QuestionPrompt`; quiz prompt bounded by scroll (`maxHeight: 260` where applicable). Do not blindly clamp `MediaQuery.textScaler`.
- **Release size/build:** R8 minify/resource shrinking enabled; legacy `extract*Annotations` workaround removed.
- **No destructive data actions:** no DB reset, destructive migration, uninstall/replace/clear original install, or deleting backups.

## 6) Files likely relevant for remaining validation/fixes

- `lib/core/services/data_backup_service.dart` – backup validation, SAF/content URI, pre-restore safety copy, pending restore.
- `lib/features/parent/parent_screen.dart` – backup UI (pick/list/migrate/export/import/restore/delete).
- `android/app/src/main/kotlin/com/mathheroes/math_heroes/MainActivity.kt` – `FlutterFragmentActivity`, `math_heroes/saf_backup` MethodChannel.
- `lib/core/services/biometric_service.dart` – biometric outcomes/failures/messages.
- `lib/features/settings/biometric_settings_screen.dart` – enable flow/auth-before-enable.
- `lib/features/login/login_screen.dart` – login, biometric choice, password dialogs.
- `lib/widgets/question_prompt.dart` – adaptive prompt/story font sizing.
- `lib/features/quiz/quiz_screen.dart` – prompt layout usage.
- `lib/features/quiz/topic_exam_setup_screen.dart` – topic exam setup (`امتحان حسب المواضيع`).
- `android/app/proguard-rules.pro`, `android/app/build.gradle`.

## 7) How to run safe temporary fixtest validation (when device is stable)

Use only when you need on-device checks against a signed-original install. **Never touch original package.**

1. **Record original package state** (read-only).
2. **Patch app id temporarily** in `android/app/build.gradle`:  
   `com.sgs.kids_math_heros` -> `com.sgs.kids_math_heros.fixtest`
3. Build debug APK:
   ```bash
   flutter build apk --debug --target-platform android-arm64
   ```
4. Copy APK to temp, then **immediately revert** `build.gradle` and confirm `git diff -- android/app/build.gradle` is empty.
5. Install fixtest: `adb -s <SERIAL> install -r /tmp/opencode/math_game_fixtest.apk`
6. Run checks; capture evidence (screenshots/logs/UI dumps) only for claims actually observed.
7. Cleanup: uninstall fixtest, remove temp APK/files, restore any changed device settings, verify original unchanged.

### Known device/UI automation pitfalls
- Notification shade can steal focus; verify `mCurrentFocus` before taps.
- Bottom-edge swipes can trigger gesture navigation; swipe mid-screen.
- Screen may doze/lock; adb cannot unlock PIN/pattern. Ask user to unlock or use a safe temporary timeout setting and restore it.
- Prefer semantic UI dump/labels and keyboard submit (`keyevent 66`) over brittle coordinates.
- Parent login: use parent login card (not username dialog). Dev parent password is `123456` in seeded/dev flow; confirm on-device behavior before reporting.

## 8) Pending validation checklist

- [ ] Biometric enable flow works; auth happens before enabling.
- [ ] Biometric cancel/lockout/unavailable show correct **specific Arabic** messages.
- [ ] `امتحان حسب المواضيع` prompt layout is not oversized/clipped/regressed; RTL OK.
- [ ] SAF export creates/selects backup in user-chosen location; survives uninstall scenario as designed.
- [ ] SAF import/restore round-trip works with `content://`; invalid backup rejected; pre-restore safety backup created.
- [ ] Legacy private backup migration path behaves correctly (if present).
- [ ] No regression in normal quiz/exam flows, login, or parent/student data.
- [ ] Investigate intermittent "app closes unexpectedly" only with reproducible evidence/logs.

## 9) Suggested next remote-session start

```bash
cd /home/open5g/sgs/SGS_meter/projects/OpenCode_projects/math_game
git status --short
git log --oneline -5
flutter analyze
flutter test
adb devices -l   # after connecting device
```

Then perform **device cleanup check** from section 2 before any new fixtest install. Report only executed results with command output/evidence.

## 10) Remote server task queue (ordered)

1. **Repo sanity**
   - Confirm `HEAD` and worktree; do not reset, clean, or overwrite staged/untracked user work.
   - Confirm `android/app/build.gradle` still uses `com.sgs.kids_math_heros`.
2. **Local quality gate**
   - `flutter pub get`
   - `flutter analyze`
   - `flutter test`
   - `flutter build apk --release`
   - Record actual command output; do not claim success from memory.
3. **Device reconnect / cleanup first**
   - Connect SM-G970U; verify serial/transport.
   - Check for `com.sgs.kids_math_heros.fixtest`; uninstall **only** fixtest if present.
   - Restore screen timeout to `600000` if it is still `2147483647`.
   - Remove `/sdcard/ui.xml`, `/sdcard/shot.png`, and stale host temp APK/scripts.
   - Verify original `com.sgs.kids_math_heros` signature/timestamps are unchanged.
4. **Only if the screen is awake/unlocked and focus is stable**
   - Build temporary fixtest APK, revert `build.gradle` immediately, install fixtest.
   - Student `student1` / `111111` → Settings → Biometric: verify enable, cancel, and Arabic failure messages.
   - Student home → `امتحان حسب المواضيع`: verify prompt font/layout and RTL.
   - Parent `123456` → Management → Backup: verify SAF export/import/restore, `content://`, validation, and pre-restore safety backup.
   - Capture screenshots/logcat/UI dumps for every claimed result.
5. **Cleanup again**
   - Uninstall fixtest, remove temp artifacts, restore device settings, verify original app unchanged.
6. **Close out**
   - Update this handoff with real evidence and check off section 8 items only when executed.
   - Commit local doc/evidence changes; **do not push** unless explicitly asked.
   - If the device cannot be cleaned or kept awake, stop and report the exact blocker instead of fabricating results.