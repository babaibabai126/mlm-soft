# GYO MLM Software

**Grow your network. Grow your income.** — a binary-network marketing platform UI.

Single self-contained `index.html` (mobile + desktop, no build step, no dependencies). Open it directly, or deploy it to any static host.

## Features (v3 redesign)
- **Member portal** — dashboard (wallet, KPIs, quick actions, earnings chart, income donut, binary cap, rank progress, announcements), binary genealogy tree, sponsor line, income statement, wallet + payout requests, **Team/Downline** directory, profile (KYC stepper, bank/docs, referrals), **Settings** page.
- **Admin back office** — dashboard (live KPIs, joinings chart, income mix, binary closing, activity timeline), members (search + filters, **Add / Edit / Delete member**, KYC, block), payouts (approve/reject/mark paid), reports (top earners, CSV export), plan settings (compensation, 20 levels, rewards, payout rules), audit log, **announcements/broadcast**.
- **CRUD** — logout, edit, delete everywhere (member edit-profile, change PIN, delete account; admin add/edit/delete member).
- **UX** — dark mode toggle, ripple + hover + page-transition effects, animated count-up KPIs, floating action button, bottom-sheet modals on mobile, segmented controls, toggle switches, touch targets ≥44px, fully responsive.


## Demo credentials
- Member: `M100001` / `1234`
- Admin: `admin` / `admin` (toggle the role on the login card)

State is saved in the browser's `localStorage` (key `gyo_mlm_v2`). Use **Reset demo data** on the login screen to re-seed.

## Deploy

This is a static site — no build, no server. Pick one:

### A) GitHub + Vercel (recommended)
```bash
# from this folder
git init
git add .
git commit -m "GYO MLM Software"
git branch -M main
git remote add origin https://github.com/<YOUR_USER>/gyo-mlm.git
git push -u origin main
```
Then on [vercel.com](https://vercel.com) → **New Project** → **Import** the repo → **Deploy**.
Vercel auto-detects static HTML and serves `index.html`. Live URL ≈ `https://gyo-mlm.vercel.app`.

### B) Vercel CLI
```bash
npm i -g vercel
cd this-folder
vercel          # preview deploy
vercel --prod   # production
```

### C) Any other static host
Drop `index.html` onto **Netlify Drop**, **Cloudflare Pages**, or push to a repo and enable **GitHub Pages**.

## What's inside
- `index.html` — the whole app (member portal + admin back office, income engine, genealogy, wallet, payouts, reports, plan settings, audit log).
- `vercel.json` — minimal static config + short cache.
- `.gitignore` — keeps deploy artefacts out of git.
