# Marty Wilson · Marine Artist

Single-page brand film for Marty Wilson — marine artist, original since 1962, working out of the Gulf of America.

> *More heart than hook.*

Live store: [martywilson.com](https://martywilson.com)

---

## What this is

A standalone, single-file HTML/CSS/JS landing page designed as a hype piece about Marty Wilson the man — his story, his work, his code. Every conversion path on the page funnels visitors to the live store at martywilson.com.

## Structure

```
.
├── index.html          # The landing page (single file, no build step)
├── photos/web/         # Web-optimized photos used by the page
│   ├── marty-headshot-dark.jpg   # Hero portrait
│   ├── marty-headshot-light.jpg  # In the Field
│   ├── marty-fishing.jpg         # Story / Store CTA backdrop
│   └── cigar-marty.jpg           # In the Field
├── README.md
├── .gitignore
└── setup-github.sh     # One-shot script to push this folder to GitHub
```

## Sections

1. **Hero** · Black-shirt portrait + *More heart than hook.*
2. **Marquee** · Identity rhythm
3. **Manifesto** · Who he is, what he refuses to do
4. **The Work** · Three traditions: Fine Art, Gyotaku 魚拓, Biological Profile
5. **Story** · Original Since 1962
6. **In The Field** · Editorial photo spread
7. **The Pillars** · Be Original. By Hand. By Hook. By Heart.
8. **Enter the Store** · Single conversion CTA → martywilson.com
9. **Drop Alerts** · Newsletter signup
10. **Footer**

## Stack

- Pure HTML / CSS / vanilla JS, no build step
- Google Fonts: Anton, Newsreader, Inter, JetBrains Mono
- One IntersectionObserver for scroll reveals, one rAF loop for the cursor

## Running locally

Open `index.html` in any modern browser.

## Deploying

The page works as a static site. Drop it on any static host (GitHub Pages, Netlify, Vercel, Cloudflare Pages, or as a Shopify custom page).

For **GitHub Pages**: in this repo's settings, enable Pages on the `main` branch, root folder. Live URL becomes `https://bdaniels013.github.io/martywilson/`.

---

© Marty Wilson · Marine Artist · All Rights Reserved
