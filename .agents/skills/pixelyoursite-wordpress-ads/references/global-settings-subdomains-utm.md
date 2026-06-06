# Global Settings, Subdomains, And UTMs

Use this reference for PixelYourSite global settings, `external_id`, AJAX, `sendBeacon`, attribution persistence, role/IP exclusions, URL parameter removal, cache exclusions, cross-subdomain cookies, GA4 cross-domain boundaries, and UTM conventions.

## Global Settings Intake

Confirm:

- cache, minify, optimization, CDN, and security plugins
- whether server-side APIs, CAPI, or Measurement Protocol are enabled
- whether `external_id`/`pbid` is needed for advanced matching or deduplication
- whether AJAX or `sendBeacon` is enabled
- whether logged-in admins, employees, test IPs, or staging hosts should be excluded
- whether URL parameters are stripped by WordPress, cache, redirects, or Google Ads tracking templates

## Hygiene Checklist

- Keep `external_id` enabled when server-side tracking or advanced matching depends on stable IDs.
- Use AJAX and `sendBeacon` when cache/CDN or page-exit behavior can interrupt event delivery.
- Leave PHP sessions enabled unless troubleshooting a specific session/caching conflict.
- Exclude admin roles, internal IPs, staging domains, and test users where supported.
- Exclude PixelYourSite scripts and event endpoints from aggressive cache/minify/deferral rules before assuming the plugin is broken.
- Do not remove URL parameters until attribution and click-id capture requirements are understood.

## Cross-Subdomain Tracking

PixelYourSite root-domain cookies apply to subdomains of the same root, such as `shop.example.com` and `blog.example.com`. They do not work across different roots.

Use the toggle when:

- multiple WordPress installs run PixelYourSite on subdomains of the same root domain
- the user wants shared landing-page, traffic-source, UTM, and `pbid` continuity
- each relevant install can enable the same setting

Leave it off when:

- the site lives on a single host
- the named hosts are different root domains
- the user has no cross-subdomain user journey

Unified platform reporting also requires the same destination IDs. Shared cookies do not merge events sent to different GA4 properties, AW IDs, Meta pixels, or GTM containers.

Verification:

1. Open a fresh incognito session on one subdomain.
2. Inspect browser cookies.
3. Confirm `pbid` and UTM cookies are scoped to `.example.com`.
4. Navigate to another subdomain and confirm values remain the same.

## Different Root Domains

Cookies cannot be shared across different root domains. For GA4, use GA4 cross-domain measurement. For Google Ads, focus on URL parameters, conversion linker behavior, and final URL/redirect handling. For PixelYourSite attribution, preserve UTMs and click IDs through redirects where possible.

## UTM Convention

Use consistent fields:

- `utm_source`: platform, such as `google`, `facebook`, `meta`, `tiktok`, `bing`
- `utm_medium`: traffic type, such as `cpc`, `paid`, `email`, `organic_social`
- `utm_campaign`: campaign name or ID
- `utm_content`: ad, creative, or placement
- `utm_term`: keyword for Google Ads or ad set/audience when useful

For Google Ads, decide whether parameters live in final URL suffix, tracking template, or manually generated URLs. PixelYourSite's UTM builder can create URLs or parameter strings, but it does not replace Google Ads account/campaign URL controls.

## Debug Checklist

- cache/minify exclusions checked
- consent banner behavior checked
- root-domain cookie setting checked only for same-root subdomains
- cookies verified in browser, not assumed
- redirects preserve UTMs and click IDs
- Google Ads final URL suffix or tracking template location identified
- private URL parameters and raw click IDs are summarized, not stored
