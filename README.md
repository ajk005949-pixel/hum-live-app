# HUM LIVE — Android App Source Project

HUM LIVE is an Android-first Flutter live-streaming app starter. It includes a branded mobile UI prototype and a Firebase backend starter in one project folder.

## App screens included
- Welcome and sign-in/sign-up preview
- Home and live discovery with search, categories and follow filters
- Demo live room with local chat and likes
- Go Live screen
- Free voice/video call screens (provider integration still required)
- Profile, VIP membership and wallet screens
- Admin dashboard UI preview

**Product decisions:** PK Battles are excluded. Voice and video calls are intended to remain free for all users.

## Prepare Android project
Requirements: Flutter stable, Android Studio, Android SDK and a JDK supported by the installed Android Gradle Plugin.

From this folder run:

```bash
bash scripts/prepare_android.sh
flutter run
```

To run static checks and create a debug APK:

```bash
bash scripts/build_debug_apk.sh
```

APK output (after a successful build): `build/app/outputs/flutter-apk/app-debug.apk`.

## Firebase backend starter
Read `docs/FIREBASE_SETUP_UR.md`. The `firebase/` directory contains Firestore rules, indexes and callable Cloud Functions for starter gift-transfer and withdrawal-request flows.

The Firebase configuration must be created for your own Firebase project. This archive does not contain `google-services.json`, generated `firebase_options.dart`, service-account credentials or private provider keys.

## Important — current completion status
This archive is a consolidated **development starter**, not a finished production service and not a prebuilt APK. The app currently runs in preview/demo mode. The following still require real provider/account setup, implementation and testing:

1. Firebase Authentication and real account/session handling.
2. Firestore-backed profiles, follows, live room discovery, chat, likes and presence.
3. Live video broadcast/playback provider and server-issued room tokens.
4. Free voice/video call provider, signaling, permissions and call lifecycle.
5. Google Play Billing / approved coin purchase flow and server-side purchase verification.
6. VIP entitlement and renewal handling.
7. Admin APIs with Firebase custom-claim authorization, audit logs and moderation workflows. The included admin dashboard is UI preview only.
8. KYC, fraud prevention, withdrawal approval and actual payout-provider integration.
9. Push notifications, privacy/terms, content moderation, emulator/device QA and production security review.

Do not accept real payments or pay out real earnings using the starter code as-is. Wallet balances must remain server-owned. Never put service-account keys or provider secrets in the Android app.
