#!/bin/bash

# usage: discord_create_message "channel_id" "content"
discord_create_message() {
    local channel_id="$1"
    local content="$2"

    if [[ -z "$channel_id" || -z "$content" ]]; then
        log_error "Usage: discord_create_message <channel_id> <content>"
        return 1
    fi

    local payload
    payload=$(jq -n --arg content "$content" '{content: $content}')

    _discord_request "POST" "/channels/$channel_id/messages" "$payload"
}

# usage: discord_get_channel "channel_id"
discord_get_channel() {
    local channel_id="$1"
    _discord_request "GET" "/channels/$channel_id" ""
}
