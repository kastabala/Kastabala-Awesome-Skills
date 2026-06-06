# Source Map

Last reviewed: 2026-06-06

Use this source map before changing the skill or answering a detail-sensitive setup question. PixelYourSite and ad-platform measurement docs change frequently, so refresh the relevant official page when a recommendation depends on exact current UI labels, policy wording, or platform behavior.

## PixelYourSite Professional

| Topic | Official source | Last-reviewed note |
| --- | --- | --- |
| Docs index | https://www.pixelyoursite.com/docs | Navigation source for current product docs. |
| GA4 | https://www.pixelyoursite.com/docs/google-analytics-ga4 | Covers `G-` Measurement ID, optional Measurement Protocol API secret, debug mode, sGTM options, event-group toggles, and extra GA4 IDs. |
| Google Ads tag | https://www.pixelyoursite.com/docs/google-ads-tag | Covers Google Ads tag ID in `AW-` format and enhanced conversions toggle. |
| Google Ads conversions | https://www.pixelyoursite.com/docs/how-to-configure-google-ads-conversions | Covers Google Ads conversion label creation and mapping a PixelYourSite event to a label. |
| WooCommerce Google Ads conversions | https://www.pixelyoursite.com/docs/google-ads-conversions-for-woocommerce | Covers purchase conversion labels and matching the label to the selected AW tag ID. |
| Meta settings | https://www.pixelyoursite.com/docs/meta-facebook-settings-setup | Covers Pixel/Dataset ID, CAPI token, CAPI test event code, advanced matching, event groups, and domain verification. |
| GTM settings | https://www.pixelyoursite.com/docs/gtm-settings-setup | Covers GTM container ID, `send just the data layer`, container import, and duplicate warnings. |
| Automatic events | https://www.pixelyoursite.com/docs/automatic-events-signals | Covers engagement, click, lead, account, and diagnostic automatic event classes. |
| Custom events | https://www.pixelyoursite.com/docs/creating-custom-events | Covers trigger types, per-platform event names, values, and parameters. |
| WooCommerce general settings | https://www.pixelyoursite.com/docs/woocommerce-general-settings | Covers WooCommerce event options, AddToCart detection, value settings, and report-related parameters. |
| Global settings | https://www.pixelyoursite.com/docs/general-settings-configuration | Covers `external_id`, AJAX, `sendBeacon`, sessions, exclusions, attribution, and cache-sensitive options. |
| Domains and subdomains | https://www.pixelyoursite.com/docs/track-domains-and-subdomains-together | Covers root-domain cookies, same-destination requirements, and verification through browser cookies. |
| UTM builder | https://www.pixelyoursite.com/docs/utm-builder-and-templates | Covers UTM fields and simple naming conventions. |
| Logs debugging | https://www.pixelyoursite.com/docs/logs-debugging | Covers general and API logs, including the requirement to enable logs only during debugging. |
| GA4 cross-domain through PixelYourSite | https://www.pixelyoursite.com/docs/google-analytics-cross-domain-tracking | PixelYourSite-specific GA4 cross-domain guidance. |

## Google

| Topic | Official source | Last-reviewed note |
| --- | --- | --- |
| GA4 cross-domain measurement | https://support.google.com/analytics/answer/10071811 | Use when a journey crosses root domains or GA4 linker behavior is the core question. |
| Google Ads Tag Assistant troubleshooting | https://support.google.com/google-ads/answer/10989978 | Use for `Unverified`, `Tag inactive`, and `Needs attention` conversion-action statuses. |
| Final URL suffix | https://support.google.com/google-ads/answer/9054021 | Use for account, campaign, ad, ad group, dynamic target, keyword, and sitelink URL parameters. |
| Enhanced conversions for web | https://support.google.com/google-ads/answer/13262500 | Use for hashed first-party customer data prerequisites, consent, terms, and setup method alignment. |
| GTM container/account setup | https://support.google.com/tagmanager/answer/14842164 | Use when the GTM container itself is missing or ownership is unclear. |

## Meta

| Topic | Official source | Last-reviewed note |
| --- | --- | --- |
| Meta Events Manager | https://business.facebook.com/events_manager | Account UI source for Pixel/Dataset settings, Test Events, CAPI token creation, and diagnostics. |
| Meta Business Settings | https://business.facebook.com/settings | Account UI source for business assets and domain verification ownership. |
| Meta domain verification developer docs | https://developers.facebook.com/docs/sharing/domain-verification/verifying-your-domain | Use for meta-tag, DNS, or HTML-file verification concept checks. |
| Meta Conversions API developer docs | https://developers.facebook.com/docs/marketing-api/conversions-api | Use for CAPI behavior, server events, deduplication concepts, and policy-sensitive implementation details. |

## Refresh Rules

- Refresh the relevant source when a user asks for the latest PixelYourSite UI label, a current Google Ads policy/setting, enhanced conversions, consent mode, CAPI, domain verification, or platform status wording.
- Do not refresh every source for a narrow question. Load the topic reference and only the official source for that topic.
- Do not store downloaded logs, click IDs, CAPI tokens, API secrets, or customer-data examples in this repository.
