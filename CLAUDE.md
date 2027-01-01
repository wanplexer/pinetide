# Working on Pine & Tide

A kayak game by Nick Wainer, in one file: `index.html`. Live at https://pinetide.wanplexer.com.

**This repo is public.** Nothing private goes in it, and nothing about Nick's other sites.

## Every change

1. **Issue** first, then a **branch** named with its number, like `3-better-waves`. Never push to `main`.
2. Change it, play it, and run `scripts/check.sh`.
3. Add a line to `CHANGELOG.md` in plain words. Fix the README or `docs/` if they're now wrong.
4. **Pull request** from the template, starting with `Closes #3`. Merge with a merge commit when the checks pass.

Merging uploads it with `.github/deploy.sh`, once the settings in README.md are there. Nothing may come from another site: scripts, styles and fonts go in `assets/`, and the headers refuse the rest. After using a new Tailwind class, run `scripts/styles.sh`. Commits use `Nick Wainer <nick@wanplexer.com>`.
