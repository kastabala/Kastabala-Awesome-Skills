# Intake And Scope

Use this reference before giving setup or debug instructions. The goal is to prevent plausible but unsafe measurement advice by collecting enough context to know which tags, accounts, events, and proof paths are actually in play.

## Scope Boundary

This skill is advisory. It may produce manual checklists, review questions, evidence tables, and diagnosis notes. It must not directly change live WordPress, WooCommerce, Google Analytics, Google Ads, Meta, GTM, ConsentMagic, cache, CDN, or account settings.

## Minimum Intake

Ask only the questions needed for the user's request, but cover these categories before final advice:

- Site topology: root domain, subdomains, checkout/payment domains, redirect chains, language/country variants, and which hosts are WordPress installs.
- PixelYourSite context: Professional/free version, active license tier, active add-ons, plugin version, and whether Super Pack options are used.
- WordPress stack: WooCommerce status, checkout/payment plugins, form plugins, consent plugin, cache/minify plugin, CDN, security plugin, theme, and whether GTM is loaded by another plugin or theme.
- Platform destinations: GA4 Measurement IDs, Google Ads AW IDs, Google Ads conversion labels, Meta Pixel/Dataset IDs, CAPI availability, GTM container IDs, and additional pixels/tags.
- Destination ownership: for each GA4, AW, Meta, or GTM destination, decide whether PixelYourSite native settings or GTM fires the tag.
- Business goals: purchases, lead forms, qualified calls, phone clicks, account registration, remarketing, diagnostic signals, and platform optimization goals.
- Consent and policy: consent mode, cookie banner behavior, enhanced conversions terms, Meta advanced matching, CAPI, and local privacy review status.
- Evidence: redacted browser network summaries, cookie presence/scope summaries, PixelYourSite log summaries, GA4 DebugView summaries, Google Ads Tag Assistant summaries, Meta Test Events summaries, platform conversion status, and recent changes.

## Privacy Handling

Never ask the user to paste, screenshot, store, or repeat these values in chat, transcripts, repo files, or artifacts:

- raw click IDs such as `gclid`, `gbraid`, `wbraid`, `fbclid`, or platform request IDs
- API secrets, GA4 Measurement Protocol secrets, CAPI access tokens, Meta test event codes, GTM preview secrets, or WordPress admin credentials
- customer data, emails, phone numbers, addresses, IP addresses, order exports, private account exports, or full downloaded logs
- full event payloads containing user data or account-private identifiers
- unredacted screenshots from account, browser, log, cookie, network, or platform-debug tools

Use presence/shape summaries instead:

- `AW id present: yes/no`
- `conversion label present: yes/no`
- `click_id_present=yes`
- `CAPI token configured: yes/no`
- `test_event_code_present=yes/no`
- `log showed server response: success/error/not checked`

## Request Classification

- New setup: collect topology, destinations, consent, business goals, and owner decisions before giving settings.
- Broken measurement: load the debugging runbook first and ask for proof before recommending settings changes.
- Narrow platform question: load only the relevant platform reference plus this intake.
- WooCommerce question: load WooCommerce and Google Ads references when Ads bidding or purchase labels are involved.
- Domain/subdomain/UTM question: load global settings plus GA4 or Google Ads references only when those platform boundaries matter.

## Evidence States

Use these states in debug answers:

| State | Meaning |
| --- | --- |
| `confirmed` | Direct evidence proves the condition, such as a Tag Assistant hit or matching cookie scope. |
| `suspect` | Evidence suggests the condition, but one required proof is missing. |
| `not checked` | The user has not supplied evidence and no local inspection was possible. |
| `blocked` | The next conclusion requires account, site, consent, or log access that is unavailable. |

Do not claim readiness from partial signals. A browser tag firing does not prove the platform conversion label, bidding setting, consent state, or server-side path is correct.

## Output Guardrails

- Name assumptions explicitly.
- Keep actions manual and reversible.
- Prefer a short checklist over broad best-practice prose.
- For phone or lead-quality measurement, distinguish raw clicks from qualified outcomes. A `TelClick` can be useful diagnostics, but it does not prove a qualified call without operator, CRM, or offline outcome evidence.
- When evidence is blocked, stop at the blocker and name the exact proof needed.
- If the user already pasted sensitive content, do not echo it back. Replace it with `[redacted]` and explain which presence/shape summary is safe to use.
