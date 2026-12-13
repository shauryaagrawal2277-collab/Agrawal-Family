# Agrawal Family PWA — Install and publishing guide

This project now includes a Progressive Web App manifest, service worker, app icons, and iOS home-screen metadata. Existing website pages, styling, JavaScript, Supabase configuration, and database setup have not intentionally been redesigned or changed.

## Publish

1. Upload/commit the complete contents of this project folder to the same HTTPS website location you currently use (for example, the root of your GitHub Pages repository).
2. Keep `index.html`, `manifest.webmanifest`, and `sw.js` together at the website root. Keep the `icons` folder alongside them.
3. Do not remove or replace your existing `supabase-config.js` values.
4. Open the website over HTTPS once after publishing. Service workers do not work on ordinary HTTP hosting (except localhost).

## Install on Android

1. Open the published website in Chrome.
2. Open the browser menu and choose **Install app** or **Add to Home screen**.
3. Confirm installation. The app opens in its own app window.

## Install on iPhone

1. Open the published website in Safari.
2. Tap **Share** → **Add to Home Screen**.
3. Confirm **Add**. Launch it from the new home-screen icon.

An iPhone does not install an Android APK. PWA installation on iPhone uses Safari's Add to Home Screen feature.

## Offline behavior and important limits

- The service worker caches the main app shell and same-origin static resources so the shell can open when offline after a successful first visit.
- Google Fonts and the Supabase JavaScript CDN are external resources and may not be available offline unless previously cached by the browser.
- Supabase authentication, database reads/writes, photo uploads, and remotely stored music require an internet connection. The service worker deliberately does not cache cross-origin Supabase/API traffic or private data.
- The first visit must be online so the service worker can install and cache the app shell.
- When you publish updates, the service worker refreshes cached same-origin resources. If a user sees an older page, close and reopen the installed app or refresh it while online.

## Hosting requirement

The PWA must be served from HTTPS. Opening `index.html` directly as a local file will not enable PWA installation.
