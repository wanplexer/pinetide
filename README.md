# Pine & Tide

A kayak trip in Maine, from the river to the ocean, in your browser. Play it at https://pinetide.wanplexer.com

The game is one file, `index.html`, with nothing to install or build. The 3D part is [three.js](https://threejs.org), and its copy is in `assets/` with the styles and fonts. It works without the internet.

## Run it on your own computer

- **Windows:** double-click `start.bat`
- **Mac or Linux:** `./start.sh`

Used a new Tailwind class? Run `scripts/styles.sh`, or `scripts\styles` on Windows, to add it to `assets/styles.css`.

## Change something

[CONTRIBUTING.md](CONTRIBUTING.md) has the steps, and the [docs](docs/README.md) have the rest. Merging puts it live.

## Turn on uploads

In this repo on GitHub, under Settings, Secrets and variables, Actions:

| | Name | What goes in it |
|---|---|---|
| Variable | `SFTP_HOST` | The server's name, from the Dreamhost panel |
| Variable | `SFTP_USER` | The site's user |
| Variable | `SFTP_DIR` | The web folder, like `/home/USER/pinetide.wanplexer.com` |
| Secret | `SFTP_PASSWORD` | That user's password |

Until `SFTP_HOST` is there, nothing uploads.
