# Luxio 1.2.2 — App Store release

Bundle ID: `lighting.luxio`. Version: `1.2.2`. Build: `72`.
App Store Connect app: `6828093615`, owned by Emile B.V. (team `FY9967QY8V`).
Submitted on 4 December 2026; Apple reports **Waiting for Review**.
The release is configured for automatic distribution after Apple approval.

## Build and export

```sh
xcodebuild -project Luxio.xcodeproj -scheme Luxio -configuration Release \
  -destination 'generic/platform=iOS' -derivedDataPath .sdk/ReleaseDerivedData \
  -archivePath .sdk/releases/Luxio-1.2.2-72.xcarchive \
  DEVELOPMENT_TEAM=FY9967QY8V -allowProvisioningUpdates archive
xcodebuild -exportArchive -archivePath .sdk/releases/Luxio-1.2.2-72.xcarchive \
  -exportPath .sdk/releases/app-store-1.2.2-72 -exportOptionsPlist release/ExportOptions.plist \
  -allowProvisioningUpdates
```

App Store distribution export may require the existing team API key through
`-authenticationKeyPath`, `-authenticationKeyID` and `-authenticationKeyIssuerID`.
Credentials and private keys are kept only in the ignored `.sdk/app-store-connect/`
directory. Never commit them or print keys or access tokens.

`app-store-api.py` uses the configured local team key for App Store Connect API
requests. For example:

```sh
python3 release/app-store-api.py GET '/v1/apps?filter[bundleId]=lighting.luxio'
```

## Submission

`metadata.json`, `release-notes.txt` and `review-notes.txt` describe this release.
The approved iPhone and landscape iPad screenshots are retained, including the
iPad sidebar layout with the same demonstration devices. Raw captures and
captioned PNGs are in `screenshots/ipad-13/`. `PrivacyInfo.xcprivacy` and the
app's encryption declaration are included in the archive. The app requires no
account, purchase or hardware to explore its Simulator.

Upload the signed IPA, wait for a VALID build, attach build 72 to version 1.2.2,
verify metadata and `releaseType=AFTER_APPROVAL`, add the version to a review
submission, and submit that review submission. `app-store-status.json` records
the verified remote state; `build-manifest.json` records the archive and IPA.

Version 1.2.2 adds Memory Usage beneath Firmware, with separate colored categories
for Matter, Wi-Fi, Bluetooth, HTTP API, animations, LEDs, controls and system use.
Firmware 51 adds physical RAM and PSRAM totals, firmware code, static data and
reserved memory. Earlier firmware retains its heap-only or free-memory display.
Firmware 50 or newer also exposes Enable Bluetooth, including confirmation before
disabling the active Bluetooth connection. The Simulator shows sample memory use.

The full protocol/client suite, three memory UI tests and two Bluetooth UI tests
passed. The archive, distribution export, signature and Apple processing passed.
The existing iPhone, iPad and Apple-silicon Mac support remains available.
