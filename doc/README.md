# DeeplinkX documentation

[Set up your first launch](getting-started.md) to open WhatsApp and handle the result. For a specific integration, search the [provider and action index](apps/README.md) by app name, action or CLI ID.

| I want to… | Read |
| --- | --- |
| Choose app, store or browser behavior | [Launch methods and fallback](guides/launching.md) |
| Open a package-targeted Android activity or query its handler | [Android intents](guides/android-intents.md) |
| Build a picker or launch an internal app | [Selection and custom providers](guides/launching.md#selection-and-custom-providers) |
| Test outcomes or diagnose a missing app | [Testing and troubleshooting](guides/testing.md) |
| Update boolean checks, mocks and provider constructors | [Migrate from 1.x](migration/v2.md) |

The [example app](../example/) includes a provider gallery and runnable use cases. Platform and dependency minimums are listed in the [package README](../README.md#platform-setup-and-minimum-versions).

## Maintaining provider documentation

Use the stable ID in `providerCatalog` when adding a guide, example and visibility declarations. Update the [provider index](apps/README.md) and record device, OS and action separately when testing on hardware. From the plugin checkout, run `dart run tool/sync_hub_catalog.dart /path/to/hub/catalog.json` to check the website projection. Pass `--write` to copy the package’s visibility declarations into that catalog before rebuilding the preview.
