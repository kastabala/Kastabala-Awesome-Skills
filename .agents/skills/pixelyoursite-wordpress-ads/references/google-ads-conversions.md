# Google Ads Conversions

Use this reference for AW tag IDs, conversion labels, enhanced conversions, Tag Assistant status checks, primary conversion selection, UTM/ValueTrack parameters, and Google Ads debug paths.

## Intake

Confirm:

- Google Ads account that owns the conversion action
- Google tag ID or conversion ID in `AW-` format
- each conversion label and the business event it represents
- whether the tag fires through PixelYourSite native settings or GTM
- whether the conversion is primary, secondary, or only used for observation
- value/currency strategy
- consent mode and enhanced conversions eligibility
- Tag Assistant status and recent Google Ads conversion status

## AW ID And Label Rules

- The AW ID identifies the Google Ads tag/account.
- The conversion label identifies a specific conversion action created in that account.
- A label must be sent with the same AW ID/account where the conversion action was created.
- When multiple AW IDs exist, require the user to map every conversion label to its owning AW ID before recommending settings.

Do not invent conversion labels. Ask the user to copy the label from the conversion action setup screen and summarize it as present/missing rather than storing it in repo artifacts.

## Event Selection

Classify Google Ads events before recommending primary conversions:

| Event type | Recommendation |
| --- | --- |
| Purchase, qualified lead, booked appointment, paid signup | Candidate primary conversion if value, label, consent, and verification are correct. |
| Form submit, tel click, email click | Often useful, but only primary when it represents business value or is backed by offline qualification. |
| Scroll, time on page, outbound click, download, rage click, 404 | Usually analytics, audience, diagnostic, or secondary only. Do not mark all automatic events primary. |

## Native PixelYourSite Path

Manual checklist:

1. Add the Google Ads tag ID in PixelYourSite's Google Ads settings.
2. For each event that should count as a Google Ads conversion, enable Google Ads on that event and add the conversion label.
3. If WooCommerce Purchase is the conversion, use the WooCommerce Purchase field and confirm the selected AW ID matches the conversion action account.
4. Configure value/currency only when the event value semantics are clear.
5. Keep a written owner decision: PixelYourSite native Google Ads tag or GTM, not both for the same AW destination.
6. Test the exact event with Tag Assistant and the conversion-action status in Google Ads.

## Enhanced Conversions

Enhanced conversions are conditional. Confirm before recommending:

- first-party customer data is available at or before the conversion event
- Google Ads terms and customer data policies have been reviewed and accepted
- consent state permits user-provided data collection where applicable
- the selected setup method in Google Ads matches the implementation path, such as Google tag, GTM, or API
- the user understands that hashed customer data is still sensitive and should not be pasted into repo artifacts

If these are unknown, label enhanced conversions as `blocked` or `not checked`, not ready.

## UTM And ValueTrack

- Use Google Ads final URL suffix or tracking templates for Ads-managed URL parameters.
- Keep `utm_source=google`, `utm_medium=cpc` or another agreed paid convention, and consistent `utm_campaign`, `utm_content`, and `utm_term`.
- PixelYourSite's UTM builder can produce URLs and parameter strings, but Google Ads account-level or campaign-level suffixes are separate controls.
- Check redirects and checkout flows for parameter loss before blaming PixelYourSite.

## Debug Checklist

- Tag Assistant launched from the relevant conversion action when status is `Unverified`, `Tag inactive`, or `Needs attention`
- AW ID fires on the expected page/event
- conversion label is present and belongs to the same AW account
- event trigger matches the real user action
- consent is not blocking the tag unexpectedly
- cache/minify/CDN is not breaking script execution
- platform status has had enough time to update after a successful test

## Stop Conditions

State `blocked` when the user cannot access the Google Ads conversion action, Tag Assistant result, WordPress settings, browser evidence, or consent state needed to verify the label/account/event chain.
