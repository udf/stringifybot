import telethon
from telethon.tl import alltlobjects
from telethon import events

import bepis_bot
from bepis_bot.runtime import client


@client.on(events.NewMessage(pattern=r'/info$'))
async def ping(event):
  if not event.is_private:
    return
  await event.respond((
    f'telethon: `{telethon.__version__}` (layer `{alltlobjects.LAYER}`)\n'
    f'bepis_bot: `{bepis_bot.__version__}`'
  ))
  raise events.StopPropagation
