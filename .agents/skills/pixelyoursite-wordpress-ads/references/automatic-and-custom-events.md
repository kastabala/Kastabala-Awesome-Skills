# Automatic And Custom Events

Use this reference to decide which PixelYourSite events to enable, which events should be custom, and which should become platform conversions.

## Event Intent Classes

Classify events before enabling or optimizing on them:

| Class | Examples | Typical use |
| --- | --- | --- |
| Primary conversion | paid purchase, qualified lead, booked consultation | Google Ads primary conversion or Meta standard business event when value is proven. |
| Secondary conversion | form submit, tel click, email click, account registration | Measurement and observation; primary only with business-value evidence. |
| Remarketing/audience | product view, add to cart, outbound click, category interest | Audience building and funnel analysis. |
| Analytics | scroll, video play, download, site search | GA4/reporting unless tied to a clear business goal. |
| Diagnostic | rage click, 404, broken outbound path | Site health diagnosis, not bidding optimization. |

## Automatic Events

Automatic events can track common engagement, click, lead, account, and diagnostic signals. Enable only what the user can interpret and verify.

Important cases:

- `Form`: for supported form plugins, prefer successful-submission tracking. For unsupported forms, button-click tracking may overcount.
- `TelClick`: useful to prove a phone link was clicked, but it does not prove a qualified call.
- `EmailClick`: useful for contact intent, but it does not prove message quality.
- `PageScroll`, `OutboundClick`, `Download`, `WatchVideo`: check GA4 enhanced measurement overlap before enabling for GA4.
- `RageClick` and `404`: diagnostic, not primary conversion events.

## Custom Events

Use a custom event when:

- the user needs a platform-standard event name such as Meta `Lead` or GA4 `generate_lead`
- the trigger condition is more specific than the automatic event
- the event needs custom value, currency, content, CSS-selector, or URL conditions
- a Google Ads conversion label should fire only for a narrow business outcome

Custom event setup checklist:

1. Name the business goal.
2. Select the trigger type and exact page/selector/URL condition.
3. Choose platform event names and parameters.
4. Add value/currency only when the value semantics are defined.
5. Add a Google Ads conversion label only when the event should count for that conversion action.
6. Test browser firing and platform receipt.

## Google Ads Caution

Do not recommend turning every automatic event into a Google Ads primary conversion. For Ads bidding, require:

- business outcome
- correct AW ID and conversion label
- primary/secondary decision
- value strategy
- consent state
- Tag Assistant evidence

## Acceptance Examples

- Form lead: ask whether the form plugin is supported and whether successful-submit tracking is available. Use custom `Lead` or `generate_lead` only if the platform needs that event name.
- Tel link: use `TelClick` as a diagnostic signal and ask for operator/CRM/offline evidence before treating it as a qualified call conversion.
- Engagement: keep scroll/time/video as analytics or remarketing unless the business case is explicit.
