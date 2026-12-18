# wispen

Wispen is an offline-first Flutter personal finance app for Android and iOS. The mobile interface follows the supplied Wispen references: forest green branding, warm neutral surfaces, clear balance summaries, budget progress and a prominent transaction action.

## Run locally

```sh
flutter pub get
dart run build_runner build
flutter run
```

The app creates an encrypted SQLite database on first launch. A random database key is kept in Android Keystore or Apple Keychain through `flutter_secure_storage`. The database uses the SQLCipher build of `sqlite3` configured by the root `hooks` stanza in `pubspec.yaml`.

## Current app flows

- Local profile and preferred currency setup, with no registration requirement.
- Income and expense recording with category, account, date, payment method, notes and transaction currency.
- Transaction history, details and soft deletion.
- Custom income and expense categories with archive and restore.
- Multiple accounts, opening balances and internal transfers that do not change net worth.
- Recurring income and expense schedules. Expected entries affect no totals until the user confirms receipt or payment.
- Recurring-cycle budget definitions, usage summaries and one threshold alert per budget period.
- Savings goals and allocation contributions.
- Account statement reconciliation that records the comparison without silently changing ledger history.
- CSV, Excel and PDF transaction exports through the native share sheet.
- Passphrase-encrypted local backup files and explicit full restore with a pre-restore safety copy.
- Optional passcode and device biometric lock.

## User data

Wispen does not insert example transactions, balances, budgets, goals, transfers, or accounts. Financial records begin empty. Users create their own accounts before recording transactions. The built-in category names are selectable defaults, not sample records.

## Known release gaps

- Recurring schedules currently require the user to confirm each due occurrence; local scheduled reminders are not configured.
- Backup is encrypted local export/import. Google Drive or iCloud backup is not connected.
- Reconciliation compares a statement balance with the ledger and records the variance; it does not import bank statements or create adjustment transactions.
- Exports cover transaction history. Custom report periods and full formatted financial statements remain to be completed.
- Premium UI can query store products when configured, but product IDs and receipt verification are not configured. Purchases do not unlock premium access.
- Android/iOS device QA and release builds have not been completed in this environment.

## Android release signing

Release signing uses a local `android/key.properties` file, which is ignored by Git. Populate it with the release keystore values before building an Android App Bundle. Never commit a production keystore or its passwords.

```properties
storePassword=YOUR_STORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=YOUR_KEY_ALIAS
storeFile=/absolute/path/to/release-key.jks
```

## Release checklist still required

Store signing and identifiers, final launcher art, device QA, local notifications, cloud backup, statement import/reconciliation workflows, custom-period reports, verified premium entitlements, automated financial-engine tests, and Android/iOS release builds remain before a production release. Verify SQLCipher behavior on real Android and iOS devices before distribution.
