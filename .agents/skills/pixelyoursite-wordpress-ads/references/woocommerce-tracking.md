# WooCommerce Tracking

Use this reference for WooCommerce Purchase, AddToCart, ViewContent, order status, value, product IDs, feed matching, server-side purchase tracking, Google Ads purchase labels, and `new_customer`.

## Intake

Confirm:

- WooCommerce active and PixelYourSite WooCommerce tracking enabled
- checkout flow and payment gateways, including off-site or embedded providers
- order statuses that should trigger Purchase
- whether thank-you page, server-side API, or both send Purchase
- Google Ads Purchase conversion label and owning AW ID
- value and currency strategy
- product ID source and feed/catalog ID format
- whether AddToCart fires through default WooCommerce hooks or custom theme behavior
- whether `new_customer` is required for reporting or bidding segmentation

## Purchase Event

Purchase should be treated as a business-valued conversion only when:

- the order-status behavior matches the store's actual fulfillment/payment flow
- the value/currency fields are correct
- the Google Ads conversion label is present when Ads optimization is expected
- the selected AW ID matches the account where the conversion was created
- server-side/browser ownership and deduplication are understood
- consent and privacy requirements are satisfied

For Google Ads, use the WooCommerce Purchase conversion-label field rather than inventing a custom purchase label path.

## Order Status And Payment Gateways

Ask how the store marks successful payment:

- physical goods may use `processing` or `completed`
- digital goods may complete immediately
- async payment methods can delay success
- Stripe, Klarna, PayPal, or other redirect/embedded flows can affect thank-you page and browser event visibility

Do not blindly recommend checkout page IDs for Stripe/Klarna issues. Preserve the PixelYourSite caution: first verify the actual checkout/thank-you path and whether the payment plugin replaces standard WooCommerce behavior.

## AddToCart And Product Events

AddToCart can fire on:

- add-to-cart button clicks
- cart page
- checkout page

If it does not fire, check whether the theme/plugin replaces WooCommerce add-to-cart behavior and whether PixelYourSite's detection method should be changed.

For product-feed or dynamic remarketing assumptions, verify:

- event product IDs match feed/catalog item IDs
- variations use the expected parent/variation ID strategy
- currency and item value are correct
- ViewContent, AddToCart, InitiateCheckout, and Purchase IDs are consistent

## Server-Side Purchase

Server-side purchase can help when browser events are blocked or checkout returns are unreliable, but it raises deduplication and privacy requirements.

Check:

- API secret/token configured without exposing it
- event ID/dedup evidence if browser and server both send Purchase
- PixelYourSite API logs show success or actionable errors
- retries do not create duplicate purchases in the platform

## `new_customer`

Use `new_customer` only when the store can reliably distinguish first-time purchasers from returning customers. If account creation is optional, guest checkout and email matching can make this field uncertain. Mark it `suspect` or `not checked` unless the store's logic is known.

## Debug Checklist

- Purchase enabled for intended platforms
- Google Ads Purchase label present and matched to AW ID
- order status path checked
- value/currency checked
- product ID/feed matching checked
- AddToCart detection checked when cart signals are missing
- server-side API logs checked when browser proof is insufficient
- no raw order/customer data stored in repo artifacts
