# App Store listing

- `metadata/tr/`: store texts. The listing is Turkish only: App Store
  Connect has no Azerbaijani localisation, and Turkish is the closest.
  Limits: name and subtitle 30 characters, keywords 100 (comma separated,
  no spaces after commas), promotional text 170, description 4000.
- `metadata/tr/privacy_url.txt` and `support_url.txt` are still missing on
  purpose: add them once the pages are public. Apple requires both before
  a review can be submitted.
- `screenshots/tr/`: 1320×2868 (iPhone 6.9"), the Turkish set made by
  `tools/store_screenshots/compose.py` from the app's real screens in
  Turkish with invented data (one benefit per shot, Espresso on Parla
  Sun). To make them again:
  ```bash
  cd parla_flutter && flutter test test/screens_preview_test.dart --update-goldens --dart-define=PALETTE_PREVIEW=true --dart-define=PREVIEW_LANG=tr --dart-define=PREVIEW_SCALE=3 --dart-define=PREVIEW_DIR=/tmp/store/tr
  ```
  ```bash
  STORE_SCREENS=/tmp/store python3 -I tools/store_screenshots/compose.py tr
  ```
  Then copy `tools/store_screenshots/out/tr/appstore-6.9/0N.png` here as
  `01_routine`, `02_quiz`, `03_check`, `04_sport`, `05_discover`,
  `06_privacy`.
- Wording rules (product decision and EU MDR): no "harmful", no promise to
  treat, diagnose or cure; ingredient information stays neutral. Texts must
  be checked by the lawyer before the first public release.

Upload: Codemagic workflow **iOS → App Store listing**. It changes only the
listing of the version being prepared; submitting for review stays a
manual step in App Store Connect.
