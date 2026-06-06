# Google Tag Manager

Use this reference when the user asks whether PixelYourSite should load GTM, push only the dataLayer, import a container, or avoid duplicate platform events.

## Intake

Confirm:

- GTM container ID in `GTM-` format
- whether another theme/plugin already loads the GTM container
- whether PixelYourSite should load the container or only push dataLayer events
- which destinations GTM fires: GA4, Google Ads, Meta, or other tags
- whether PixelYourSite native settings already fire the same destination IDs
- whether Super Pack display/hide rules or extra pixels affect the same pages
- which PixelYourSite event groups are enabled for GTM dataLayer output: automatic events, custom events, WooCommerce events, or EDD events
- expected dataLayer event names/parameters and the GTM triggers/tags that consume them

## GTM Ownership Choices

Choose one of these paths:

| Path | Use when | Required caution |
| --- | --- | --- |
| PixelYourSite loads GTM container | No other reliable GTM loader exists. | Do not also load GTM from theme or another plugin. |
| PixelYourSite sends just the dataLayer | Theme/plugin already loads GTM or the user manages script placement manually. | GTM must listen for PixelYourSite dataLayer events. |
| GTM fires platform tags | User wants GA4, Ads, or Meta tags managed in GTM. | Disable native PixelYourSite integration for the same destination ID. |
| PixelYourSite native fires platform tags | User wants plugin-managed platform tags. | GTM should not fire duplicate GA4, AW, or Meta tags for the same destination ID. |

## Duplicate Prevention

For every platform destination, write the owner decision:

- GA4 Measurement ID `G-...`: PixelYourSite native or GTM
- Google Ads AW ID and conversion labels: PixelYourSite native or GTM
- Meta Pixel/Dataset ID: PixelYourSite native or GTM

If the same destination appears in both PixelYourSite and GTM, treat duplicate risk as `suspect` until browser and platform evidence prove otherwise.

## Container Import

If the user imports a PixelYourSite GTM container:

- confirm the target container and workspace
- review tags/triggers/variables before publishing
- verify the imported tags match the active destination IDs
- keep preview/testing separate from publishing
- do not claim readiness until the published container and browser evidence match

## Event And DataLayer Toggles

When GTM owns a destination, PixelYourSite still needs the relevant event group or custom event enabled if GTM is expected to consume PixelYourSite dataLayer output.

Check:

- the automatic, custom, WooCommerce, or EDD event group is enabled for the behavior
- the expected dataLayer event name appears during the exact user action
- required parameters such as value, currency, product ID, event ID, or content/category are present when the GTM tag depends on them
- the GTM trigger listens for the same event name and conditions
- the GTM tag sends the intended GA4, AW, Meta, or other destination without a native PixelYourSite duplicate

## Debug Checklist

- GTM container ID present
- exactly one GTM loader on the page
- `send just the data layer` state matches the owner decision
- the relevant PixelYourSite event group or custom event toggle is enabled
- dataLayer events and required parameters appear when expected
- GTM triggers and tags map to those dataLayer event names
- GTM Preview shows expected tags firing and unexpected duplicate tags not firing
- platform debug tools confirm downstream receipt when GTM owns the destination

## Stop Conditions

State `blocked` if the user cannot access GTM Preview, WordPress loader settings, browser source/network evidence, or the container workspace needed to prove ownership.
