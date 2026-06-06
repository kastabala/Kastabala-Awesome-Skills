# Google Analytics GA4

Use this reference for GA4 Measurement ID setup, optional server-side Measurement Protocol, DebugView, enhanced measurement overlap, and cross-domain boundaries.

## Intake

Confirm:

- GA4 Measurement ID in `G-` format
- whether PixelYourSite native GA4 or GTM owns GA4 delivery
- whether WooCommerce, automatic events, or EDD events should be sent to this GA4 property
- whether Measurement Protocol is enabled and whether an API secret exists
- consent mode/cookie banner behavior for analytics storage
- whether GA4 enhanced measurement is enabled for scroll, outbound click, downloads, site search, video, or form interactions
- whether the user needs same-root subdomain continuity or different-root cross-domain linking

## Native PixelYourSite Path

Manual checklist:

1. PixelYourSite Pro -> Google Analytics/GA4 settings: enable the GA4 pixel only for the intended `G-` Measurement ID.
2. Add the Measurement ID from GA4 Admin -> Data streams -> Web stream.
3. Decide event groups: automatic events, WooCommerce events, and EDD events should be on only if this GA4 property should receive them.
4. If server-side GA4 is needed, add the Measurement Protocol API secret and treat it as private.
5. Enable GA4 debug mode only during testing, then turn it off.
6. Verify in GA4 DebugView and, when relevant, Tag Assistant.

## Duplicate Avoidance

GA4 can receive duplicates when the same behavior is tracked by GA4 enhanced measurement and PixelYourSite automatic events.

Check overlap for:

- scroll: GA4 enhanced measurement `scroll` versus PixelYourSite `PageScroll`
- outbound clicks: GA4 `click` versus PixelYourSite `OutboundClick`
- downloads: GA4 `file_download` versus PixelYourSite `Download`
- embedded video: GA4 video tracking versus PixelYourSite `WatchVideo`
- form interactions: GA4 form enhanced measurement versus PixelYourSite `Form` or custom `generate_lead`

Pick one owner for each behavior. PixelYourSite can be useful when the user needs a different threshold, event name, parameter set, or platform fan-out. GA4 enhanced measurement can be enough for standard analytics needs.

## Cross-Domain And Subdomain Boundaries

- Same root domain subdomains, such as `shop.example.com` and `blog.example.com`: use PixelYourSite root-domain cookies when the goal is shared PYS attribution and browser IDs across subdomains.
- Different root domains, such as `example.com` and `example.net`: browser cookies cannot be shared by PixelYourSite. Use GA4 cross-domain measurement if GA4 should preserve sessions across roots.
- Unified GA4 reporting still requires all relevant hosts to send events to the same GA4 Measurement ID. Shared cookies alone do not merge separate destination streams.

## Debug Checklist

- `G-` ID present and copied from the correct GA4 web stream
- destination owner selected: native PixelYourSite or GTM
- debug mode enabled only for the test window
- DebugView shows the expected event from the test device
- consent state permits analytics when the event is expected
- cache/minify exclusions prevent scripts from being altered
- duplicate enhanced measurement decisions documented

## Stop Conditions

State `blocked` if the user cannot access GA4 Data stream settings, DebugView, Tag Assistant, browser cookies, consent settings, or the WordPress PixelYourSite settings needed to prove the path.
