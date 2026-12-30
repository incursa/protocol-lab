---
title: "ProtocolLab brand guide"
---

# ProtocolLab by Incursa

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../../assets/brand/protocol-lab-readme-header-white.svg">
  <img src="../../assets/brand/protocol-lab-readme-header.svg" width="430" alt="ProtocolLab by Incursa">
</picture>

River P is the ProtocolLab product mark. The open river comes from Incursa's
Rio symbol. The dot marks the point of measurement. Keep Rio where it
identifies Incursa itself. Write the product name as `ProtocolLab`.

The mark identifies the product. It makes no claim about a run, an
implementation, or certification. See the [product boundaries](../protocol-lab/product-boundaries.md).

## Choose the artwork

| Placement | Light surface | Lab Ink or Indigo |
| --- | --- | --- |
| First introduction, at least 220 px wide | [Endorsed logo](../../assets/brand/protocol-lab-logo-endorsed-color.svg) | [Reverse endorsement](../../assets/brand/protocol-lab-lockup-endorsed-reverse.svg) |
| Incursa already identified, at least 140 px wide | [Horizontal logo](../../assets/brand/protocol-lab-logo-horizontal-color.svg) | [Reverse logo](../../assets/brand/protocol-lab-logo-horizontal-reverse.svg) |
| Compact navigation or icons from 16 through 48 px | [Small mark](../../assets/brand/protocol-lab-mark-small-color.svg) | [Small reverse mark](../../assets/brand/protocol-lab-mark-small-reverse.svg) |
| Icons above 48 px | [Standard mark](../../assets/brand/protocol-lab-mark-color.svg) | [Reverse mark](../../assets/brand/protocol-lab-mark-reverse.svg) |
| Repository README | [Color header](../../assets/brand/protocol-lab-readme-header.svg) | [White header](../../assets/brand/protocol-lab-readme-header-white.svg) |

Select artwork for the actual background. The color mark uses indigo
`#2B2E69` and teal `#0F766E`. The reverse uses white and mint `#70DBB1`.
Use the supplied black or white variants for single-color output. The
[CSS](../../assets/brand/protocol-lab-brand-tokens.css) and
[JSON](../../assets/brand/protocol-lab-brand-tokens.json) tokens include
the palette and IBM Plex Sans and Mono font stacks.

Both sizes use the same three paths. Keep the dot, river and stem together.
Leave at least a quarter of the visible P height clear on every side of the
artwork, including the endorsement. Keep the transparent margins on icons.
Never stretch, rotate, outline or add shadows to the artwork.

## Place a logo

When the background follows the system theme, use a picture element.
For a theme switch inside an application, select the file that matches the
surface. Set one dimension so the artwork keeps its proportions.

```html
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="/assets/brand/protocol-lab-logo-horizontal-reverse.svg">
  <img src="/assets/brand/protocol-lab-logo-horizontal-color.svg" width="179" alt="ProtocolLab">
</picture>
```

Use `alt="ProtocolLab by Incursa"` for the endorsed logo. Use `alt=""` for a
mark beside the same visible name. The horizontal logo has a 358 × 64 canvas,
the endorsement 358 × 88 and the README header 430 × 160.

## Browsers and sharing

- Use the [adaptive SVG](../../assets/brand/protocol-lab-favicon.svg) in browser tabs,
  the [ICO](../../assets/brand/protocol-lab-favicon.ico) for 16, 32 and 48 px fallback,
  and the [touch icon](../../assets/brand/protocol-lab-apple-touch-icon.png) for bookmarks.
- Use the [512 px avatar](../../assets/brand/protocol-lab-github-avatar.png) for a square crop.
- Use the [1280 × 640 repository preview](../../assets/brand/protocol-lab-github-social-preview.png)
  for GitHub and the [1200 × 630 social card](../../assets/brand/protocol-lab-social-card.png)
  for Open Graph.

Check desktop and mobile layouts, both themes, and the smallest displayed
icon. Confirm that the linked assets load, the mark stays legible and the
product name is announced once.

## Rights and history

The [brand license](../../BRAND-ASSET-LICENSE.md) and
[trademark notice](../../TRADEMARKS.md) govern the official artwork.
The code and documentation retain their Apache-2.0 license.

The earlier Measurement Gate concept received approval for public repository
integration on 2026-07-11. Its [brief](creative-brief.md),
[production specification](asset-production-spec.md), [handoff](handoff-prompt.md)
and [checklist](acceptance-checklist.md) are historical records. Use the
River P guidance above for all new placements.
