# How it's put together

Everything is in `index.html`: the page, the styles and the game.

It loads three things from other sites, and doesn't work without the first:

| | From |
|---|---|
| three.js r128, which draws the 3D | cdnjs.cloudflare.com |
| Tailwind, for the menus | cdn.tailwindcss.com |
| The Fraunces and Inter fonts | Google Fonts |

There's no server part, no database and no accounts.
