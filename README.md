<div align="center">

<img src="https://raw.githubusercontent.com/neu-data/.github/main/assets/banner.svg" alt="Neudata Consulting Ltd" width="100%" />

# Neudata Shiny app template

**A branded, modular Shiny dashboard starter built on `bslib`.**

![R](https://img.shields.io/badge/R-Shiny-055F56?style=flat&logo=r&logoColor=white)
![bslib](https://img.shields.io/badge/bslib-Bootstrap%205-0B376C?style=flat&logo=bootstrap&logoColor=white)
![Neudata](https://img.shields.io/badge/Neudata-brand-04242F?style=flat)

</div>

---

## What you get

- **Navy navbar** with the Neudata logo, app name and teal underline
- **Sidebar filters** on a light *mist* background
- **Value boxes** in teal, blue and navy, with icons
- **Cards** with teal header rules, full-screen toggles, a ggplot chart and a DT table in Neudata colours
- **Neudata footer** with tagline, website and contact
- **Module structure** (`R/mod_overview.R`) so new pages stay tidy

## Start a new app

Click **Use this template** on GitHub, or:

```bash
git clone https://github.com/neu-data/shiny-app-template.git my-dashboard
```

Then in R:

```r
install.packages(c("shiny", "bslib", "bsicons", "ggplot2", "DT"))
shiny::runApp()
```

## Structure

```
├── app.R              UI layout and server wiring — set APP_NAME here
├── R/
│   ├── theme.R        Neudata bslib theme, ggplot theme, palette, brand + footer
│   └── mod_overview.R Example module (filters, KPIs, chart, table)
├── www/
│   ├── neudata.css    Brand styles (navbar, cards, tables, footer)
│   └── neudata-logo.png
└── data/              Local data — git-ignored
```

## Customising

1. Change `APP_NAME` in `app.R`.
2. Replace `airquality` in `R/mod_overview.R` with your data.
3. Add pages by copying the module pattern: `mod_<name>.R` with `<name>_ui()` and `<name>_server()`, then add a `nav_panel()` in `app.R`.
4. Use `theme_neudata()`, `scale_colour_neudata()` and `scale_fill_neudata()` for every plot.

## Brand palette

| Teal | Blue | Navy | Light teal | Light blue | Grey | Mist |
|---|---|---|---|---|---|---|
| `#055F56` | `#0B376C` | `#04242F` | `#5FA39B` | `#6C8DB8` | `#8A99A3` | `#EAF2F5` |

## Data protection

Keep client data out of the repository: the `data/` folder is git-ignored. For deployed apps, load data from secure storage using credentials in environment variables, never hard-coded.

---

<div align="center">

**Neudata Consulting Ltd** · *Insight. Impact. Innovation.*
[www.neu-data.com](https://www.neu-data.com) · [contact@neu-data.com](mailto:contact@neu-data.com)

</div>
