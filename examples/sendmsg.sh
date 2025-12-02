#!/bin/bash

source "../src/discord.sh"

TOKEN="$DISCORD_BOT_TOKEN"
CHANNEL_ID="REPLACE_WITH_CHANNEL_ID"

if [[ -z "$TOKEN" ]]; then
    echo "Please set DISCORD_BOT_TOKEN environment variable."
    exit 1
fi

discord_init "$TOKEN"

echo "Sending message..."
discord_create_message "$CHANNEL_ID" "This is a test message from BashCord!"
