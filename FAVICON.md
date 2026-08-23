# Applying the favicon package

From `~/Downloads/pages`:

    unzip -o "assets/Favicon Generator.zip" -d /tmp/fav
    ls /tmp/fav

Move every icon to the repository ROOT, not into `assets/`, because the
link tags point at `/favicon.ico` and friends:

    cp /tmp/fav/favicon.ico            .
    cp /tmp/fav/favicon.svg            .
    cp /tmp/fav/favicon-96x96.png      .
    cp /tmp/fav/apple-touch-icon.png   .
    cp /tmp/fav/site.webmanifest       .
    cp /tmp/fav/web-app-manifest-*.png .          # if the package has them

    rm "assets/Favicon Generator.zip"
    ls -1

## Fix the manifest before committing

`site.webmanifest` from the generator uses absolute paths like
`/web-app-manifest-192x192.png`. On a project page the site lives at
`/gsoc-2026-gprmax/`, so those resolve to the wrong place. Open it and
strip the leading slash from every `src`:

    "src": "/web-app-manifest-192x192.png"   ->   "src": "web-app-manifest-192x192.png"

While it is open, set the names:

    "name": "Reactive Simulation and Analytics",
    "short_name": "gprMax GSoC",

Then:

    cat site.webmanifest
    git add -A
    git status --short
    git commit -m "Add favicons and link preview metadata"
    git push

## Checking it worked

Hard-reload the page, since browsers cache favicons aggressively:
Cmd-Shift-R, or open it in a private window.

For the link preview, paste the URL into
https://www.opengraph.xyz and see what comes back.
