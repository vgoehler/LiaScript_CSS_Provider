# LiaScript CSS Provider

Central repository for LiaScript CSS files.  
CSS is **compiled from SCSS sources** so shared components live in one place while each teaching context gets its own tailored stylesheet.

---

## Themes

| Theme | Description | Source |
|---|---|---|
| `university` | University teaching – TU Bergakademie Freiberg blue palette, table styling | `src/themes/university.scss` |
| `vocational`  | Vocational / trade-school teaching – neutral palette, emoji bullet lists | `src/themes/vocational.scss` |
| `n8n`         | n8n automation course – warm amber/orange palette | `src/themes/n8n.scss` |

All themes support **light and dark mode** via LiaScript's `.lia-variant-dark` class.

---

## Quick Start

### Prerequisites

- [Node.js](https://nodejs.org/) ≥ 16 (for Dart Sass)
- `make` (optional, but convenient)

### Install dependencies

```bash
npm install
```

### Build all themes

```bash
make          # via Makefile
# or
npm run build # via npm
```

Compiled CSS files are written to `dist/`:

```
dist/
  university.css
  vocational.css
  n8n.css
```

### Build a single theme

```bash
make dist/university.css
# or
npm run build:university
```

### Watch for changes

```bash
npm run watch
```

---

## Using a CSS File in LiaScript

CSS files are published to the `dist/` folder of this repository and are available via raw GitHub URLs.

### Always latest version

```markdown
<!--
author: Your Name
link:   https://raw.githubusercontent.com/vgoehler/LiaScript_CSS_Provider/main/dist/university.css
-->

# My Course
```

### Pinned to a specific release

```markdown
<!--
author: Your Name
link:   https://raw.githubusercontent.com/vgoehler/LiaScript_CSS_Provider/v1.2.3/dist/university.css
-->

# My Course
```

See the [Releases page](https://github.com/vgoehler/LiaScript_CSS_Provider/releases) for all available versions.

---

## Versioning

This repository uses a **`MAJOR.MINOR.PATCH`** version stored in the `VERSION` file.

| Part | How it changes |
|---|---|
| **PATCH** | Auto-incremented by CI every time CSS source (`src/`) changes are pushed to `main` |
| **MINOR** | Set **manually** by editing `VERSION` before pushing (e.g., `1.0.5` → `1.1.0`) |
| **MAJOR** | Set **manually** by editing `VERSION` before pushing (e.g., `1.2.3` → `2.0.0`) |

Every version change on `main` automatically creates a git tag (`v1.2.3`) and a GitHub Release with the compiled CSS files attached.

### Bumping versions locally

```bash
# Auto-increment patch (same as what CI does)
make bump-patch     # e.g., 1.0.3 → 1.0.4

# Set a new minor version (resets patch to 0)
make bump-minor     # e.g., 1.0.4 → 1.1.0

# Set a new major version (resets minor and patch)
make bump-major     # e.g., 1.1.0 → 2.0.0
```

After running a bump, commit the `VERSION` file and push to `main`. CI will build the CSS and create a tagged release automatically.

---

## Repository Structure

```
LiaScript_CSS_Provider/
├── src/
│   ├── partials/               # Shared SCSS building blocks
│   │   ├── _config.scss        # Sass design-token variables
│   │   ├── _variables.scss     # CSS custom-property mixin
│   │   ├── _flex.scss          # Responsive flex-container utilities
│   │   ├── _colorbox.scss      # Colorbox component
│   │   ├── _typography.scss    # Typography helpers & layout utilities
│   │   ├── _lists.scss         # Arrow lists, emoji bullet lists
│   │   ├── _callouts.scss      # LiaScript callout styles
│   │   └── _tables.scss        # Table styling (university theme)
│   └── themes/
│       ├── university.scss     # University theme entry point
│       ├── vocational.scss     # Vocational theme entry point
│       └── n8n.scss            # n8n course theme entry point
├── dist/                       # Compiled CSS output (committed, updated by CI)
├── VERSION                     # Semver version file (MAJOR.MINOR.PATCH)
├── Makefile
├── package.json
├── .github/workflows/build.yml    # CI: validate SCSS on feature branches / PRs
└── .github/workflows/release.yml # CI: auto-version, build, tag & release on main
```

---

## Adding a New Theme

1. Create `src/themes/<name>.scss`
2. Define your `$light-vars` and `$dark-vars` maps (copy from an existing theme)
3. Import and call the shared partials and the `vars.theme-variables()` mixin
4. Add a build target to `package.json` and `Makefile`

---

## CSS Classes Reference

### Flex layout

| Class | Description |
|---|---|
| `.flex-container` | Wrapping flex row |
| `.flex-child-1` … `.flex-child-4` | Weighted columns (stack on mobile) |

### Colorbox

| Class | Purpose |
|---|---|
| `.colorbox--info` | Information / hints |
| `.colorbox--steps` | Step-by-step instructions |
| `.colorbox--pros` | Advantages |
| `.colorbox--cons` | Disadvantages / caveats |
| `.colorbox--danger` | Danger / errors (full-width, ⚠️ icon) |
| `.colorbox--warning` | Warnings (full-width, 🧭 icon) |

Legacy colour aliases (`--orange`, `--blue`, `--green`, etc.) are kept for backwards compatibility.

### Typography

`.head`, `.subhead`, `.highlight`, `.bold`, `.large`, `.center`, `.group`, `.border`, `.question`, `.solution`

### Lists

`.arrow-list`, `.arrows-green`, `.arrows-red`, `.styled-list`  
Emoji bullets: `.thumbup`, `.checkmark`, `.book`, `.bluefolder`, `.intdes`, `.blueball`, `.hash`

### Callouts

`.lia-callout--note`, `.lia-callout--question`
