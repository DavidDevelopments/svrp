# Central Reserve Bank of San Andreas (`bucky-reserve`)
## Enterprise Banking, Dynamic Credit, Progressive Wealth Tax & Petroleum Marketplace Intelligence
### Version 2.8.0 — Complete Technical & Administration Manual

---

## 1. System Overview

**`bucky-reserve`** is a central banking and macroeconomic management resource for FiveM (built natively for **QBCore** and compatible frameworks such as Qbox). It transitions a FiveM server's economy away from uncontrolled currency printing into an authentic, closed-loop financial system governed by a liquid **Central Reserve Pool**.

The resource integrates with **`bucky-fuel`** to provide an enterprise-grade **Marketplace & Commercial Fuel Station Intelligence Dossier**, featuring a cinema-grade Netflix-style title card interface, certified valuation appraisals, operational telemetry, and infrastructure upgrade trees.

---

## 2. Core Architecture & Features

```
                                  ┌──────────────────────────┐
                                  │   Central Reserve Pool   │
                                  │  (Config.StartingReserve)│
                                  └─────────────┬────────────┘
                                                │
                 ┌──────────────────────────────┼──────────────────────────────┐
                 ▼                              ▼                              ▼
      ┌─────────────────────┐        ┌─────────────────────┐        ┌─────────────────────┐
      │  Government Payroll │        │   Commercial Loans  │        │   Wealth Tax Inflow │
      │  (Police, EMS, etc) │        │ (Credit 300 – 850)  │        │  (5% to 30% Brackets)│
      └─────────────────────┘        └─────────────────────┘        └─────────────────────┘
                 │                              │                              │
                 └──────────────────────────────┼──────────────────────────────┘
                                                ▼
                                  ┌──────────────────────────┐
                                  │   NUI Tablet Dashboard   │
                                  │  (GPU-composited, Vue 3) │
                                  └──────────────────────────┘
```

### A. Central Bank Reserve (Vault Liquidity Pool)
* All citizen and business loan disbursements are drawn directly from the Central Reserve balance. The balance check and the deduction happen in one database statement, so simultaneous loans can never overdraw the Reserve.
* Loan repayments, accumulated interest, municipal fees, and collected progressive wealth taxes are deposited back into the Reserve pool.
* Staff monitor real-time inflows, outflows, and reserve health through the NUI tablet; admins adjust the balance with `/rbiadd` and `/rbiremove`.

### B. Non-Invasive Government Payroll Automation
* Standard QBCore salary handlers print currency out of thin air on every paycheck cycle.
* `bucky-reserve` patches `QBCore.Shared.Jobs` **in memory only** at startup (no qb-core files are touched), setting the configured public-sector salaries to zero for QBCore's internal timer, and pays the real salaries out of the Central Reserve on its own schedule.
* If the Reserve is at or below `Config.GovernmentPayroll.AlertThreshold` after a payroll run, online RBI staff get an in-game alert (and a Discord alert if a webhook is configured).

### C. Dynamic Credit Scoring System (Scores 300 – 850)
* Every citizen has a persistent credit profile (`rbi_credit_scores`, history in `rbi_credit_logs`).
* Scores move with behaviour:
  * Repayment milestones at 25 / 50 / 75% repaid (+1, or +2 for loans of $500k+).
  * Full repayment (+5, or +10 for loans over $500k).
  * A billing cycle with no payment: 5% penalty on the balance and −5 score.
  * Loan seizure by staff: −200.
* Each tier sets the **weekly** interest rate and the loan limit (defaults shown):
  * **Poor (300–499)**: 12% / week, $500k limit.
  * **Fair (500–599)**: 8% / week, $1.5M limit.
  * **Good (600–699)**: 5% / week, $3.0M limit.
  * **Very Good (700–799)**: 3% / week, $6.0M limit.
  * **Excellent (800–850)**: 2% / week, $10.0M limit. At 850, each fully repaid loan adds a permanent +5% limit bonus (max +50%, capped at `Config.MaxLoanLimitAfterRevision`).
* **Billing cycles**: players choose 3-day or weekly billing. Each cycle charges the tier rate scaled to the cycle length (3-day billing = 3/7 of the weekly rate). The dashboard's loan calculator uses the same rates, so the quote matches what is charged.
* **Custom loans** (staff-approved, with a stated reason) are billed weekly and accrue 1.5% compound interest daily at midnight.

### D. Progressive Wealth Tax & Auditing
* Designed to curb hyperinflation by taxing ultra-wealthy citizens on a recurring basis.
* Players whose total wealth (bank + savings accounts, crypto excluded) reaches the lowest bracket get a one-time consent popup. After consenting, tax is collected every `Config.WealthTax.CheckInterval`, from online or offline players, and never takes a balance below zero.
* Default brackets (`Config.WealthTax.Brackets`; labels on receipts are generated from these):
  * **$50M – $100M**: 5%
  * **$100M – $250M**: 10%
  * **$250M – $1B**: 15%
  * **$1B+**: 30%
* Every collection is written to the ledger and can post a Discord receipt.

### E. Commercial Marketplace & Station Intelligence Dossier
* Full interactive catalog of all 26 commercial fuel stations across San Andreas.
* **Netflix-Style Blended Hero Banner**:
  * 560px cinematic banner with 16:9 photography framing overhead canopies, fuel pumps, signage, and sky.
  * Clean, non-destructive gradient scrims ensuring high image exposure and crisp typography.
  * Dedicated dark glass console bar framing certified valuations and quick-action buttons.
* **Certified 4-Factor Valuation Model**:
  1. *Commercial Land & Zoning (35%)*: Prime highway/arterial corridor real estate.
  2. *Dispenser Islands & Pump Hardware (25%)*: Multi-Product Dispensers with digital telemetry.
  3. *Subterranean Storage Reservoir (20%)*: Double-walled environmental containment.
  4. *Strategic Transit & Arterial Goodwill (20%)*: Commuter traffic volume and market capture.
* **Operational Telemetry Grid**:
  * Estimated Daily Fuel Volume (`L / day`).
  * Estimated Gross Revenue (projected against the $2.10/L benchmark).
  * Retail Net Margin Yield (percentage ROI and daily net profit).
  * Weekly RBI Commercial Municipal Tax Bracket (`/ wk`).
* **Hardware Capability Tree**:
  * Multi-tier upgrade tracking for Pumps, Subterranean Tanks, Margin Surcharges, and Fleet Tankers.
* **Instant Actions**:
  * *Set In-Car GPS Waypoint*: Marks the station on the vehicle's radar.
  * *Contextual Financing*: One-click launcher that pre-fills the RBI commercial loan application with the exact station valuation.

---

### F. Mint Register (Admin Money Audit)
Every time staff create or destroy money with an admin command, it is written to the `rbi_mint_log` table (created automatically). RBI staff see it in the **Mint register** tab under *Central bank*.

* **Watched:** `/givemoney`, `/setmoney`, `/removemoney` (add more in `Config.MintAudit.Commands`), plus `/rbiadd` and `/rbiremove` for the reserve. Commands run from the server console / txAdmin live console are logged as "Server console".
* **Recorded:** issuer (character, citizen ID, FiveM name, license), recipient, account (cash/bank/crypto/reserve), amount, balance before and after, and the exact command typed. The license is kept in the database and Discord alert only, never sent to the dashboard.
* **How:** qb-core's `QBCore:Server:PreCommandExecution` (issuer) is matched with `QBCore:Server:OnMoneyChange` (the actual change). No qb-core edits needed; both are server-only events clients cannot trigger.
* **Other admin menus:** call `exports['bucky-reserve']:MarkIssuer(adminSrc, targetSrc, 'bank', 'note')` right before they change the money. Changes whose reason contains a word from `Config.MintAudit.FlagReasons` are logged as "Unattributed".
* **Tamper-proof in-city:** there is no delete or edit path in the dashboard or any net event.
* **Discord:** set `Config.MintAudit.DiscordWebhook` in `server/config_secrets.lua` (private owner channel).

## 3. Installation Guide

### Step 1: Resource Placement
Place `bucky-reserve` and `bucky-fuel` inside your server's resources folder:
```
resources/
└── [bucky-scripts]/
    ├── bucky-reserve/
    └── bucky-fuel/
```

### Step 2: Database
**`bucky-reserve` creates and migrates all of its tables automatically on startup** and seeds the Reserve with `Config.StartingReserve`. No manual import is needed.

Its tables are `rbi_account`, `rbi_loans`, `rbi_loan_transactions`, `rbi_credit_scores`, `rbi_credit_logs`, `rbi_tax_logs`, `rbi_wealth_tax_consent` and `rbi_economy_snapshots`. If you prefer to create the schema by hand, `bucky-reserve/rbi.sql` and `bucky-reserve/rbi_tax_logs.sql` are optional and safe to re-run (they never drop data).

For `bucky-fuel`, import `bucky-fuel/sql/install.sql` (creates `bucky_fuel_stations` and `bucky_fuel_employees`).

### Step 3: Server Configuration (`server.cfg`)
`oxmysql`, `qb-core` and `qb-target` must start first:
```cfg
ensure oxmysql
ensure qb-core
ensure qb-target

# Bucky Economy Suite
ensure bucky-fuel
ensure bucky-reserve
```
> The teller NPC is registered through `exports['qb-target']`. With `ox_target`, it only works if your setup provides the `qb-target` export compatibility layer.

---

## 4. File Configuration Manual

### File 1: `bucky-reserve/config.lua` (Shared Settings)
Every option is commented in the file itself. Summary:

| Setting | Default | What it does |
| :--- | :--- | :--- |
| `Config.Debug` | `false` | Verbose console logging. Keep off on a live server. |
| `Config.Job` | `rbi`, grades 0–4 | The bank's staff job: name, label, teller ped model, grades, and `chairmanGrade` (may delete ledger entries). |
| `Config.AllowedJobs` | `government = 1` | Other jobs with staff access, and the minimum grade. The bank job always has access. |
| `Config.EnableLoginCode` | `true` | Allows the dashboard "Staff Access" code login (the code lives in `config_secrets.lua`). Limited to 5 attempts per minute per player. |
| `Config.DailyLoanLimit` | `3` | Max auto-approved loans per player per 24h (`/rbinolimit` exempts a player). |
| `Config.TargetLocation` / `TargetHeading` | Office | Teller NPC position. |
| `Config.Teleports` | Street ↔ office | `[E]` teleport pair for the office entrance. |
| `Config.StartingReserve` | `500000000` | Initial Reserve, seeded once on first start. Use `/rbiadd` / `/rbiremove` afterwards. |
| `Config.GovernmentPayroll` | on, 10 min, police + ambulance | Reserve-funded salaries: `Enabled`, `Interval` (ms), `Jobs`, `AlertThreshold`. |
| `Config.CreditTiers` | 5 tiers | Score bands → weekly `interestRate` and `loanLimit`. |
| `Config.MaxLoanLimitAfterRevision` | `15000000` | Cap on the 850-score limit bonus. |
| `Config.MinLoanAmount` | `5000` | Smallest loan (standard or custom). |
| `Config.RevisionBonus` | `0.05` | Limit bonus per fully repaid loan at 850 score. |
| `Config.WealthTax` | on, weekly | `Enabled` (off = no popups, no collection), `CheckInterval` (seconds), `Brackets`, `LogoURL` for Discord. |
| `Config.UseSavingsAccounts` | `true` | Count qb-banking savings (`bank_accounts` table) toward wealth. Turn off if you don't run qb-banking. |
| `Config.FuelIntegration` | on | `Enabled`, `TableName` (bucky-fuel's stations table), `Categories`, and the 26 `Stations` (name, price, coords, image). |

---

### File 2: `bucky-reserve/server/config_secrets.lua` (Server-Only Secrets)
> 🔒 **Security Notice**: This file is declared strictly as a `server_script` in `fxmanifest.lua`. Connecting game clients cannot view or download this file.

```lua
-- Staff login code for the NUI dashboard (at least 6 characters).
-- It ships blank, and the staff login stays locked until you set one.
Config.LoginCode = ""

-- Discord webhook for wealth tax receipts and Reserve alerts (blank = disabled)
Config.WealthTax.DiscordWebhook = ""
```

Or keep the values out of the resource folder altogether. Lines in `server.cfg` win over this file:

```cfg
set bucky_reserve_login_code "your-code"
set bucky_reserve_tax_webhook "https://discord.com/api/webhooks/..."
set bucky_reserve_mint_webhook "https://discord.com/api/webhooks/..."
```

Use `set`. `setr` and `sets` send the value to players.

---

### File 3: `bucky-fuel/config.lua` (Fuel & Upgrades Engine)
`bucky-fuel` has its own config: fuel consumption (`Config.GlobalFuelConsumptionMultiplier`), pricing (`Config.DefaultFuelPrice`, `Config.WholesaleFuelPrice`), jerry cans, the upgrade trees (`Config.Upgrades`), and its own station list. If you change a station's price in `bucky-fuel`, update the same station in `bucky-reserve`'s `Config.FuelIntegration.Stations` so the Marketplace shows the same figure.

---

## 5. Administrative Commands & Permissions

The dashboard is opened by targeting the teller NPC (`Config.TargetLocation`). All commands below require the QBCore `admin` permission.

| Command | Arguments | Description |
| :--- | :--- | :--- |
| `/rbiadd` | `[amount]` | Adds money to the Central Reserve (logged as World Bank interest). |
| `/rbiremove` | `[amount]` | Removes money from the Central Reserve (logged as a World Bank FD payment). |
| `/rbijob` | `[id]` | Gives a player the bank job at grade 0. |
| `/payrollnow` | `[id]` (optional) | Runs one Government Payroll cycle now for everyone on duty in a Reserve-paid job, or just that player. Same pay, Reserve deduction and ledger entries as the timer. |
| `/rbinolimit` | `[id]` | Toggles a player's exemption from the daily loan limit (until restart). |
| `/duenow` | `[id]` | Collects a consenting player's wealth tax immediately. |
| `/revoketax` | `[id]` | Revokes a player's wealth tax consent. |
| `/removelog` | `[logId]` | Deletes one ledger entry. |
| `/removemoney` | `[id] [type] [amount]` | Removes money from a player without writing a ledger entry. |

**In the dashboard**: RBI staff approve/deny loan requests and send reminders, seize or forgive loans, track players, send tax notices, and view the Economy, Accounts and Payroll tabs. Deleting ledger entries requires the Chairman grade (`Config.Job.chairmanGrade`) or admin. Resetting the economy graph requires admin.

**Keys**: `Escape` returns from a station dossier to the grid, or closes the tablet.

### Server exports for other resources

Other Bucky scripts move money through the Reserve only with these exports, so every movement is written to the ledger (`rbi_tax_logs`). Amounts are whole dollars.

| Export | Returns | Description |
| :--- | :--- | :--- |
| `DepositToReserve(amount, reason, citizenid?, name?)` | `true` or `false, err` | Adds to the Reserve and logs `+amount` with `reason` as the source. |
| `WithdrawFromReserve(amount, reason, citizenid?, name?, allowNegative?)` | `true` or `false, err` | Takes from the Reserve. Refuses with `insufficient_reserve` unless `allowNegative` is true. The balance check and deduction are one statement. |
| `GetReserveBalance()` | number | Current Reserve balance. |
| `RegisterPayrollJob(jobName, salaries)` | `true`/`false` | Puts another resource's job on the Reserve payroll, e.g. `{ ['0'] = 60, ['1'] = 90 }`. That resource keeps the job's qb-core payments at 0 and restores them if bucky-reserve stops. Don't also list the job in `Config.GovernmentPayroll.Jobs`. |
| `UnregisterPayrollJob(jobName)` | `true`/`false` | Takes that job off the Reserve payroll. |
| `LogTax(citizenid, name, amount, source)` | – | Ledger entry only; the balance is not changed. |

---

## 6. Performance & CEF GPU Standards

In FiveM's Chromium Embedded Framework (CEF), poorly configured styles can cause CPU rasterization traps and framerate drops. `bucky-reserve` follows these rules:

1. **Zero `backdrop-filter: blur(...)`** and no animated filters. Blur forces CEF to read the frame back to the CPU; every surface is a pre-calculated gradient instead.
2. **Transform / opacity / SVG-stroke animation only.** Page and modal transitions, the sliding sidebar highlight, count-up figures, the ticker and chart sweeps never trigger layout. The full-screen `#app` layer is never GPU-promoted (a permanently promoted full-screen NUI layer flickers in FiveM).
3. **Hand-built SVG charts** (GDP area, reserve sparkline, tax donut, contributor bars, credit gauge, health rings). Chart.js was removed: about 200 KB lighter and no canvas redraws.
4. **Containment & off-screen skipping**: table rows use `content-visibility: auto`, so only visible rows are laid out and painted. The scroll container uses `contain: layout paint`.
5. **Frame-rate independent smooth scrolling**: a single time-based `requestAnimationFrame` loop eases toward the target, so scrolling feels the same at 30 or 144 FPS. Hover effects pause while it glides and the loop stops when idle.
6. **Entrances**: page sections and cards rise in with pure CSS on mount; long lists (ledger rows, station cards, timelines) reveal as they scroll into view via `IntersectionObserver` (no scroll listeners, no idle cost).
7. **Lazy pages**: every tab is created only when opened and removed when you leave it; the whole UI is removed from the page when the tablet closes. The economy auto-refresh and the clock only run while they are on screen.
8. **Resolution scaling**: sizes are in `rem` on a root size tied to the screen width, so the terminal looks the same from 1366×768 to 1440p.
9. **Light assets**: the 26 station photos are WebP (≈4 MB total). CDN libraries (Vue, Font Awesome) are version-pinned.

**Server side**:
* The dashboard's economy statistics are cached for 30 seconds and shared by all viewers. The dashboard and the Economy tab's auto-refresh no longer run 7+ aggregate queries per request; loan and reserve changes clear the cache immediately.
* After an action (repay, apply, approve…) the dashboard refreshes in place, keeping your current tab and scroll position.
* Startup migrations run in order, and the table-rebuilding `BIGINT` migration only runs when a column still needs it.
* The dashboard payload only contains what the UI uses (no full `PlayerData`, no closed loans).

---

## 7. Tuning Guide for Server Economists

### Realistic / Low-Economy Servers
* Set `Config.StartingReserve = 10000000` ($10M) **before first start** (afterwards use `/rbiadd` / `/rbiremove`).
* Scale `Config.CreditTiers` loan limits down to `$20,000` (Poor) through `$500,000` (Excellent).
* Set the first `Config.WealthTax.Brackets` entry's `minBalance` to `500000`. The popup threshold follows it automatically.
* In `bucky-fuel`, adjust station purchase prices to `$75,000`–`$750,000` (and mirror them in `Config.FuelIntegration.Stations`).

### High-Economy / Millions Servers
* Set `Config.StartingReserve = 5000000000` ($5B).
* Scale `Config.CreditTiers` loan limits up to `$10,000,000`–`$50,000,000` (and raise `Config.MaxLoanLimitAfterRevision`).
* Keep `Config.WealthTax.Brackets` aggressive (15% to 30% on balances above $250M) to absorb excess currency and prevent runaway inflation.
* Fuel station acquisitions act as multi-million dollar late-game assets ($5M to $30M).

---

## 8. Common Troubleshooting (FAQ)

#### Q: The station hero images appear black or empty.
* **Fix**: Ensure the images exist in `bucky-reserve/html/img/stations/` as referenced in `Config.FuelIntegration.Stations` (e.g. `img/stations/station_1.webp`). Only `.webp` files in that folder are shipped to clients (see `fxmanifest.lua`).

#### Q: Discord wealth tax receipts are not posting.
* **Fix**: Ensure `Config.WealthTax.DiscordWebhook` in `server/config_secrets.lua` contains a valid Discord webhook URL, and check the server console for HTTP 400/404 errors. `Config.WealthTax.LogoURL` must be a permanent public image URL. Discord attachment links expire.

#### Q: Government employees are not receiving their payroll.
* **Fix**: Ensure the job names in `Config.GovernmentPayroll.Jobs` match your server's `qb-core/shared/jobs.lua` exactly (the console warns about unknown jobs at startup), and that employees are on duty. Payroll always pays in full, even if the Reserve goes negative. Top it up with `/rbiadd`.

#### Q: Where did the old `.jpg` / `.png` station images go?
* They were converted to WebP in 2.5.0. The originals, and the duplicate copies named by station, are kept in `_BACKUP_STABLE/img_originals/` (not shipped to clients).

---

## 9. Changelog

### 2.8.0 — Reserve API
* The secrets in `server/config_secrets.lua` now ship blank and can come from `server.cfg` convars instead (`bucky_reserve_login_code`, `bucky_reserve_tax_webhook`, `bucky_reserve_mint_webhook`). The staff login stays locked until a code of 6+ characters is set.
* bucky-fuel now pays into the Reserve only through `DepositToReserve`, and lists bucky-reserve as a dependency.
* New server exports `DepositToReserve`, `WithdrawFromReserve` and `GetReserveBalance`, so other resources move Reserve money through the ledger instead of their own SQL.
* New `RegisterPayrollJob` / `UnregisterPayrollJob` exports: another resource can put its own job on the Government Payroll (used by bucky-housing for the real estate job). Jobs registered this way are never pushed back to qb-core from bucky-reserve's copy.

### 2.7.0 — Mint Register
* New staff tab **Mint register**: who printed or destroyed money, when, how much and in which account, with a 14-day chart, issuer leaderboard, journal filters and a banknote-style record per entry. New entries appear live.
* New `server/mint.lua`, `rbi_mint_log` table, `Config.MintAudit`, `MarkIssuer` export.
* Money supply is now live (online players read from memory, offline from the database) instead of the last hourly snapshot.
* Fixed: citizens were sent back to Overview from the Economy tab after any action.
* Reserve health replaced by **Vault backing** (reserve ÷ money held by citizens, e.g. 0.23× = $23 per $100).
* Fixed: every RBI admin command (/revoketax, /duenow, /rbiadd, /rbiremove, /removemoney, /removelog, /rbinolimit, /rbijob) stopped working after `restart bucky-reserve` ("Command ... is already registered"). They are now registered by this resource itself, like bucky-fuel. Needs one full server restart after updating.
* /revoketax now shows the wealth tax notice again straight away.
* Fixed: "Illegal mix of collations" SQL errors (wealth tax collection, Citizens page) on MariaDB 10.10+ and MySQL 8 when the `players` table uses a different collation from the database default. On start, bucky-reserve now converts any of its tables that don't match `players.citizenid`.
* Wealth tax notice: now pops up the moment a player crosses the threshold mid-session (the trigger existed but was never fired), the login check counts savings as well as bank, and the notice always shows this server's brackets.

### 2.6.0 — NUI v2
* **New terminal interface**: top bar with the bank seal, a live market ticker (reserve, money supply, inflation, health, tax, loans), a clock and your account badge.
* **Navigation reordered into three groups**: *My banking* (Overview, Loans, Marketplace), *The reserve* (Ledger, Economy, public) and *Central bank* (Loan desk, Citizens, Payroll, staff only), with the Handbook and staff access at the bottom. Badges show your active loans and pending requests.
* **Overview**: credit gauge (300–850, coloured by tier), next-tier hint, borrowing power, outstanding debt, active loan ring and credit history timeline.
* **Loans**: summary KPIs, one card per loan (instant or custom) with progress and due status, and requests awaiting review.
* **Ledger**: reserve balance hero with a sparkline rebuilt from the ledger, inflow/outflow, filterable transaction table, top contributors.
* **Economy**: KPIs, 7-day activity chart with hover values, reserve health ring, tax sources donut, top taxpayers, loan book, fuel economy strip.
* **Loan desk**: request cards, active-loan table with remind / forgive / seize, and controls (reset GDP).
* **Citizens / Payroll**: compact tables with wealth, credit, loans and wealth-tax status; payroll totals.
* **Modals rebuilt**: loan calculator with quick picks and a live receipt; custom financing (the unused tenure slider was removed and the terms now state 1.5% daily compound); repayment with recent loan activity; the wealth tax notice now shows your bracket from config.
* **Guilloché security print** (the banknote rosette) on hero cards, drawn once as static SVG.


### 2.5.0
* **Performance**: station images converted to WebP and 26 duplicate copies removed (23 MB → 4 MB client download). Economy stats are cached server-side and their queries run in parallel. The dashboard payload is trimmed. The client teleport loop sleeps longer when far away. Debug console spam is now behind `Config.Debug`. Dead JS methods and ~75 unused CSS rules were removed. CDN libraries are pinned.
* **UX**: actions no longer throw you back to the Home tab. Smooth scroll and scroll reveal added. The loan calculator now shows the real `Config.CreditTiers` rate.
* **Fixes**:
  * The "Reset Economy" button did nothing (it called the wrong endpoint).
  * 3-day loans were charged a full week's interest every day.
  * Repaying more than was owed took the extra money.
  * Approving a loan for an offline player took money from the Reserve but never paid the player.
  * Paging past page 1 in the Accounts tab showed overlapping results.
  * The GDP chart only drew the first 7 hourly snapshots.
  * Wealth tax ignored `CheckInterval` and `Enabled`, and could read a stale bank balance for online players.
  * `rbi_tax_logs.sql` dropped the ledger when re-run.
  * `rbi.sql` seeded the Reserve at $50M, overriding `Config.StartingReserve`.
* **Security**:
  * Players could write fake ledger entries through the `rbi:server:LogTax` event.
  * The staff login code had no brute-force limit.
  * Login sessions carried over to the next player who got the same server ID.
  * Logout made real government/bank staff unemployed.
  * Loan transaction history was readable by any player.
  * Double-clicking Approve could pay a loan out twice.

---

*Developed by Bucky Scripts. Maintained for FiveM QBCore/Qbox Ecosystems.*
