# Media checklist

`index.md` references these. Everything goes in `assets/`.

| File | Type | What it shows |
|---|---|---|
| `gprmax-logo.png` | logo | gprMax wordmark, transparent background, ~200px wide |
| `gsoc-logo.png` | logo | GSoC logo, transparent background, ~200px wide |
| `velocity-slider.gif` | GIF | permittivity slider moving, hyperbola tracking it |
| `bscan-hyperbola.png` | still | 60-trace radargram with the dashed curve and readout |
| `gain-cycle.gif` | GIF | gain dropdown cycling, curve panel redrawing |
| `subtraction.png` | still | trace after free-space subtraction |
| `spectrum.png` | still | frequency view with the amber Ex callout |

## Recording the GIFs

Install ffmpeg once:

    brew install ffmpeg

Record with QuickTime: File, New Screen Recording, drag a box around
just the plot area. Keep it to 8-10 seconds. Save to ~/Desktop/rec.mov.

Convert, two passes so the palette is generated from the actual frames:

    cd ~/Downloads/pages
    ffmpeg -i ~/Desktop/rec.mov -vf "fps=12,scale=900:-1:flags=lanczos,palettegen" -y /tmp/pal.png
    ffmpeg -i ~/Desktop/rec.mov -i /tmp/pal.png \
      -lavfi "fps=12,scale=900:-1:flags=lanczos[x];[x][1:v]paletteuse" \
      -y assets/velocity-slider.gif
    ls -lh assets/velocity-slider.gif

Aim under 5 MB. If it is larger, drop fps to 10 or scale to 800.

### velocity-slider.gif

Open `recipes/velocity_permittivity.py`, load the 60 trace files, turn on
background removal. Record only the radargram and the readout table.
Drag the permittivity slider from about 3 up to about 9 and back to 6,
slowly. The curve lifts off the reflection, sails past it, and settles
back on. Roughly 8 seconds.

This is the most valuable single asset on the page. It shows reactivity,
which no still image can, and it shows the physics working.

### gain-cycle.gif

Open `ascan_dashboard.py`, load `cylinder_Ascan_2D.h5`, add Ez, set gain
to dB so the curve panel is showing. Record the plot plus the curve panel
underneath. Step the gain dropdown through Linear, Power, Exponential,
dB, SEC, pausing about a second on each. Roughly 8 seconds.

## Logos

gprMax: look in the repository.

    cd ~/gprMax && find . -iname "*logo*" -not -path "./.git/*"

There is a `feature/v4-logo-branding` branch upstream, so a current mark
may only exist there:

    git show upstream/feature/v4-logo-branding --stat | grep -i logo

GSoC: download the official mark from
https://developers.google.com/open-source/gsoc — do not hotlink it.

If either logo has a white rather than transparent background it will
show as a white block against the page. Trim it in Preview, or drop that
logo rather than ship a box.
