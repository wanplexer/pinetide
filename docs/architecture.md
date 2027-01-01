# How it's put together

The page, its look and the whole game are in `index.html`. What it needs is in `assets/`:

| | |
|---|---|
| `three.min.js` | three.js r128, which draws the 3D |
| `styles.css` | Made from the Tailwind class names in `index.html`, by `scripts/styles.sh` |
| `fraunces.woff2`, `inter.woff2` | The lettering |

There's no server part, no database and no accounts.

Merging runs `.github/deploy.sh`. It builds the folder, works out the fingerprint of the game's script so the browser will run that and nothing else, uploads it, and looks at the real site.
