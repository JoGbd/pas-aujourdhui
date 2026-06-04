#!/bin/bash
# Setup OIDC Federated Identity for GitHub Actions
# Run this script once after authenticating with: az login --tenant c1ff101c-18d4-4d8a-a329-71e20f6ee5a8
#
# Prerequisites: Azure CLI authenticated with sufficient permissions

set -euo pipefail

TENANT_ID="c1ff101c-18d4-4d8a-a329-71e20f6ee5a8"
SUBSCRIPTION_ID="9375c9d5-5756-44f6-912c-81d84e317e52"
APP_NAME="sp-pas-aujourdhui-ghactions"
GITHUB_REPO="JoGbd/pas-aujourdhui"

echo "=== Creating App Registration ==="
CLIENT_ID=$(az ad app create \
  --display-name "$APP_NAME" \
  --query appId -o tsv)
echo "Client ID: $CLIENT_ID"

echo "=== Creating Service Principal ==="
az ad sp create --id "$CLIENT_ID" --query id -o tsv

echo "=== Assigning Contributor role on subscription ==="
az role assignment create \
  --assignee "$CLIENT_ID" \
  --role "Contributor" \
  --scope "/subscriptions/$SUBSCRIPTION_ID"

echo "=== Assigning Storage Blob Data Contributor (for blob upload) ==="
az role assignment create \
  --assignee "$CLIENT_ID" \
  --role "Storage Blob Data Contributor" \
  --scope "/subscriptions/$SUBSCRIPTION_ID"

echo "=== Creating Federated Credential for main branch ==="
az ad app federated-credential create \
  --id "$CLIENT_ID" \
  --parameters '{
    "name": "github-actions-main",
    "issuer": "https://token.actions.githubusercontent.com",
    "subject": "repo:'"$GITHUB_REPO"':ref:refs/heads/main",
    "audiences": ["api://AzureADTokenExchange"]
  }'

echo ""
echo "=== DONE ==="
echo ""
echo "Now add these GitHub secrets to https://github.com/$GITHUB_REPO/settings/secrets/actions :"
echo ""
echo "  AZURE_CLIENT_ID       = $CLIENT_ID"
echo "  AZURE_TENANT_ID       = $TENANT_ID"
echo "  AZURE_SUBSCRIPTION_ID = $SUBSCRIPTION_ID"
echo ""
echo "Then push to main to trigger the workflow."
