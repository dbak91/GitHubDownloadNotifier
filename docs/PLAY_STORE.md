# Google Play Store Deployment Pack — Repo Download Notifier

## 1. App Identity & Build
* **Package ID:** `uk.co.dbak91.repodownloadnotifier` *(updated from `com.companyname.RepoDownloadNotifier`)*
* **Version:** `5.2` (`ApplicationVersion = 7`)
* **Target SDK:** Android 16 (API 36) / Min SDK: Android 7.0 (API 24)
* **Publish command:**
  ```powershell
  dotnet publish RepoDownloadNotifier\RepoDownloadNotifier.csproj -c Release -p:PublishProfile=PlayStoreProfile
  ```
* **Output `.aab`:** `RepoDownloadNotifier\bin\Release\net10.0-android36.0\publish\playstore\uk.co.dbak91.repodownloadnotifier-Signed.aab`
* **Signing verification:**
  ```powershell
  jarsigner -verify -verbose -certs RepoDownloadNotifier\bin\Release\net10.0-android36.0\publish\playstore\uk.co.dbak91.repodownloadnotifier-Signed.aab
  ```

---

## 2. Main Store Listing (Copy-Paste Ready)

* **App name (max 30 chars):** `Repo Download Notifier` *(22 chars)*
* **Short description (max 80 chars):**
  `Track release download counts & new releases for public GitHub repositories.` *(76 chars)*
* **Full description:**
  ```text
  Repo Download Notifier monitors public GitHub repository release-asset download counts and new release tags in the background, alerting you automatically on your own schedule.

  Built for open-source maintainers and indie developers who want a clean, private dashboard without logging in or granting GitHub OAuth tokens.

  KEY FEATURES
  • Track multiple GitHub repositories independently from one dashboard.
  • Release-asset download watcher: sum downloads across All Releases (up to latest 100) or Latest Only, with independent comparison baselines.
  • New release watcher: get notified when a repository publishes a new latest release tag.
  • Flexible schedules: 15 min, 30 min, 1 hr, 12 hr, daily, or custom intervals (with target local run-at times for daily/multi-day checks).
  • Smart notification modes: alert only when downloads increase, or after every scheduled check.
  • Optional CSV interval logging: append customisable check history and deltas to a local CSV file you choose.
  • Instant Test Now checks and optional reboot persistence.
  • No GitHub login required, no ads, and no third-party tracking.
  ```
* **App category:** `Tools`
* **Tags:** `Tools`, `Developer Tools`, `Productivity`
* **Contact email:** `contact@dbak91.co.uk`
* **Website:** `https://dbak91.co.uk`
* **Privacy Policy:** Host `docs/PRIVACY_POLICY.md` at e.g. `https://dbak91.co.uk/privacy/repo-download-notifier`.

---

## 3. Play Console Questionnaire Answers
* **Free / Ads:** Free / No ads
* **App access:** All functionality works without login (uses unauthenticated public GitHub API requests; test with e.g. `dbak91` / `CustomSoundboard`).
* **Target audience:** `13–15, 16–17, 18+`
* **Content rating (IARC):** `PEGI 3 / Everyone`
* **Data Safety:**
  * Does your app collect or share any user data? **No**
  * *(Configured repo names live locally on-device; only direct unauthenticated HTTPS GET calls to `api.github.com` are made.)*

---

## 4. Store Graphics Checklist
* **App icon:** `512 × 512` PNG
* **Feature graphic:** `1024 × 500` PNG/JPEG
* **Screenshots:** At least 2 phone screenshots (`screen5.png` and `screen4.png` already exist in the repo root—verify resolution meets Play Console minimum 320px/16:9 or 9:16 requirements, or re-capture clean 1080px PNGs).
