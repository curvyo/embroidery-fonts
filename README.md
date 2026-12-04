# Curvyo stitch fonts

This repository is Curvyo's catalogue of embroidery fonts. It is a fork of
[inkstitch/embroidery-fonts](https://github.com/inkstitch/embroidery-fonts), the font library of
[Ink/Stitch](https://inkstitch.org). Curvyo reads only this branch (`catalogue`), as files over
`raw.githubusercontent.com`.

Every font keeps its own licence and its credit. The folder `fonts/<name>/` holds the font as
Curvyo's stitch font file plus an outline `.ttf` made from it, the font's `LICENSE`, and previews.
`licences.md` lists every upstream folder with its licence and why it is in the catalogue or not.
`curvyo-catalogue.json` is the index Curvyo reads. This is not legal advice.

## How the catalogue is made

- `main` mirrors upstream and is only fast-forwarded; upstream's folders are never edited here.
- `review/underlying.toml` is the table a person fills after reading each folder's licence file.
  A folder without a row, or with a licence Curvyo does not accept, stays out.
- `tool.toml` pins the converter (`curvyo-stitchfonts-ctl` in
  [curvyo/curvyo](https://github.com/curvyo/curvyo)). A new pin regenerates the whole catalogue.
- Every Monday (and on request) the workflow `.github/workflows/catalogue.yml` pulls upstream's
  `main`, runs `convert` and `check`, and opens one pull request into `catalogue` with the changed
  folders, fonts entering, leaving or changing licence, the sizes and the `check` result.

## Sizes

<!-- sizes:start -->
- Fonts in the catalogue: 88
- Total size of the font files: 33061791 bytes
- Largest font: 1746495 bytes
<!-- sizes:end -->
