# HUM LIVE — Android starter project

This is a mobile-first Flutter starter project for HUM LIVE.

## Included in this starter
- Discover, Live, Wallet and Profile navigation
- Multi-guest room capacity selector: 4 or 6 people total, including the host
- PK Battles are not included
- GitHub Actions workflow to build a debug APK

## Build the APK from your Android phone using GitHub
1. Create a new GitHub repository, for example `hum-live`.
2. Upload the contents of this folder to the repository root (not the outer ZIP folder).
3. Open the repository's **Actions** tab.
4. Select **Build HUM LIVE Android APK**.
5. Tap **Run workflow** if it has not started automatically.
6. When the run succeeds, open it and download the `hum-live-debug-apk` artifact.
7. Extract the downloaded artifact ZIP on your phone and install the APK. You may need to allow installs from your browser or file manager.

## Important: what is not production-connected yet
This is a starter app and visual/interaction prototype, not a complete commercial streaming service.
Real multi-person live video/audio, authentication, chat, gifts, coin ledger, VIP purchases, moderation, admin tools, and withdrawals still require secure backend implementation and provider credentials.
- Live video requires a streaming provider SDK and server-issued room tokens.
- Firebase requires a Firebase project and Android app configuration.
- EasyPaisa, JazzCash and bank payouts require merchant/provider approval and supported APIs.
- Real-money coin and gift balances must be validated server-side; do not trust balances stored only on a phone.

Do not collect real payments or promise real withdrawals until these integrations and compliance checks are complete.
