#!/usr/bin/env bash
set -euo pipefail

: "${GITHUB_PAT:?GITHUB_PAT is required}"

# generate token from PAT
get_token() {
  local request_url=https://api.github.com/repos/${REPOSITORY}/actions/runners/registration-token

  curl -fsSL -X POST \
    -H "Accept: application/vnd.github+json" \
    -H "Authorization: Bearer ${GITHUB_PAT}" \
    -H "X-GitHub-Api-Version: 2022-11-28" \
    ${request_url} | jq -r .token
}

./config.sh \
  --url https://github.com/${REPOSITORY} \
  --token $(get_token)
