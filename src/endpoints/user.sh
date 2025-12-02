#!/bin/bash

discord_get_current_user() {
    _discord_request "GET" "/users/@me" ""
}
