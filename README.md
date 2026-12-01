# @capgo/capacitor-ssl-pinning

Add SSL certificate pinning to your Capacitor app's native HTTP requests on iOS and Android, so your API traffic only trusts your own certificates.

<a href="https://capgo.app/?ref=plugin_ssl_pinning"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-ssl-pinning" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_ssl_pinning">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_ssl_pinning) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-ssl-pinning` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-ssl-pinning to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_ssl_pinning) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_ssl_pinning)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-ssl-pinning/main/assets/github-social-preview.png" alt="@capgo/capacitor-ssl-pinning for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Config only**: list certificate files under `plugins.SSLPinning.certs` in `capacitor.config`.
- **CapacitorHttp**: pinning applies to `CapacitorHttp` requests when it is enabled and at least one certificate is listed.
- **Sync hook**: `cap sync` copies the certificates and converts PEM files to DER for iOS.
- **Exclusions**: `excludedDomains` lets chosen URLs skip pinning.
- **Inspect**: `getConfiguration()` returns the active native configuration.
- **Platforms**: iOS and Android. Not available on web.

Capgo SSL Pinning brings certificate pinning to Capacitor 9 apps by integrating with `CapacitorHttp` on Android and iOS.

The implementation follows the Ionic SSL pinning install flow and uses the same `plugins.SSLPinning` configuration shape documented at [ionic.io](https://ionic.io/docs/ssl-pinning/install).

## Documentation

The most complete doc is available here: https://capgo.app/docs/plugins/ssl-pinning/

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |

## Migrating from v8 to v9

v9 of `@capgo/capacitor-ssl-pinning` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-ssl-pinning@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-ssl-pinning` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
bun add @capgo/capacitor-ssl-pinning
bunx cap sync
```

## Configure

Enable Capacitor HTTP interception and declare the certificate files relative to your app root:

```ts
import type { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  plugins: {
    CapacitorHttp: {
      enabled: true,
    },
    SSLPinning: {
      certs: ['sslCerts/production/primary.cer', 'sslCerts/production/backup.der'],
      excludedDomains: ['https://analytics.google.com'],
    },
  },
};

export default config;
```

During `bunx cap sync`, the plugin copies the configured certificates into `webDir/certs`, which lets both native implementations load them from the bundled app assets. Both `.cer` and `.der` are supported; PEM `.cer` files are converted to DER automatically for iOS.

## Usage

Make HTTPS calls with `CapacitorHttp`:

```ts
import { CapacitorHttp } from '@capacitor/core';

const response = await CapacitorHttp.get({
  url: 'https://api.example.com/health',
});
```

If the server certificate does not match one of the pinned certificates, the native request fails.

## Behavior

- Android injects a pinned `SSLSocketFactory` into Capacitor HTTP requests unless the URL matches `excludedDomains`.
- iOS swaps the default Capacitor HTTP handler with a pinned `URLSession` delegate and also answers WebView authentication challenges through the Capacitor plugin hook.
- Web exposes inspection helpers only; browsers do not support this native pinning behavior.

## API

<docgen-index>

* [`getConfiguration()`](#getconfiguration)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor API for inspecting SSL pinning configuration.

Native enforcement is applied automatically to `CapacitorHttp` requests when:
1. `plugins.CapacitorHttp.enabled` is `true`
2. `plugins.SSLPinning.certs` contains at least one certificate

### getConfiguration()

```typescript
getConfiguration() => Promise<SSLPinningConfigurationState>
```

Returns the active native configuration visible to the plugin.

**Returns:** <code>Promise&lt;<a href="#sslpinningconfigurationstate">SSLPinningConfigurationState</a>&gt;</code>

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<PluginVersionResult>
```

Returns the native implementation version marker.

**Returns:** <code>Promise&lt;<a href="#pluginversionresult">PluginVersionResult</a>&gt;</code>

--------------------


### Interfaces


#### SSLPinningConfigurationState

Static SSL pinning configuration currently visible to the plugin.

| Prop                  | Type                  | Description                                                           |
| --------------------- | --------------------- | --------------------------------------------------------------------- |
| **`configured`**      | <code>boolean</code>  | Whether at least one certificate is configured for native pinning.    |
| **`certs`**           | <code>string[]</code> | Certificate paths from `capacitor.config.*` relative to the app root. |
| **`excludedDomains`** | <code>string[]</code> | Fully-qualified URLs that should bypass SSL pinning.                  |


#### PluginVersionResult

Plugin version payload.

| Prop          | Type                | Description                                                 |
| ------------- | ------------------- | ----------------------------------------------------------- |
| **`version`** | <code>string</code> | Version identifier returned by the platform implementation. |

</docgen-api>
