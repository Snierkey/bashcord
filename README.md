# BashCord

A lightweight and modular Discord API wrapper written in Bash.

## Requirements

- `bash` (4.0+)
- `curl`
- `jq` (Command-line JSON processor)

## Installation

Clone the repository:

```bash
git clone https://github.com/Snierkey/bashcord.git
cd bashcord
```

## Usage

Create a script and source the library:

```bash
#!/bin/bash
source "./src/discord.sh"
```

# 1. Initialize
discord_init "BOT_TOKEN"

# 2. Get Bot Info
echo "Logged in as:"
discord_get_current_user | jq -r .username

# 3. Send a Message
discord_create_message "123456789012345678" "Hello from Bash!"

## Supported Endpoints

Currently supports basic REST methods:
- Send Message
- Get Channel
- Get Current User

## License

[Zlib](LICENSE)
