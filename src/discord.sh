#!/bin/bash

# BashCord
# ver 1.0.0

DIR="${BASH_SOURCE%/*}"
if [[ ! -d "$DIR" ]]; then DIR="$PWD"; fi

source "$DIR/utils.sh"
source "$DIR/endpoints/channel.sh"
source "$DIR/endpoints/user.sh"

DISCORD_API_VERSION="v10"
DISCORD_BASE_URL="https://discord.com/api/$DISCORD_API_VERSION"
DISCORD_TOKEN=""

discord_init() {
    local token="$1"
    
    # specific dependency check
    check_dependency "curl"
    check_dependency "jq"

    if [[ -z "$token" ]]; then
        log_error "No Bot Token provided."
        return 1
    fi

    DISCORD_TOKEN="$token"
    log_info "BashCord initialized successfully."
}

_discord_request() {
    local method="$1"
    local endpoint="$2"
    local data="$3"

    if [[ -z "$DISCORD_TOKEN" ]]; then
        log_error "Library not initialized. Call discord_init first."
        return 1
    fi

    local response
    local http_code

    if [[ -n "$data" ]]; then
        response=$(curl -s -w "\n%{http_code}" -X "$method" \
            -H "Authorization: Bot $DISCORD_TOKEN" \
            -H "Content-Type: application/json" \
            -H "User-Agent: BashCord/1.0" \
            -d "$data" \
            "$DISCORD_BASE_URL$endpoint")
    else
        response=$(curl -s -w "\n%{http_code}" -X "$method" \
            -H "Authorization: Bot $DISCORD_TOKEN" \
            -H "Content-Type: application/json" \
            -H "User-Agent: BashCord/1.0" \
            "$DISCORD_BASE_URL$endpoint")
    fi

    http_code=$(tail -n1 <<< "$response")
    body=$(sed '$d' <<< "$response")

    if [[ "$http_code" -ge 200 && "$http_code" -lt 300 ]]; then
        echo "$body"
    else
        log_error "API Request Failed [$http_code]: $endpoint"
        echo "$body" | jq . >&2
        return 1
    fi
}
