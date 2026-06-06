# Debugging Runbook

Use this runbook when the user reports broken, duplicated, unverified, inactive, delayed, or missing measurement. Debug before changing settings.

## Diagnosis Chain

1. Expected outcome: event name, platform, business goal, destination ID, conversion label, value/currency, and primary/secondary status.
2. PixelYourSite settings: native tag enabled, event enabled, conversion label present, WooCommerce option, global settings, and event groups.
3. Owner decision: PixelYourSite native or GTM for each destination ID.
4. Browser evidence: network requests, dataLayer events, cookies, consent state, and console/script blockers.
5. Platform evidence: GA4 DebugView, Google Ads Tag Assistant, Meta Test Events, GTM Preview, and conversion-action status.
6. Server-side evidence: PixelYourSite general/API logs and server response summaries.
7. Conclusion: evidence state, likely cause, next proof, and stop condition.

## Evidence Table

Use this shape:

| Check | State | Evidence | Next proof |
| --- | --- | --- | --- |
| Destination ID present | confirmed/suspect/not checked/blocked | Shape only, no secrets | Exact account screen or setting needed |
| Browser event fires | confirmed/suspect/not checked/blocked | Tool and timestamp summary | Tag Assistant, DebugView, Test Events, or network proof |
| Server event fires | confirmed/suspect/not checked/blocked | Success/error summary | PixelYourSite API log summary |
| Duplicate owner absent | confirmed/suspect/not checked/blocked | Native/GTM owner mapping | GTM Preview or page-source proof |

## Common Failure Matrix

| Symptom | First checks | Do not claim until |
| --- | --- | --- |
| Google Ads conversion `Unverified`, `Tag inactive`, or `Needs attention` | Launch Tag Assistant from that conversion action, confirm AW ID and label, test the exact trigger. | Tag Assistant sees the expected AW/label event or names the missing tag. |
| Wrong Google Ads label | Map every label to its owning AW ID/account. | Label and AW ID are confirmed from the same conversion action. |
| GA4 sees nothing | Check `G-` ID, owner path, debug mode, consent, cache/minify, and DebugView. | DebugView or Tag Assistant sees the event. |
| GA4 duplicate events | Compare GA4 enhanced measurement with PixelYourSite automatic events and GTM. | One owner per behavior is documented and browser/platform proof matches. |
| Meta CAPI not working | Check Pixel/Dataset ID, CAPI token presence, test event code lifecycle, API logs, and Events Manager Test Events. | Server event appears or API logs show actionable success/error. |
| Meta browser/server duplicates | Check browser event, server event, event name, event time, and event ID/dedup proof. | Dedup evidence is confirmed. |
| GTM duplicates events | Check if PixelYourSite native and GTM both fire the same GA4/AW/Meta destination. | GTM Preview and browser network prove one destination owner. |
| WooCommerce Purchase missing | Check order status, thank-you path, payment gateway behavior, conversion label, value, product IDs, and API logs. | A real test order path or sanitized staging proof exists. |
| AddToCart missing | Check theme/plugin WooCommerce behavior and PixelYourSite detection method. | Browser event or hook/detection change is verified. |
| UTMs disappear | Check landing cookies, redirects, checkout/subdomains, final URL suffix, and parameter stripping. | Browser cookies and final landing URL preserve expected parameters. |
| Subdomain split | Check root-domain cookie setting on every same-root WordPress install and destination IDs. | Browser cookies show root-domain scope and same values across subdomains. |
| Consent blocking | Check banner state, ConsentMagic/consent plugin, Google consent mode, and platform storage states. | The expected consent state is confirmed during the test. |
| Cache/minify breakage | Disable/exclude optimization for PixelYourSite scripts/endpoints and retest. | Event fires with exclusion or remains broken with direct evidence. |

## Sensitive Evidence Rules

- Do not paste raw click IDs, access tokens, API secrets, Meta test event codes, customer data, full logs, raw event payloads, private account exports, order exports, or unredacted screenshots into chat, transcripts, repo files, or artifacts.
- Summarize logs as event name, status, error code/category, and redacted field presence.
- Keep downloaded logs out of source control.
- Turn PixelYourSite logs on only for the debug window and off after reproducing.
- If sensitive values were already provided, do not repeat them. Redact and continue with presence/shape summaries.

## Debug Report Template

```text
Expected conversion:
- Platform:
- Destination owner:
- Event:
- Business goal:
- Primary/secondary:

Evidence:
- confirmed:
- suspect:
- not checked:
- blocked:

Likely cause:
- State only if supported by evidence.

Next proof:
- One concrete artifact or account screen.

Stop condition:
- What cannot be concluded until the proof exists.

Manual correction after proof:
- Reversible settings checklist.
```

## Readiness Rule

Readiness requires at least one platform-side proof for the target destination plus one site-side proof for the event trigger. A native tag setting screenshot alone is not enough. A browser request alone is not enough when the question is Google Ads conversion-label status, Meta CAPI, or GA4 reporting.
