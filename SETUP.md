# Publishing this

1. Create a new public repo on GitHub named `gsoc-2026-gprmax`.

2. From this folder:

   ```bash
   git init
   git add .
   git commit -m "GSoC 2026 work product"
   git branch -M main
   git remote add origin https://github.com/alphaleporus/gsoc-2026-gprmax.git
   git push -u origin main
   ```

3. On GitHub: Settings, Pages, Source = "Deploy from a branch",
   Branch = `main`, folder = `/ (root)`. Save.

4. Wait one to two minutes. The site appears at
   https://alphaleporus.github.io/gsoc-2026-gprmax/

## Images

Four are referenced by `index.md` and must exist in `assets/` with these
exact names:

| File | What it should show |
|---|---|
| `bscan-hyperbola.png` | The 60-trace radargram with the dashed predicted hyperbola and the apex marker. Crop to the plot plus the readout table. This is the first thing anyone sees, so it matters most. |
| `gain-curve.png` | The A-scan with a dB gain applied and the gain curve panel below it. Crop to the plot and the curve. |
| `subtraction.png` | The A-scan after free-space subtraction, flat before 2 ns with the reflection standing alone. Include the title line naming the subtracted file. |
| `spectrum.png` | The frequency-domain view with the amber "no spectrum" callout for Ex above the plot. |

Crop every one to the figure itself. Full-page screenshots scale down to
roughly 240 px wide in the content column and become unreadable.

## Checking it locally, optional

```bash
gem install bundler jekyll
bundle exec jekyll serve
```

Not necessary. GitHub builds it on push.
