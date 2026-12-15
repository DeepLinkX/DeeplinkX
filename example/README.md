# DeeplinkX Example

This example project demonstrates how to use **DeeplinkX** in a Flutter application.

The UI exposes individual app and store actions plus a dedicated **Use Cases** section showing how those actions fit into real Flutter screens.

## Use Cases

- **Update App** — automatic or manual selection from Telegram's verified store listings.
- **About & Support** — social profile links with native and web behavior.
- **Map Selector** — choose a navigation app or let DeeplinkX try them in order. [Watch the selector open NAVER Map’s website](../images/map_selector.gif) when the app is unavailable.
- **Rate & Review** — direct rating links where supported and store-listing alternatives elsewhere.
- **Share & Message** — WhatsApp sharing and Telegram messages.
- **Installed Apps** — installation checks for every supported app and store.
- **Meeting & Community** — Zoom meeting and Slack channel links.
- **Promoted App CTA** — tracked store redirects for a promoted app.
- **Fallback Playground** — compare native-only, web, store-only and store-then-web launches for Telegram, Instagram, Google Maps and Facebook.

To reproduce the [web fallback demo](../images/previews/03_web_fallback.gif) on an iPhone without Facebook, open **Fallback Playground**, choose **Facebook page**, leave **Web** selected and tap **Launch configured action**. Facebook may ask you to sign in. Return to the example to see which route iOS accepted.

Automatic selectors try native apps in priority order and retain provider web or store fallbacks when an app is unavailable. Installation checks require the schemes and package queries included in the example platform projects.

## Running the Example

1. Fetch dependencies:
   ```bash
   flutter pub get
   ```
2. Run the example app on a connected device or simulator:
   ```bash
   flutter run
   ```

The example shows how to configure, launch, validate, and test practical deeplink workflows.
