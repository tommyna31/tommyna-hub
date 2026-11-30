# tommyna-hub — media kit

Static site for **www.tommyna.com**, served by the Cloudflare Worker `tommyna-hub`.

## Files

```
.
├── index.html        ← the whole site (HTML + CSS + JS in one file)
├── logos/            ← brand logos (nongshim.png, kiehls.png, ...)
├── headshot.jpg      ← optional hero photo
├── wrangler.toml     ← Worker config (serves the folder as static assets)
└── .assetsignore     ← files that must NOT be uploaded
```

## Deploy

```bash
npx wrangler login     # first time only
npx wrangler deploy
```

That's it. `www.tommyna.com` is already attached to the `tommyna-hub` Worker
as a custom domain, so no DNS changes are needed.

## Verify it worked

Open https://www.tommyna.com/logos/nongshim.png — you should see the logo image.
If you get a 404, the file is missing or misnamed (all lowercase, exact spelling).

## Logo filenames

| Brand                | File                          |
| -------------------- | ----------------------------- |
| Nongshim             | `logos/nongshim.png`          |
| Kiehl's              | `logos/kiehls.png`            |
| Miniso               | `logos/miniso.png`            |
| Dashu                | `logos/dashu.png`             |
| Forte Series         | `logos/forte-series.png`      |
| Endorphins Running   | `logos/endorphins.png`        |
| Washington Nationals | `logos/nationals.png`         |

Any missing file falls back to a typographic tile showing the brand name,
so the section still looks finished.

## Editing content

All text, stats and links live in one object near the bottom of `index.html`,
inside `<script>` — look for `const mediaKitData = {`. Change a value there and
redeploy; the page re-renders from it.
