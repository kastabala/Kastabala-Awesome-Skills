#!/usr/bin/env bash
set -euo pipefail

skill_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
skill_md="${skill_dir}/SKILL.md"
openai_yaml="${skill_dir}/agents/openai.yaml"
refs_dir="${skill_dir}/references"

search() {
  local pattern="$1"
  local file="$2"

  if command -v rg >/dev/null 2>&1; then
    rg -n -- "$pattern" "$file" >/dev/null
  else
    grep -En -- "$pattern" "$file" >/dev/null
  fi
}

search_fixed() {
  local pattern="$1"
  local file="$2"

  if command -v rg >/dev/null 2>&1; then
    rg -n -F -- "$pattern" "$file" >/dev/null
  else
    grep -Fn -- "$pattern" "$file" >/dev/null
  fi
}

fail() {
  echo "pixelyoursite-wordpress-ads check failed: $*" >&2
  exit 1
}

test -f "${skill_md}" || fail "missing SKILL.md"

unexpected_file="$(find "${skill_dir}" -maxdepth 2 \( -iname 'README*' -o -iname '*changelog*' -o -iname '*install*' \) -print -quit)"
if [[ -n "${unexpected_file}" ]]; then
  fail "unexpected README, changelog, or install guide inside skill folder"
fi

awk '
  function clean(value) {
    sub(/^[^:]+:[[:space:]]*/, "", value)
    gsub(/^["'\''[:space:]]+|["'\''[:space:]]+$/, "", value)
    return value
  }
  BEGIN { in_frontmatter = 0; found_start = 0; found_end = 0; found_name = 0; found_description = 0 }
  NR == 1 && $0 == "---" { in_frontmatter = 1; found_start = 1; next }
  in_frontmatter && $0 == "---" { found_end = 1; in_frontmatter = 0; exit }
  in_frontmatter && $0 ~ /^name:/ && clean($0) != "" { found_name = 1 }
  in_frontmatter && $0 ~ /^description:/ && clean($0) != "" { found_description = 1 }
  END { exit !(found_start && found_end && found_name && found_description) }
' "${skill_md}" || fail "frontmatter must include non-empty name and description"

if search 'Replace with|TODO|TBD|placeholder|Use this section|state the specific|project situations|Inspect the relevant project context|Make the smallest useful change' "${skill_md}"; then
  fail "placeholder text remains in SKILL.md"
fi

for term in PixelYourSite "Google Analytics" "Google Ads" "Meta Pixel" CAPI "Google Tag Manager" WooCommerce UTM debug; do
  search "${term}" "${skill_md}" || fail "SKILL.md missing trigger term: ${term}"
done

test -f "${openai_yaml}" || fail "missing agents/openai.yaml"
search '^interface:$' "${openai_yaml}" || fail "openai.yaml missing interface"
search "^[[:space:]]+display_name:[[:space:]]*(\"[^\"]+\"|'[^']+'|[^#[:space:]'\"][^#]*)$" "${openai_yaml}" || fail "openai.yaml missing non-empty display_name"
search "^[[:space:]]+short_description:[[:space:]]*(\"[^\"]+\"|'[^']+'|[^#[:space:]'\"][^#]*)$" "${openai_yaml}" || fail "openai.yaml missing non-empty short_description"
search '^[[:space:]]+default_prompt:.*\$pixelyoursite-wordpress-ads' "${openai_yaml}" || fail "openai.yaml default_prompt must mention skill"

required_refs=(
  source-map.md
  intake-and-scope.md
  google-analytics-ga4.md
  google-ads-conversions.md
  meta-facebook-capi.md
  google-tag-manager.md
  automatic-and-custom-events.md
  woocommerce-tracking.md
  global-settings-subdomains-utm.md
  debugging-runbook.md
)

for ref in "${required_refs[@]}"; do
  test -s "${refs_dir}/${ref}" || fail "missing reference: ${ref}"
  if search 'TODO|TBD|Replace with|placeholder' "${refs_dir}/${ref}"; then
    fail "placeholder text remains in ${ref}"
  fi
done

source_map="${refs_dir}/source-map.md"
for url in \
  'https://www.pixelyoursite.com/docs' \
  'https://www.pixelyoursite.com/docs/google-analytics-ga4' \
  'https://www.pixelyoursite.com/docs/google-ads-tag' \
  'https://www.pixelyoursite.com/docs/meta-facebook-settings-setup' \
  'https://www.pixelyoursite.com/docs/gtm-settings-setup' \
  'https://www.pixelyoursite.com/docs/how-to-configure-google-ads-conversions' \
  'https://www.pixelyoursite.com/docs/google-ads-conversions-for-woocommerce' \
  'https://www.pixelyoursite.com/docs/automatic-events-signals' \
  'https://www.pixelyoursite.com/docs/creating-custom-events' \
  'https://www.pixelyoursite.com/docs/woocommerce-general-settings' \
  'https://www.pixelyoursite.com/docs/general-settings-configuration' \
  'https://www.pixelyoursite.com/docs/track-domains-and-subdomains-together' \
  'https://www.pixelyoursite.com/docs/utm-builder-and-templates' \
  'https://www.pixelyoursite.com/docs/logs-debugging' \
  'https://www.pixelyoursite.com/docs/google-analytics-cross-domain-tracking' \
  'https://support.google.com/analytics/answer/10071811' \
  'https://support.google.com/google-ads/answer/10989978' \
  'https://support.google.com/google-ads/answer/9054021' \
  'https://support.google.com/google-ads/answer/13262500' \
  'https://support.google.com/tagmanager/answer/14842164' \
  'https://business.facebook.com/events_manager' \
  'https://business.facebook.com/settings' \
  'https://developers.facebook.com/docs/sharing/domain-verification/verifying-your-domain' \
  'https://developers.facebook.com/docs/marketing-api/conversions-api'; do
  search_fixed "${url}" "${source_map}" || fail "source map missing URL: ${url}"
done

for file in "${skill_md}" "${refs_dir}/intake-and-scope.md" "${refs_dir}/debugging-runbook.md"; do
  search 'raw click IDs|click IDs' "${file}" || fail "${file} missing click ID privacy warning"
  search 'API secrets|API secret|access tokens|access token' "${file}" || fail "${file} missing secret privacy warning"
  search 'Meta test event codes|Test Event Code|test_event_code_present' "${file}" || fail "${file} missing Meta test event code privacy warning"
  search 'customer data' "${file}" || fail "${file} missing customer-data privacy warning"
  search 'downloaded logs|full logs|order exports' "${file}" || fail "${file} missing log/export privacy warning"
  search 'chat, transcripts, repo files, or artifacts|chat, transcripts' "${file}" || fail "${file} missing channel-neutral privacy boundary"
  search 'do not repeat|Redact|redacted' "${file}" || fail "${file} missing no-echo redaction rule"
done

search 'Do not use this skill to mutate live|must not directly change live' "${skill_md}" || fail "SKILL.md missing no-live-mutation boundary"
search 'must not directly change live' "${refs_dir}/intake-and-scope.md" || fail "intake reference missing no-live-mutation boundary"
search 'confirmed' "${refs_dir}/debugging-runbook.md" || fail "debugging runbook missing evidence states"
search 'suspect' "${refs_dir}/debugging-runbook.md" || fail "debugging runbook missing suspect state"
search 'not checked' "${refs_dir}/debugging-runbook.md" || fail "debugging runbook missing not checked state"
search 'blocked' "${refs_dir}/debugging-runbook.md" || fail "debugging runbook missing blocked state"
search 'one tracking owner per destination ID' "${skill_md}" || fail "SKILL.md missing destination owner rule"
search 'primary conversions should be business-valued outcomes' "${skill_md}" || fail "SKILL.md missing Ads primary conversion guardrail"

search 'route through `references/debugging-runbook.md` before settings advice' "${skill_md}" || fail "SKILL.md missing symptom-first debug route"
search 'Do not invent conversion labels' "${refs_dir}/google-ads-conversions.md" || fail "Google Ads reference missing no-invented-label rule"
search 'same AW ID/account' "${refs_dir}/google-ads-conversions.md" || fail "Google Ads reference missing AW/label account matching rule"
search 'blocked.*not checked|not checked.*blocked' "${refs_dir}/google-ads-conversions.md" || fail "Google Ads reference missing enhanced conversions not-ready wording"
search 'Disable native PixelYourSite integration' "${refs_dir}/google-tag-manager.md" || fail "GTM reference missing native-vs-GTM duplicate prevention"
search 'expected dataLayer event names/parameters' "${refs_dir}/google-tag-manager.md" || fail "GTM reference missing event/dataLayer toggle detail"
search 'Purchase conversion label' "${refs_dir}/woocommerce-tracking.md" || fail "WooCommerce reference missing Purchase label guidance"
search 'value/currency' "${refs_dir}/woocommerce-tracking.md" || fail "WooCommerce reference missing value strategy"
search 'product IDs match feed|product IDs to match feed' "${refs_dir}/woocommerce-tracking.md" || fail "WooCommerce reference missing product/feed matching"
search 'Test Event Code.*remove|removed after testing' "${refs_dir}/meta-facebook-capi.md" || fail "Meta reference missing test event code removal"
search 'advanced matching.*consent|consent.*advanced matching' "${refs_dir}/meta-facebook-capi.md" || fail "Meta reference missing advanced matching consent guardrail"
search 'test_event_code_present=yes/no' "${refs_dir}/meta-facebook-capi.md" || fail "Meta reference missing test event code shape summary"
search 'paste, screenshot, store, or repeat.*Meta test event codes|Meta test event codes.*chat, transcripts' "${refs_dir}/meta-facebook-capi.md" || fail "Meta reference missing channel-neutral test-code privacy boundary"
search 'do not repeat.*Redact|Redact.*presence/shape summaries' "${refs_dir}/meta-facebook-capi.md" || fail "Meta reference missing no-echo redaction rule"
search 'Readiness requires at least one platform-side proof' "${refs_dir}/debugging-runbook.md" || fail "debugging runbook missing readiness evidence gate"

echo "ok"
