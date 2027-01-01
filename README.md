# site-design

The shared look for my sites: [AI Vault](https://aivault.securityjunky.com/), [SecurityJunky](https://securityjunky.com/), the [résumé](https://resume.aivault.securityjunky.com/), the [Chromium VRP archive](https://vrp-reports.aivault.securityjunky.com/) and the [ZDI advisories dashboard](https://zdi.aivault.securityjunky.com/).

I got tired of every site having its own colors and buttons, so the design lives here once and each site copies it.

## What is in here

| File | What it is |
|---|---|
| `tokens.css` | Colors, fonts and sizes as CSS variables. Three themes (Iris, Volt, Ember), each in dark and light. |
| `components.css` | The shared pieces: page column, button, pill, link, header, theme picker, work rows, severity marks, and for the data sites: stat tiles, search fields, tables and badges. Also code blocks and images in long text. |
| `theme.js` | The theme picker. It remembers the choice across the sites. |
| `index.html` | A preview with three sample pages. Open it in a browser. |
| `favicon.svg`, `favicon-32.png`, `apple-touch-icon.png` | The icon all the sites use in the browser tab. |
| `sync.sh` | Copies the files above into a site. |

## The rules

1. **One sentence, then the work.** The home page says who I am once and lists the work as one-line rows.
2. **Type does the work.** Bricolage Grotesque for titles and numbers, Geist for text, Geist Mono for data.
3. **One accent color.** It marks links, the main button and the current site. It never fills large areas.
4. **One filled button per page.** The label says what happens. Other actions are plain links or outline pills.
5. **Say each thing once.** Title, role and numbers appear one time per page.
6. **Readable in both modes.** Text keeps a contrast of 4.5 to 1 or better. Severity uses a shape and a word, not color alone.

## Themes

Iris is the default. A visitor can switch to Volt or Ember, and between dark and light, from the header.

| Theme | Accent (dark) | Background (dark) |
|---|---|---|
| Iris | `#8F7BFF` | `#0B0B12` |
| Volt | `#C8F03C` | `#0B0C0E` |
| Ember | `#FF6A3D` | `#0F0D0B` |

The theme is set with `data-theme` on `<html>`, and the mode with `data-mode`. With no `data-mode`, the page follows the system setting.

## Using it in a site

Copy the files in:

```bash
./sync.sh ../aivault-homepage/public/design
```

Load the fonts and the CSS, and put this one line in `<head>` before the CSS so the page does not flash the wrong theme:

```html
<script>(function(){var c=document.cookie,r=document.documentElement,t=c.match(/(?:^|; )sd-theme=(iris|volt|ember)/),m=c.match(/(?:^|; )sd-mode=(dark|light)/);if(t)r.setAttribute('data-theme',t[1]);if(m)r.setAttribute('data-mode',m[1]);})();</script>
<link rel="stylesheet" href="/design/tokens.css">
<link rel="stylesheet" href="/design/components.css">
```

Load `theme.js` at the end of the page. Then use the `--sd-*` variables and the `sd-` classes. The theme picker is plain markup:

```html
<button class="sd-dot" data-sd-theme="iris" style="--sd-dot:#8F7BFF" aria-label="Iris theme"></button>
<button class="sd-dot" data-sd-theme="volt" style="--sd-dot:#C8F03C" aria-label="Volt theme"></button>
<button class="sd-dot" data-sd-theme="ember" style="--sd-dot:#FF6A3D" aria-label="Ember theme"></button>
<button class="sd-mode" data-sd-mode-toggle>Light</button>
```

## Why each site keeps a copy

The sites do not load this CSS from one shared address. If they did, one bad change or one outage would break all of them at once. A copy per site means a design change is one small pull request per site.

## Changing the design

Change it here first, check `index.html` in all three themes and both modes, then run `sync.sh` for each site.
