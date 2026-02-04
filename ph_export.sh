#!/bin/bash


# --- Configuration ---
# Set these environment variables before running:
# export PLANHAT_TENANT="your-tenant-name"
# export PLANHAT_COOKIE="your-auth-cookie"
# export COMPANY_ID="your-company-id"

PLANHAT_TENANT="${PLANHAT_TENANT:-}"
PLANHAT_COOKIE="${PLANHAT_COOKIE:-}"
COMPANY_ID="${COMPANY_ID:-}"

# Validate required environment variables
if [ -z "$PLANHAT_TENANT" ] || [ -z "$PLANHAT_COOKIE" ] || [ -z "$COMPANY_ID" ]; then
  echo "Error: Missing required environment variables"
  echo "Please set: PLANHAT_TENANT, PLANHAT_COOKIE, and COMPANY_ID"
  exit 1
fi


# 1. Fetch Company Data
company_raw=$(curl -s -X GET "https://api.planhat.com/companies/${COMPANY_ID}" \
 -H "ph-active-tenant: ${PLANHAT_TENANT}" \
 -b "phAuth-${PLANHAT_TENANT}=${PLANHAT_COOKIE}")


# 2. Fetch Opportunity Data
opp_raw=$(curl -s -X GET "https://api.planhat.com/opportunities?companyId=${COMPANY_ID}" \
 -H "ph-active-tenant: ${PLANHAT_TENANT}" \
 -b "phAuth-${PLANHAT_TENANT}=${PLANHAT_COOKIE}")


# 3. Process with JQ
jq -n --argjson comp "$company_raw" --argjson opp "$opp_raw" '
 def clean(text): (text // "" | gsub("<[^>]*>"; "") | gsub("&#39;"; "'\''") | gsub("&quot;"; "\"") | gsub("&amp;"; "&"));
  # Handle opportunity logic: check if it is an array, pick first, otherwise check if it is an object
 ($opp | if type == "array" then .[0] else . end) as $target_opp |


 {
   "company_data": {
     "company_name": $comp.name,
     "custom_fields": ($comp.custom | {
       "Account Next Steps": clean(."Account Next Steps"),
       "RBAC Configured",
       "Tenure (Days)",
       "Days Until Renewal",
       "# Open Critical SHI WARP Tasks",
       "# Open MAU WARP Tasks",
       "# Open WL WARP Tasks",
       "# Open Potential Integrations WARP Tasks",
       "# Open WARP Tasks",
       "Enabled Automation Rules",
       "Enabled Connectors",
       "MAU",
       "Over Usage - over 120%",
       "Projects",
       "SSO Configured",
       "Under Usage - 20% to 50%",
       "Under Usage - under 20%",
       "Workload Usage %",
       "# Open CNAPP WARP Task",
       "Code Usage %",
       "Defend Usage %",
       "Sensor Usage %"
     })
   },
   "opportunity_data": {
     "opportunity_name": ($target_opp.name // "No Opportunity Found"),
     "custom_fields": {
       "Next Step": clean($target_opp.custom."Next Step")
     }
   }
 }
' > "company_output.json"


echo "Success! Parsed and filtered data saved to company_output.json"