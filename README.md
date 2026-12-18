# nicole_christmas_2026

Christmas 2026 gift for Nicole, built from the Fandango receipt for our first date.

## Source facts (from the receipt)

- Movie: The Reaping — Friday, April 6, 2007, 5:25pm
- Theater: Century 16 Deer Park, 21600 W Field Parkway, Deer Park, IL 60010
- 2 Bargain tickets, $16.00 total (Fandango, emailed 3:47 PM that day)
- 20th anniversary of the first date: April 6, 2027

## Locked decisions

- One framed 18×24 movie poster titled **The Keeping**
- Art: AI-illustrated version of us from a real photo, "cinematic gold" style (dark, amber/gold light, film grain)
- Lower band: replica of the 2007 ticket + strip of the real receipt text
- Tone: heartfelt with a few inside jokes
- Output: print-ready 18×24 PDF at 300 dpi; print same-day (FedEx Office / Walgreens), frame from Target/Michaels
- Deadline: Christmas, Dec 25, 2026

## Approved design

**Layout (top → bottom):** credit line "A Clay & Nicole Production · In Theaters Since 2007" → illustrated art of us (~60%) with two blurbs ("Still the best $16 we ever spent." / "Two thumbs up. Twenty years running.") → THE KEEPING in tall gold serif caps + tagline "It started with two tickets." → billing block (Starring Clay and Nicole · Opened Friday, April 6, 2007 · 5:25 PM · Century 16 Deer Park · Admit Two · $16.00 + 1–2 inside-joke credits) → dark band with tilted 2007 ticket replica (left) and monospace receipt strip (right) → "Now playing: Year 20 · Anniversary showing April 6, 2027."

**Pipeline:** photo(s) → 4–6 AI-stylized "cinematic gold" options, user picks (fallback: stylize background/lighting only) → ticket as vector, receipt retyped in monospace → poster as 18×24in HTML → headless-browser PDF @ 300 dpi + PNG preview. Folders: `art/`, `poster/`, final `the-keeping-18x24.pdf`.

**Checks:** user approves likeness first; verify every receipt detail and spelling; 0.5in safe margin; no hairline gold text; PNG proof (optional 11×17 test print).

**Schedule:** Dec 17–18 photos + jokes, art picked → Dec 19 build + revise → Dec 20 final PDF → Dec 21–22 print (matte/satin) + buy frame → Dec 23 frame and wrap.

**Inputs needed from Clay:** 1–2 clear photos of us (2007-era ideal), 1–2 inside jokes.

## Implementation plan

1. **Inputs** — save photos to `art/source/`; record inside jokes in the billing-block copy below.
2. **Art options** — run the best photo through image editing with a fixed "painted cinematic movie poster, warm gold/amber key light, deep shadows, film grain, portrait 3:4" prompt; save 4–6 results as `art/options/option-N.png`; show all; Clay picks. If likeness fails after two rounds, switch to fallback (real photo + stylized background/grade).
3. **Upscale** — upscale the chosen art to ≥5400px wide → `art/final.png`.
4. **Ticket replica** — `poster/ticket.svg`: thermal-ticket look, perforated stub, text THE REAPING · FRI 04/06/07 · 5:25PM · CENTURY 16 DEER PARK · BARGAIN · ADMIT 2 · $16.00.
5. **Receipt strip** — `poster/receipt.html` fragment: Movie / Date / Time / Quantity / Where / Total Charged retyped verbatim in monospace on off-white.
6. **Poster page** — `poster/poster.html` at 18in × 24in (CSS `@page`), sections per approved layout, 0.5in safe margin, serif title font + condensed credit font (Google Fonts, embedded locally).
7. **Export** — headless Chromium → `the-keeping-18x24.pdf` plus `poster/preview.png`.
8. **Review loop** — Clay reviews preview; fix copy/layout; re-export.
9. **Final checks** — every receipt detail, names, spelling, safe margin, no hairline gold strokes.
10. **Handoff** — print instructions (FedEx Office/Walgreens, 18×24, matte or satin, "no scaling") and frame shopping note; update this README with status.

## Status (Dec 17)

- Steps 4–7 done with placeholder art: `poster/poster.html` (ticket + receipt built in as HTML/CSS; fonts in `poster/fonts/`), `poster/export.sh [../art/final.png]` → `the-keeping-18x24.pdf` (18×24in, gitignored, ~70 MB from grain) + `poster/preview.png`.
- Photos saved in `art/source/` (prom-kiss, deck, sunflower-selfie; all 768×1024 phone shots of framed prints).
- Inside jokes placed in billing block: "Also Starring Babecicle", "Special Effects by Butterflies in My Stomach", "Sequel greenlit the same night: 'So are we doing it again next Saturday?'".
- Art round 1: `art/options/option-1..4` (sunflower, prom kiss, deck, combined faces + kiss inset), from built-in GenerateImage (user-image-generation MCP was erroring).
- **Picked option 4.** Upscaled 4× with Real-ESRGAN (`realesrgan-x4plus`, macOS ncnn build from GitHub release v0.2.5.0) → `art/final.jpg` (3456×4608, q92).
- Layout reworked for option 4: art is a centered 13.8×18.4in panel with faded edges; blurbs moved to the sides; title over the lake below the kiss; billing/band shifted down.
- **Build:** `poster/export.sh ../art/final.jpg` → `the-keeping-18x24.pdf` + `poster/preview.png`. Avoid CSS `mask-composite` and SVG `mix-blend-mode` grain in `poster.html` — they render as black blocks in macOS Preview.
- **Print PDFs:** `posters/The-Keeping-sunflower-photo-18x24.pdf` and `posters/The-Keeping-deck-photo-18x24.pdf` (also in `~/Documents/` with the same two variants).
- **Two versions (Dec 18):** sunflower (`art/final.jpg` → `the-keeping-18x24.pdf`) and deck photo (`art/options/option-5-deck-combined.jpg` → `art/final-deck.jpg` → `poster/export.sh ../art/final-deck.jpg the-keeping-18x24-deck` → `the-keeping-18x24-deck.pdf`). Both copied to `~/Documents/The Keeping - 18x24 Poster (sunflower photo).pdf` and `(deck photo).pdf`.
- Real-ESRGAN must run from its own folder (`cd /tmp/esr`) or it segfaults finding models.
- Next: Clay picks a version (or prints both); print 18×24, matte/satin, no scaling; frame.

## 3D print companion

Ticket tree ornament lives in **`~/cursor_projects/3d_printing/projects/the-keeping-ticket-ornament/`** (`model.scad`, `exports/model.stl`). See that folder’s `notes.md` for print settings. Documents copy: `The Reaping - ticket ornament.stl` (re-copy from `exports/model.stl` if needed).

**Billing-block copy (draft):** Starring CLAY and NICOLE · Opened Friday, April 6, 2007 · 5:25 PM · Century 16 Deer Park, Deer Park, IL · Admit Two · $16.00 · [inside joke 1] · [inside joke 2]
