# PROof — PRO License Register

**PROof** is a free, single-page web app for US bars, restaurants, live-music venues, DJ/karaoke spots, sports bars and gyms that manage **ASCAP · BMI · SESAC · GMR** music licenses across one or more locations.

It runs entirely in your browser. No account, no server, no uploads, no paid APIs — every record stays in your device's `localStorage` (or you can export it as JSON).

## What it does

1. **Free 5-question PRO Risk Checker** — answer five quick questions (venue type, live music/DJ/karaoke, TV/sports broadcasts, background music source, number of locations) and get:
   - the PROs to verify (ASCAP, BMI, SESAC, GMR),
   - color-coded risk flags (e.g. playing a personal Spotify/Apple Music account in a business),
   - a one-click jump into the License Register, or "Add this venue to the register" pre-filled from your answers.
   - Prominent disclaimer: *Informational tool only — not legal advice. Verify coverage directly with each PRO.*

2. **Multi-location × PRO Register** — a single matrix of every location × every PRO:
   - Add / edit / delete locations (name, address/city, venue type, capacity or sq ft).
   - Pre-seeded with one clearly marked `[DEMO]` sample location and a 1-click **Clear demo / Start fresh** button.
   - Per location × PRO: **Status** (Active, Pending, Renewal Soon, Expired, Not Needed, Unknown), License/Account #, Annual Fee, Renewal Date, Account contact/notes.
   - Color-coded status badges and **urgent renewal alerts** at ≤90 / ≤60 / ≤30 / ≤7 days (and overdue).

3. **Proof of Coverage (1-page printable sheet)** — pick one location or All Locations and get a clean, timestamped summary:
   - business/venue name, active license count, PROs covered, next renewal,
   - coverage matrix (multi-location) and per-location tables with license IDs, renewal dates and notes,
   - footer: *Prepared locally — not an official PRO certificate* + disclaimer + signature lines.
   - **Print / Save as PDF** uses `window.print()` with print CSS that hides the app and fits the sheet to letter paper. A **Copy text summary** button covers mobile apps where printing is blocked.

4. **Fee Ledger & `.ics` Renewal Calendar**
   - Total annual license spend (active + renewal soon), ≈ monthly figure, pending amount, breakdown by PRO and by location, upcoming renewals list.
   - **Export renewal reminders (`.ics`)** — one calendar event per active license renewal with four `VALARM` reminders at 90 / 60 / 30 / 7 days before. Opens in Apple Calendar, Google Calendar and Outlook with zero server.

5. **Data safety & feedback**
   - Everything is saved in `localStorage` under the key `proof_license_register_v1`.
   - **Export JSON backup / Import JSON restore** in the footer (restore asks for confirmation before replacing data).
   - Subtle **Feedback** modal: category chips + message + copy button (clipboard with an `execCommand` fallback and manual-select fallback). Set `FEEDBACK_ENDPOINT` in `index.html` to a form/Worker endpoint to enable one-click sending; while it is empty, feedback is copy-only. No personal email is exposed anywhere in the page.
   - Pricing preview teaser: *Free: 1 location · Pro: $19/mo unlimited locations — Coming Soon*. No checkout or fake payment flow.

6. **English by default with a clean `EN / KO` toggle** — the whole interface is translated; your language choice is saved.

## How to use it

Open the hosted page (GitHub Pages) — or run it locally by opening `index.html` in any modern browser. Nothing else is needed: no build step, no dependencies, no network requests.

## Run / deploy (GitHub Pages)

This folder is ready to publish:

```bash
# 1) create a public repo and push this folder
gh repo create <your-account>/proof-license-register --public --source . --push

# 2) turn on GitHub Pages from the main branch root
gh api -X POST repos/<your-account>/proof-license-register/pages \
  -f 'source[branch]=main' -f 'source[path]=/'

# 3) live at https://<your-account>.github.io/proof-license-register/
```

Or simply run `./deploy.sh <your-account>` (edit `REPO` inside if you prefer another name).

## Privacy

All data you enter stays on your device in `localStorage`. Nothing is uploaded, and there is no analytics or tracking script. The page loads no external fonts, images or APIs.

## Disclaimer

PROof is a record-keeping and reminder tool. It is **not legal advice** and does not enter into, negotiate or interpret licenses for you. Requirements and fees are set by ASCAP, BMI, SESAC and GMR — always verify coverage directly with each PRO. *Prepared locally — not an official PRO certificate.*
