<h1 align="center">
  <img src="docs/banner.webp" width="880" alt="Paper Street. Four colour schemes for Obsidian: Paper, Night, Street, Neon.">
</h1>

<p align="center">
  <img src="https://img.shields.io/badge/Obsidian-1.16%2B-a9c3f2?labelColor=25254b" alt="Needs Obsidian 1.16 or newer">
  <img src="https://img.shields.io/badge/schemes-4-f4606c?labelColor=25254b" alt="Four colour schemes">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-a9c3f2?labelColor=25254b" alt="MIT license"></a>
</p>

A theme for [Obsidian](https://obsidian.md) with four colour schemes, taken from [samuelzhaoy.github.io](https://samuelzhaoy.github.io).

| | Light | Dark |
| --- | --- | --- |
| Quiet | **Paper**<br>![Paper](docs/paper.png) | **Night**<br>![Night](docs/night.png) |
| Loud | **Street**<br>![Street](docs/street.png) | **Neon**<br>![Neon](docs/neon.png) |

- **Paper** and **Night** are steel blue on white and on blue-black.
- **Street** and **Neon** are ink and lime: hazard tape, a highlighter, and a hard offset shadow under raised things. Neon adds a glow.
- All four share the same shapes: a display face for headings, and a slanted marker before each level 2 heading.

## Choosing a scheme

Obsidian's light and dark mode choose the pair. Paper and Night need nothing else.

To use Street or Neon, install the [Style Settings](https://github.com/mgmeyers/obsidian-style-settings) plugin, then open *Settings → Style Settings → Paper Street*:

| Setting | Options |
| --- | --- |
| Light scheme | Paper, Street |
| Dark scheme | Night, Neon |

The two are independent, so Paper by day and Neon by night works. Set *Appearance → Base color scheme* to *Adapt to system* and the pair follows the daylight.

Other settings on the same page:

| Setting | Effect |
| --- | --- |
| Light sidebar in Street | Street paints the left sidebar in ink. This keeps it light |
| Hide heading markers | Removes the slanted marker before level 2 headings |
| Heading font | The font for headings and small labels |

## Fonts

Headings use [Chakra Petch](https://fonts.google.com/specimen/Chakra+Petch) when it is installed on the device. Without it they fall back to Avenir Next, then to the interface font. A theme may not load fonts from the network, so the font is not bundled.

The text font is left to *Appearance → Text font*.

## What to expect

- The schemes are fixed sets of colours. The accent colour chosen in *Appearance* is not used.
- Street's ink sidebar is desktop only. On mobile the sidebar stays light.
- Maps drawn by [Inline Mindmap](https://github.com/SamuelZhaoY/obsidian-inline-mindmap) take one colour per level from the scheme.
- Tested on Obsidian 1.16.2, desktop, macOS. Mobile has not been tested.

## Installation

The theme is not in the community theme list yet. To install it by hand:

1. Create the folder `<vault>/.obsidian/themes/Paper Street/`.
2. Copy `manifest.json` and `theme.css` into it.
3. Choose **Paper Street** in *Settings → Appearance → Themes*.

## Customising

Every colour is a variable named `--ps-…`, set once per scheme at the top of `theme.css`. To change one, set it in a [CSS snippet](https://help.obsidian.md/snippets) with the scheme's selector:

```css
/* Paper: a warmer page */
.theme-light {
	--ps-bg: #fdfcf8;
}

/* Neon only: a deeper page */
.theme-dark.ps-dark-neon {
	--ps-bg: #101216;
}
```

| Selector | Scheme |
| --- | --- |
| `.theme-light` | Paper |
| `.theme-dark` | Night |
| `.theme-light.ps-light-street` | Street |
| `.theme-dark.ps-dark-neon` | Neon |

## Rebuilding the pictures

The banner and the mascot card are HTML in `docs/design/`. After changing them, run `docs/design/render.sh` (needs Google Chrome and `cwebp`).

## License

[MIT](LICENSE)

<p align="center">
  <img src="docs/mascot.webp" width="230" alt="The theme's mascot: a shark girl with blue hair and a fishbone hairpin, in a navy hoodie with shark teeth along the hood, holding a lollipop">
</p>

<p align="center"><sub>The mascot. The teeth on the banner are from her hood, the fishbone from her hair.</sub></p>
