#!/bin/bash

# ==========================================
# AWS CodeArtifact Token Refresh Automation
# Maven + EC2 IAM Role
# ==========================================

DOMAIN="nextwork-devops-cicd"
OWNER="012751250384"
REGION="ap-south-1"
REPOSITORY="nextwork-devops-cicd"

REPOSITORY_URL="https://${DOMAIN}-${OWNER}.d.codeartifact.${REGION}.amazonaws.com/maven/${REPOSITORY}/"

echo "[INFO] Checking CodeArtifact authorization token..."

# Check whether token exists and is valid
if [ -n "$CODEARTIFACT_AUTH_TOKEN" ]; then

    HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" \
        -u "aws:${CODEARTIFACT_AUTH_TOKEN}" \
        "$REPOSITORY_URL")

else
    HTTP_STATUS="401"
fi

# If token is valid, continue
if [ "$HTTP_STATUS" = "200" ]; then

    echo "[SUCCESS] Existing CodeArtifact token is valid."
    echo "[INFO] No refresh required."

# If token is expired or missing, generate a new one
else

    echo "[WARNING] Token missing, expired, or invalid."
    echo "[INFO] Generating a new CodeArtifact authorization token..."

    NEW_TOKEN=$(aws codeartifact get-authorization-token \
        --domain "$DOMAIN" \
        --domain-owner "$OWNER" \
        --region "$REGION" \
        --query authorizationToken \
        --output text) || exit 1

    if [ -z "$NEW_TOKEN" ] || [ "$NEW_TOKEN" = "None" ]; then
        echo "[ERROR] Failed to generate CodeArtifact token."
        exit 1
    fi

    export CODEARTIFACT_AUTH_TOKEN="$NEW_TOKEN"

    echo "[SUCCESS] New CodeArtifact token generated."

    # Verify the new token
    HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" \
        -u "aws:${CODEARTIFACT_AUTH_TOKEN}" \
        "$REPOSITORY_URL")

    if [ "$HTTP_STATUS" = "200" ]; then
        echo "[SUCCESS] New token validated successfully."
    else
        echo "[ERROR] New token validation failed. HTTP: $HTTP_STATUS"
        exit 1
    fi

fi

echo "[INFO] CodeArtifact authentication check completed."

# Maven build
echo "[INFO] Starting Maven build..."

mvn clean package

if [ $? -eq 0 ]; then
    echo "[SUCCESS] Maven build completed."
else
    echo "[ERROR] Maven build failed."
    exit 1
fi
