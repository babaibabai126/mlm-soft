# Matrik MLM

A mobile-first MLM (network marketing) member portal + admin back office implementing a **binary + 20-level repurchase** compensation plan with a ₹1,000 joining fee.

Built from the PRD `MLM Software PRD.docx` (@Matrik, Nov 2026). Delivered as a **single self-contained HTML file** — no build step, no backend, no external dependencies. Open `index.html` in any browser (phone, tablet, or desktop).

## Income plan (engine implements these exactly)

| Income | Rule | Paid when |
|---|---|---|
| Joining fee | ₹1,000 per new member | Member registers |
| Direct sponsor | 20% of joining fee (₹200) | Sponsor's direct join |
| Binary 1:1 | 10% of matched joining value, daily cap ₹10,000, carry-forward on both sides | Left & right legs match |
| Level repurchase | Levels 1–20, % of B.V. (20/10/10/8/7/6/5/4/2/1×11) | Downline repurchases |
| Reward on joining | 1000/1000 → ₹10K, 2000/2000 → ₹20K, 5000/5000 → ₹30K | Both legs reach milestone |

All money stored as integer paise. Wallet ledger is append-only. Income runs are idempotent.

## Demo logins

| Role | Username | Password |
|---|---|---|
| Member | `M100001` | `1234` |
| Admin  | `admin`   | `admin` |

The seed data has a 13-member demo binary tree, wallet balances, payout requests, and audit history so every screen shows real numbers.

## Member portal (mobile bottom nav)
- **Registration** — sponsor ID + left/right placement, ₹1,000 joining, auto binary placement
- **Dashboard** — wallet, earnings, left/right team, carry-forward, daily-cap progress, rank, referral link
- **Genealogy** — binary tree (3 levels, tap to drill in) + sponsor line (20 levels) + level table
- **Income reports** — per type (direct / binary / level / reward) with date, source member, amount
- **Wallet & payouts** — ledger, ₹500 min withdrawal, payout request with admin charge + TDS breakdown
- **Profile & KYC** — PAN, bank, IFSC, account, ID upload, approval status

## Admin back office (sidebar / drawer)
- **Dashboard** — members, turnover, income paid, payouts, 7-day joining chart, "Run Binary Closing"
- **Member management** — search, KYC filter, view / approve-reject KYC / block-unblock
- **Plan settings** — every %, cap, level table, reward milestones, payout rules (editable, audit-logged)
- **Payout management** — approve / reject / mark paid, CSV payment sheet export
- **Reports** — turnover vs payout ratio, income-by-type chart, top earners, Excel/CSV export
- **Audit log** — every plan change, KYC, block, payout action with actor + time

## Tech
- Single HTML file, ~104 KB, inline CSS + vanilla JS
- localStorage-backed (data persists across refreshes)
- Reset demo data: `MLM.resetDB()` in the browser console
- Mobile-first responsive (tested at 390×844 viewport)

## Run locally
Just open `index.html`. Or serve it:
```bash
python3 -m http.server 8000
# visit http://localhost:8000
```

## Deploy free on GitHub Pages
1. Push this folder to a GitHub repo.
2. Repo → Settings → Pages → Source: `main` / root → Save.
3. Live at `https://<username>.github.io/<repo>/`.

## Deploy on Vercel (one click or one command)
The folder ships with `vercel.json` (static site, clean caching) — no build step needed.

**Option A — GitHub import (zero terminal work):**
1. Push to GitHub first (`bash push.sh`).
2. Open https://vercel.com/new → pick your GitHub → select the repo → **Deploy**.
3. Vercel auto-detects the static `index.html`. Live in ~10 s.

**Option B — Vercel CLI (browser login, no token pasted anywhere):**
```bash
bash deploy-vercel.sh      # guides you through 'npx vercel login' + 'npx vercel --prod'
```
First run opens a browser tab to verify login; subsequent deploys are instant. The live URL is printed at the end.

## Notes from the PRD
- The 20% sponsor + 83% level + 10% binary can reach **113% of B.V.** in the extreme case — flagged in the Plan Settings UI for the client's accountant to check against product margin.
- Reward ladder above ₹30K (up to ₹1 Cr) is **not built** until the client gives the full step table.
- TDS, PAN collection and GST treatment to be confirmed with the client's accountant.
- This is a working prototype/demo. Before real-money launch, pair it with: a real DB (PostgreSQL/MySQL) for the wallet ledger + binary tree transactions, KYC verification, a payment gateway (Razorpay-style), and legal review (Prize Chits & Money Circulation Schemes (Banning) Act 1978; Consumer Protection (Direct Selling) Rules 2021).
