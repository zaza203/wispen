# Prepare Wispen for Google Play

## 1. Create an upload key

From the project root, run this locally and choose a strong password when prompted:

```sh
keytool -genkeypair -v -keystore android/app/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias wispen-upload
```

Keep the keystore and both passwords in secure offline storage. Losing the upload key can delay updates; never commit or share it. Google Play App Signing should be enabled so Google holds the app-signing key and this local key is only the upload key.

## 2. Configure local signing

Copy `android/key.properties.example` to `android/key.properties`, then replace its password placeholders with the values used above. The keystore path is relative to the `android/` directory. `key.properties` and `.jks` files are ignored by Git.

## 3. Build the Play App Bundle

```sh
flutter build appbundle --release
```

Upload `build/app/outputs/bundle/release/app-release.aab` to the Play Console internal testing track first.

## 4. Play Console

Use application ID `com.wispen.wispen`. Enable Play App Signing when prompted, upload the AAB, complete store listing, Data safety, content rating, target audience, app access, ads, and privacy policy declarations, then distribute to internal testing before production. New apps and updates must target API 36 or higher from August 31, 2026; confirm the generated AAB target level before submission.

## Release versioning

The current version is `1.0.0+1`. Increase the build number after every upload, for example `1.0.0+2`. The package name must remain unchanged for updates.
