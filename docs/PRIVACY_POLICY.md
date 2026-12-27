# Privacy Policy — Repo Download Notifier

**Last updated:** 18 December 2026  
**Developer:** David Baker (DBAK91)  
**Contact:** contact@dbak91.co.uk  
**Source Code:** https://github.com/dbak91/RepoDownloadNotifier  

Repo Download Notifier is a free Android utility for monitoring public GitHub release download counts and new releases.

## 1. Data Collection & Developer Access
* **The developer does not collect, receive, store, or sell any personal data.**
* **No accounts, analytics, crash reporting servers, or advertising SDKs** are included.

## 2. Local Storage & Network Requests
* **Local storage:** Your configured GitHub repository owner/repo names, check intervals, notification preferences, and baseline download counts are stored **only locally on your device**.
* **Optional CSV logging:** If you enable interval logging, CSV records are written only to the local file you choose via Android's system file picker.
* **GitHub API requests:** The app makes direct HTTPS requests (`api.github.com`) solely for the public GitHub repositories you configure. Those requests do not include user credentials or personal identifiers from the app.

## 3. Permissions
* `INTERNET`: fetch release metadata and asset download counts from `api.github.com`.
* `POST_NOTIFICATIONS`: display download count and new release notifications on Android 13+.
* `RECEIVE_BOOT_COMPLETED`: restore your enabled WorkManager schedules after device reboot when enabled in settings.

## 4. Data Deletion
* Delete individual repositories inside the app or uninstall Repo Download Notifier to remove all locally stored configuration and baselines.

## 5. Contact
Questions about this policy can be sent to **contact@dbak91.co.uk**.
