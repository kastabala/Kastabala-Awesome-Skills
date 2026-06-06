# Meta Pixel, CAPI, And Domain Verification

Use this reference for Meta Pixel/Dataset ID setup, Conversions API, advanced matching, test event codes, Super Pack targeting, extra pixels, event toggles, and domain verification.

## Intake

Confirm:

- Meta Pixel/Dataset ID
- whether browser Pixel, CAPI, or both are intended
- whether the CAPI access token is already generated
- whether advanced matching is desired and policy-reviewed
- whether a Meta Test Event Code is currently configured, summarized only as `test_event_code_present=yes/no`
- whether the site needs domain verification through Meta Business settings
- whether GTM also fires Meta tags for the same Pixel/Dataset ID
- event groups sent to this pixel: automatic, WooCommerce, EDD, or custom events

## Native PixelYourSite Path

Manual checklist:

1. Add the Meta Pixel/Dataset ID in PixelYourSite Meta settings.
2. Enable Pixel only for the intended destination.
3. If using CAPI, paste the access token manually in WordPress and treat it as a secret.
4. Enable advanced matching only when user data availability, consent, and policy review support it.
5. Use the Test Event Code only for active testing and remove it after the test window. Never paste, screenshot, store, or repeat the actual code.
6. Decide event groups for the pixel: automatic, WooCommerce, and EDD.
7. If Super Pack display/hide rules or extra pixels are used, document exactly which pages each pixel owns.

## CAPI And Deduplication

Meta CAPI can improve reliability when browser tracking is limited, but it also introduces duplicate-event risk if browser and server events are not deduplicated. For debug, require:

- browser event evidence
- server/CAPI event evidence
- event name and event time agreement
- event ID/dedup evidence when both paths send the same business event
- API response success or error summary from logs or Events Manager

Never paste, screenshot, store, or repeat CAPI tokens, access-token screenshots, Meta test event codes, raw event payloads, or customer data in chat, transcripts, repo files, or artifacts. If sensitive values were already provided, do not repeat them. Redact and continue with presence/shape summaries.

## Domain Verification

For a Meta domain verification request:

1. Confirm the user controls the Business Manager/business portfolio that owns the domain.
2. Confirm the root domain and whether verification is by DNS, HTML file, or meta tag.
3. If using PixelYourSite's meta-tag field, ask for a presence/shape summary of the tag only.
4. Clear cache/CDN after adding the meta tag.
5. Verify from Meta Business settings or Events Manager. Do not claim Business Manager ownership from site-side evidence alone.

## Duplicate Avoidance

If GTM fires Meta tags for the same Pixel/Dataset ID, disable the native PixelYourSite Meta path for that destination, or keep GTM limited to dataLayer consumption. One destination owner per Pixel/Dataset ID is required.

## Debug Checklist

- Pixel/Dataset ID present
- owner selected: PixelYourSite native or GTM
- CAPI token presence checked without exposing the token
- Test Event Code presence checked without exposing the code, then removed after testing
- advanced matching consent/policy status checked
- Meta Test Events shows browser and/or server events as intended
- PixelYourSite logs show CAPI response summary when server-side is involved
- duplicate path checked when browser and server both send the same event

## Stop Conditions

State `blocked` if the user cannot access Events Manager, Business settings, PixelYourSite settings, cache controls, or the logs needed to verify CAPI and domain verification state.
