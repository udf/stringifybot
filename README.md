# StringifyBot

A bot for showing MTProto events: [@StringifyBot]

[StringifyBot]: https://t.me/StringifyBot

## Requirements

- The Nix package manager with flakes enabled
- A Telegram application API ID and API hash
- A Telegram bot token created with BotFather
- A brain definitely, maybe two

## Telegram credentials

Obtain credentials from the following places:

1. Create a Telegram application at <https://my.telegram.org/apps>
2. Create a bot and obtain its token from [BotFather]

[BotFather]: https://t.me/BotFather

Credentials are supplied through environment variables:

- `TG_API_ID`: Telegram application API ID
- `TG_API_HASH`: Telegram application API hash
- `TG_BOT_TOKEN`: Telegram bot token
- `TELETHON_SESSION_PATH` (optional): Telethon session name, defaulting to `bot`

Your API hash and bot token are secrets. Do not place them in a Nix expression or commit them to source control.

## Run with Nix flakes

From the repository directory:

```sh
TG_API_ID=1234 \
TG_API_HASH='<api hash>' \
TG_BOT_TOKEN='<bot token>' \
nix run
```

Or build the application and run it separately:

```sh
nix build
./result/bin/stringifybot
```

To enter the development environment:

```sh
nix develop
```

Inside the development shell, set the environment variables and run:

```sh
python bot.py
```

The session is stored in the working directory under `bot.session` by default. If the bot runs as a service or is otherwise persistent, set `TELETHON_SESSION_PATH` to an absolute session path or run it from a directory with a persistent writable data volume.
