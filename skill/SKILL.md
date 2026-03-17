---
name: swipe-lab
description: Kevin Clavier's carousel content factory. Generate on-brand Instagram carousels for @kclavier's Next Chapter Coaching and Limits Fit. Scrape any creator's carousels for inspiration, extract knowledge + style, then generate ready-to-post 1080x1350 PNGs in Kevin's brand. Triggers on "swipe lab", "make me a carousel", "carousel for", "make carousels", "generate slides", "new carousel", or any request to create Instagram carousel content.
---

# Swipe Lab — Kevin Clavier's Carousel Factory

Generate on-brand carousels for @kclavier. Scrape creators for inspiration → generate carousels in Kevin's voice and brand.

## Quick Start

Just tell Claude what you want:

- **"Make me a carousel about why most men self-sabotage"** → generates it in your brand
- **"Swipe Lab — scrape @therealbrianmark and make 3 carousels from his topics"** → scrapes + generates
- **"Carousel about investing in yourself"** → pulls from your brand pillars
- **"Give me 5 carousels I can post this week"** → picks best topics + generates

## Kevin's Brand (Auto-Loaded)

All carousels automatically use Kevin's brand from `brand/kevin_brand.json`:
- **Colors:** Red accent (#C41E3A), dark/white alternating slides
- **Voice:** Direct, grounded, motivational but not hype-y
- **CTAs:** DM keywords (NEXT, INVEST, CHAPTER, READY, START)
- **Brands:** Next Chapter Coaching × Limits Fit
- **Tagline:** Reset. Release. Rewire.
- **Handle:** @kclavier on every slide

## The 7 Themes

| Theme | Code Name | Vibe | Best For |
|-------|-----------|------|----------|
| **Sketch Pad** | `sketch` | Hand-drawn whiteboard, warm off-white | Explainers, breakdowns |
| **Dark Mode** | `dark` | Near-black, red accents | Deep-dives, comparisons |
| **Clean Sheet** | `clean` | White, blue accents, minimal | Step-by-step, lists |
| **Gradient Wave** | `gradient` | Purple-blue gradient, frosted glass | Motivational, identity posts |
| **Black Card** | `blackcard` | Pure black, white text, NOTHING else | Hot takes, punchy opinions |
| **Apple Keynote** | `keynote` | Cinematic dark, glow effects | Premium reveals, dramatic stats |
| **Neon** | `neon` | Dark charcoal, cyan/magenta neon glow | Maximum visual interrupt |

**Default for Kevin:** Dark Mode or Clean Sheet (matches his feed aesthetic). Use Kevin's red (#C41E3A) as the accent color instead of theme defaults.

## How It Works

```
SCRAPE MODE:
  IG handle → scrape_carousels.py → screenshot every slide
           → Claude reads screenshots → extracts knowledge + topics
           → stored in knowledge/{handle}/

GENERATE MODE:
  Topic + Theme → write slides in Kevin's voice
                → generate HTML with Kevin's brand colors/fonts
                → Playwright screenshots at 1080x1350
                → ready-to-post PNGs in output folder
```

## File Locations

All files live inside `~/.claude/skills/swipe-lab/` after setup:

| What | Where |
|------|-------|
| This skill | `~/.claude/skills/swipe-lab/SKILL.md` |
| Kevin's brand config | `~/.claude/skills/swipe-lab/references/kevin_brand.json` |
| Scraper script | `~/.claude/skills/swipe-lab/scripts/scrape_carousels.py` |
| Renderer script | `~/.claude/skills/swipe-lab/scripts/render_carousel.py` |
| Theme configs | `~/.claude/skills/swipe-lab/templates/themes.json` |
| HTML templates | `~/.claude/skills/swipe-lab/templates/` |
| Pre-made carousels | `~/.claude/skills/swipe-lab/carousels/` |
| Generated output | `/tmp/carousel_output/` (or wherever specified) |

## Scrape a Creator

```bash
python3 scripts/scrape_carousels.py --handle "@creator" --output /tmp/creator_scrape
```

Claude will then read the screenshots and extract topics/knowledge you can turn into carousels.

## Generate a Carousel

1. Give Claude a topic: "carousel about setting boundaries"
2. Pick a theme (or let Claude choose based on content)
3. Claude writes slide-by-slide content in Kevin's voice
4. Generates HTML → screenshots with Playwright at 1080x1350
5. Opens PNGs for review

## Voice Rules (MANDATORY)

All carousel copy MUST sound like Kevin:
- Direct, grounded, no-BS. Not preachy, not hype-y.
- 8th grade conversational language
- Use: "Here's the thing", "The reality is", "Same method. Different stories."
- Content pillars: fitness transformation, mental rewiring, boundaries, self-worth, investing in yourself
- Every slide should feel like Kevin talking to a client 1-on-1
- Check: would Kevin post this on his feed? If it feels generic or motivational-poster-ish, rewrite it.

## Slide Design Rules

1. **4:5 ratio** (1080x1350) — maximum feed real estate
2. **No slide count limits** — content decides the length
3. **Bottom bar on EVERY slide** — red (#C41E3A) or dark (#111) with swipe teaser + counter + @kclavier
4. **Slide 1 stops the scroll** — bold statement, provocative question, or "honest question" hook
5. **Alternate dark/white slides** — matches Kevin's feed aesthetic
6. **Red accent dividers** — 80px wide, 4px tall
7. **Swipe teasers** — "it goes deeper →", "here's the fix →", "the truth →"

## Content Categories for Kevin

- **Physical Transformation** — body changes, discipline, gym commitment
- **Mental Rewiring** — self-sabotage, thermostat theory, identity shifts
- **Boundaries** — cutting toxic people, saying no, protecting your growth
- **Relationships** — how self-work improves partnerships
- **Business Growth** — as a byproduct of becoming a better man
- **Investing in Yourself** — coaching, community, environment > willpower
- **Client Wins** — transformation stories, testimonials
- **Month-by-Month Journeys** — timeline format showing progression

## Dependencies

- Python 3 + Playwright (for scraping + screenshot generation)
- Chrome profile logged into IG (`~/Library/Caches/ms-playwright/mcp-chrome-profile`)
- Fonts: Inter (loaded via Google Fonts in HTML — no install needed)

## Playwright Reference (IMPORTANT — read before scraping or rendering)

### Scrape Instagram (with logged-in Chrome profile)

```python
from playwright.async_api import async_playwright
import asyncio, os

async def scrape():
    async with async_playwright() as p:
        browser = await p.chromium.launch_persistent_context(
            user_data_dir=os.path.expanduser("~/Library/Caches/ms-playwright/mcp-chrome-profile"),
            headless=True,
            args=["--disable-blink-features=AutomationControlled"],
            user_agent="Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36"
        )
        page = await browser.new_page()
        await page.goto("https://www.instagram.com/someone/", wait_until="domcontentloaded", timeout=30000)
        await page.wait_for_timeout(4000)
        await page.screenshot(path="/tmp/screenshot.png")
        await browser.close()

asyncio.run(scrape())
```

**CRITICAL:** Always use `wait_until="domcontentloaded"` — NEVER `networkidle`. Instagram never finishes loading network requests, so `networkidle` will timeout every time.

### Render HTML slides to PNGs

```python
from playwright.async_api import async_playwright
import asyncio

async def render():
    async with async_playwright() as p:
        browser = await p.chromium.launch(headless=True)
        page = await browser.new_page(viewport={"width": 1080, "height": 1350})
        await page.goto("file:///path/to/slides.html", wait_until="domcontentloaded")
        await page.wait_for_timeout(2000)
        slides = await page.query_selector_all(".slide")
        for i, slide in enumerate(slides, 1):
            await slide.screenshot(path=f"/tmp/output/slide_{i}.png")
        await browser.close()

asyncio.run(render())
```

### Chrome profile location
`~/Library/Caches/ms-playwright/mcp-chrome-profile`

### If Instagram scraping fails
Session expired. Tell the user to re-login:
```bash
npx playwright open --user-data-dir ~/Library/Caches/ms-playwright/mcp-chrome-profile https://instagram.com
```
Log in, close the browser. Then scraping works again.
