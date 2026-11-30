# Reactive Simulation and Analytics: Integrating marimo with gprMax

Source for my Google Summer of Code 2026 work product page. Mentored by Prof. Antonis Giannopoulos and
Prof. Craig Warren, University of Edinburgh.

**Read it here: [alphaleporus.github.io/gsoc-2026-gprmax](https://alphaleporus.github.io/gsoc-2026-gprmax/)**
· **Try one notebook in the browser: [A-scan explorer](https://alphaleporus.github.io/gprmax-marimo-demo/)**

![The A-scan dashboard: two gprMax traces overlaid, with gain and background subtraction controls](assets/ascan-dashboard.gif)

This repository holds the page itself. The code the page describes lives in
gprMax.

## The work

Six reactive [marimo](https://marimo.io) notebooks and four pure-Python
modules for building gprMax models, watching them run, and reading the
output. 156 tests, 99% line coverage on the modules.

Everything is in `toolboxes/Marimo/` on my fork:
[alphaleporus/gprMax](https://github.com/alphaleporus/gprMax)

Seven pull requests, all against `gprMax/gprMax:devel`:

| PR | |
|---|---|
| [#605](https://github.com/gprMax/gprMax/pull/605) | Three bug fixes in `setup.py` |
| [#686](https://github.com/gprMax/gprMax/pull/686) | Parameter controls |
| [#696](https://github.com/gprMax/gprMax/pull/696) | A-scan dashboard, `h5_reader.py` |
| [#711](https://github.com/gprMax/gprMax/pull/711) | Progress tracker |
| [#720](https://github.com/gprMax/gprMax/pull/720) | B-scan dashboard, `trace_matrix.py` |
| [#795](https://github.com/gprMax/gprMax/pull/795) | Gain, background removal, subtraction, FFT |
| [#796](https://github.com/gprMax/gprMax/pull/796) | Recipes, `hyperbola.py` |

Usage notes for the notebooks are in
[`toolboxes/Marimo/README.md`](https://github.com/alphaleporus/gprMax/blob/gsoc/component-4-recipes/toolboxes/Marimo/README.md).

## Building this page

Jekyll on GitHub Pages, Cayman theme with overrides in
`assets/css/style.scss`. Push to `main` and it rebuilds.

Gaurav Sharma, [alphaleporus](https://github.com/alphaleporus)
