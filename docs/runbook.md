# When something's wrong

**Is it up?** Run `scripts/health.sh`, or open https://pinetide.wanplexer.com.

**The page opens but there's no river.** Look at the last **Upload to Dreamhost** run. `assets/three.min.js` may not have arrived.

## Put the old version back

1. On GitHub, press **Revert** on the newest merged pull request and merge that.
2. It goes live by itself. Watch the **Upload to Dreamhost** run.
