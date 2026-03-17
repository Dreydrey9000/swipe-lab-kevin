# Swipe Lab — @kclavier Carousel Factory

Generate on-brand Instagram carousels for Next Chapter Coaching and Limits Fit.

Say **"Swipe Lab"** to Claude Code and tell it what you want. That's it.

---

## Setup (one time)

Open Terminal, navigate to this folder, and run:

```bash
bash setup.sh
```

That's it. This does everything:
- Installs Playwright (the tool that screenshots your slides)
- Copies the skill, scripts, templates, and brand config into Claude Code
- Opens Instagram in a browser — log in, then close it (saves your login for scraping)

**If Instagram scraping stops working later:** Sessions expire. Run this to re-login:
```bash
npx playwright open --user-data-dir ~/Library/Caches/ms-playwright/mcp-chrome-profile https://instagram.com
```

---

## How to Use

Open Claude Code and talk to it:

| Say this | Get this |
|---|---|
| "Swipe Lab — carousel about boundaries" | On-brand carousel about setting boundaries |
| "Make me 3 carousels for this week" | 3 carousel sets, topics picked for you |
| "Scrape @therealbrianmark and make carousels from his topics" | Scrapes creator → generates in YOUR brand |
| "Carousel about why most men self-sabotage" | 8-10 slide carousel, ready to post |
| "Black Card carousel — hot take about discipline" | Punchy, minimal, black background |

Claude handles everything: writes the copy in your voice, picks your brand colors, generates the slides as PNGs, and opens them for you.

---

## How It Works

```
  YOU: "Make me a carousel about self-sabotage"
                    │
                    ▼
           ┌────────────────┐
           │   Claude Code   │
           │  reads SKILL.md │
           │  + your brand   │
           └───────┬────────┘
                   │
       ┌───────────┼───────────┐
       ▼           ▼           ▼
 ┌──────────┐ ┌──────────┐ ┌──────────┐
 │  Brand   │ │  Theme   │ │  Voice   │
 │  Colors  │ │  (pick   │ │  Rules   │
 │  + CTAs  │ │  from 7) │ │          │
 └────┬─────┘ └────┬─────┘ └────┬─────┘
      └─────────────┼────────────┘
                    ▼
           ┌────────────────┐
           │  Writes HTML   │
           │  slides with   │
           │  your branding │
           └───────┬────────┘
                   ▼
           ┌────────────────┐
           │  Playwright    │
           │  screenshots   │
           │  1080 x 1350   │
           └───────┬────────┘
                   ▼
           ┌────────────────┐
           │  PNGs ready    │
           │  to post on IG │
           └────────────────┘
```

### Scrape Mode

```
  "Scrape @someone and make carousels from their content"
                    │
                    ▼
           ┌────────────────┐
           │  Playwright     │──▶ Opens their IG profile
           │  (your login)   │──▶ Screenshots every carousel slide
           └───────┬────────┘
                   ▼
           ┌────────────────┐
           │  Claude reads   │──▶ Extracts topics, hooks, structure
           │  the screenshots│
           └───────┬────────┘
                   ▼
           ┌────────────────┐
           │  Generates      │──▶ Same topics, YOUR brand,
           │  new carousels  │    YOUR voice, YOUR colors
           └────────────────┘
```

---

## What's In This Folder

```
swipe-lab/
├── README.md                  ← You're here
├── setup.sh                   ← Run this once. Installs everything.
│
├── skill/
│   └── SKILL.md               ← THE SKILL — Claude reads this automatically
│
├── brand/
│   └── kevin_brand.json       ← Your brand config (colors, voice, CTAs)
│                                 Edit this to update your brand.
│
├── scripts/
│   ├── scrape_carousels.py    ← Scrapes any IG creator's carousels
│   └── render_carousel.py     ← HTML → 1080x1350 PNGs
│
├── templates/
│   ├── themes.json            ← All 7 theme color configs
│   ├── apple_keynote.html
│   ├── sketch_pad_and_black_card.html
│   └── dark_mode_clean_sheet_gradient.py
│
└── carousels/                 ← 3 ready-to-post carousels
    ├── carousel_1/            ← "The Year That Changes Everything" (10 slides)
    ├── carousel_2/            ← "What Investing In Yourself Looks Like" (8 slides)
    └── carousel_3/            ← "Can't Receive What You Don't Think You Deserve" (9 slides)
```

---

## Your Brand

Stored in `brand/kevin_brand.json`. Claude reads this every time it makes a carousel.

| Element | Value |
|---|---|
| Handle | @kclavier |
| Brands | Next Chapter Coaching, Limits Fit |
| Accent Color | Red (#C41E3A) |
| Slides | Alternating dark (#0a0a0a) / white (#ffffff) |
| Voice | Direct, grounded, no-BS. Not preachy. |
| Tagline | Reset. Release. Rewire. |
| DM Keywords | NEXT, INVEST, CHAPTER, READY, START |
| Audience | High-performing men, 25-45 |

Want to change something? Edit `brand/kevin_brand.json`. Changes apply immediately.

---

## 7 Carousel Themes

| Theme | Best For |
|---|---|
| **Sketch Pad** | Explainers, breakdowns, "let me draw this out" |
| **Dark Mode** | Deep-dives, comparisons, bold statements |
| **Clean Sheet** | Step-by-step, lists, educational |
| **Gradient Wave** | Motivational, identity posts |
| **Black Card** | Hot takes, punchy opinions, raw |
| **Apple Keynote** | Premium reveals, dramatic stats |
| **Neon** | Maximum visual interrupt, trending aesthetic |

Tell Claude which theme you want, or let it pick based on your topic.

---

## The 3 Ready-to-Post Carousels

Already in `carousels/` as 1080x1350 PNGs. Upload to IG.

1. **"The Year That Changes Everything"** — 10 slides. Month-by-month transformation journey.
2. **"What Investing In Yourself Looks Like"** — 8 slides. Hard truths format.
3. **"Can't Receive What You Don't Think You Deserve"** — 9 slides. Self-sabotage psychology + fix.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| Claude doesn't know Swipe Lab | Run `bash setup.sh` again — it copies the skill into Claude Code |
| PNGs aren't generating | Run `pip3 install playwright && python3 -m playwright install chromium` |
| Instagram scraping fails | Re-login: `npx playwright open --user-data-dir ~/Library/Caches/ms-playwright/mcp-chrome-profile https://instagram.com` |
| Slides look wrong | Fonts load from Google Fonts — make sure you have internet |

