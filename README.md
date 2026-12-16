# Ashraf Ahmed - CV

My CV, live at [ashr4f.github.io](https://ashr4f.github.io). The page is the CV: responsive on screen, an exact A4 copy when printed, and a PDF download.

## Edit

- Content: `index.html`.
- Look: `cv.css`. Colors and the spacing scale are variables at the top.
- Photo and font: `assets/` (Inter, SIL Open Font License, see `assets/OFL.txt`).

Keep it to two A4 pages: `scripts/build-pdf.sh` fails if the print is not exactly 2 pages.

## Preview

```sh
python3 -m http.server 8000
```

Open http://localhost:8000. Ctrl+P shows the A4 version.

## PDF

Every push to `master` runs `.github/workflows/pages.yml`: it prints the page to `Ahmed_Ashraf_CV.pdf` with headless Chrome and deploys the site with the PDF next to it. Pull requests build the PDF too and attach it as the `cv-pdf` artifact.

Locally: `bash scripts/build-pdf.sh` (set `CHROME=` to a Chrome or Edge binary if it is not on `PATH`).
