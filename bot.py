import logging
import os
from pathlib import Path

logging.basicConfig(level=logging.INFO)

from bepis_bot import BepisClient

logger = logging.getLogger('main')


def required_env(name):
  value = os.environ.get(name)
  if not value:
    raise RuntimeError(f'Missing required environment variable: {name}')
  return value


api_id = int(required_env('TG_API_ID'))
api_hash = required_env('TG_API_HASH')
token = required_env('TG_BOT_TOKEN')
session = os.environ.get('TELETHON_SESSION_PATH', 'bot')

client = BepisClient(session=session, api_id=api_id, api_hash=api_hash)


async def main():
  client.flood_sleep_threshold = 999999
  await client.start(bot_token=token)

  await client.load_plugins(path=Path(__file__).parent / 'plugins')

  await client.run_until_disconnected()


client.loop.run_until_complete(main())
