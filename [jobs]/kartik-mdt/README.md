# Kartik MDT V2

A multi-department MDT & Dispatch system for FiveM (Qbox / QB-Core / ESX).

## 📺 Video Guide

**Setup & department walkthrough:** https://youtu.be/ct_QgzKjtBw

Covers importing the database, linking assets, configuring the resource, creating departments and starting the MDT for the first time.

## 📚 Documentation

| Page | Link |
| --- | --- |
| Main docs | https://kartik-scripts.gitbook.io/docs/scripts/kartik-mdt-v2 |
| First setup | https://kartik-scripts.gitbook.io/docs/scripts/kartik-mdt-v2/installation/first-setup |
| FAQs | https://kartik-scripts.gitbook.io/docs/scripts/kartik-mdt-v2/faqs |
| Exports & events | [API.md](API.md) |

---

## 🚀 First Setup (short version)

1. **Open the admin panel** - run `/mdt-admin` in chat (needs admin permissions).
2. **Create a department** - *Departments* tab → **Create Department**, then set the name, logo/icon and theme.
3. **Add job access** - *Clearance* tab → add your framework jobs.
   > ⚠️ Use the **Job ID**, not the display name - e.g. `police`, `sheriff`, `ambulance`, exactly as used by `/setjob`.
4. **Multiple departments** - a job can be linked to several departments; mark one as **primary** with the star icon.
5. **Set the manager rank** - in *Capabilities*, assign the **Department Manager Rank** that controls internal settings.
6. **Set rank permissions in-game** - that manager runs `/mdt` → **Department Settings** (paint icon) → assign page-level permissions per rank.

---

## ❓ Common Questions

### ESX functions return `nil`
Uncomment the two ESX imports at the top of [fxmanifest.lua](fxmanifest.lua) and restart:

```lua
shared_scripts {
    '@es_extended/imports.lua',
    '@es_extended/locale.lua',
    ...
}
```

### How do I give a rank access to a department / feature?
Run `/mdt-admin` → grant **Department Command Access** → set your job to that rank or higher → open the MDT → **Department Settings** (paint icon) → configure each feature's rank requirement in the right-hand panel.

### How do I add my own pages (penal code handbook, SOPs, guides)?
Grant **Create/Edit Custom Pages** to the ranks that should write pages (unlock it for the department under `/mdt-admin`, then assign it in **Department Settings**). Those ranks get a **Page Library** button in the MDT where they can create:
- **Document** pages - written in the MDT, split into sections with a searchable sidebar.
- **External Link** pages - embed a GitBook, Google Doc or any other site.

Each page sets its own access directly: a minimum rank ("Everyone in the department", "Sergeant and above", ...) and/or profile tags (e.g. `SWAT`). Pages belong to the department they were created in, and can be pinned to the navigation bar or kept in the Library only. Choosing no rank access and no tags keeps a page visible to editors only - handy for drafts.

### How do I customise the Dispatch UI?
Open dispatch with `/opendispatch`, then use its **Settings** panel to change the layout and options.

### Dispatch still runs after I disabled it
Client-side toggles don't stop the server-wide dispatch. Set `Config.UseInbuiltDispatch = false` in [shared/config_dispatch.lua](shared/config_dispatch.lua) and restart the resource.

### Tracker doesn't work for my custom job
Add the job code to `Config.TrackerShareGroups` in [shared/config.lua](shared/config.lua).

### My custom job doesn't receive dispatch alerts
Add the job code to the `jobs` table of the relevant alert in [client/open/alerts.lua](client/open/alerts.lua), then restart.

### Why do I have to switch departments to see my data?
A department is a **self-contained container for data** - records created in one department are not visible from another. If two jobs (e.g. police and sheriff) must share everything, assign **both Job IDs to one common department** instead of giving each its own.

### A Department Manager sees pages that open empty
The sidebar used to list every page a manager *could* reach, including ones their own rank was never granted, while the per-department check behind those pages still went by the rank - so the tab appeared and then showed nothing.

The sidebar now lists a page only when the rank actually holds its permission. `manager_access` is the single exception: a manager always keeps Department Settings, otherwise they could never grant anything. Permission checking itself is unchanged - this is purely about what gets listed.

If a manager's sidebar looks short, that is accurate: open Department Settings and assign the pages to each rank, their own included.

### Penal codes don't show up / don't sync

**Why it happens.** Every row in `mdt_penal_code` has a `department` column that defaults to `'police'`. The MDT only ever loads the codes belonging to the department you are **currently switched into** - the fetch is literally scoped with `WHERE department = <active dept>` ([server/penal_code.lua:24](server/penal_code.lua#L24)). So if you created a department with the ID `lspd`, `bcso`, `sasp`, etc., the imported codes (all tagged `police`) will never appear, and the list shows up empty.

Two other things cause the same "empty penal code list" symptom:

- The rank doesn't have the **`view_penal_code`** permission - the callback returns an empty list before it ever touches the database.
- You are viewing the wrong **active department**. Codes are not shared between departments; switching departments switches the whole code list.

**Fix A - one shared department (recommended).** Create a single department, assign every police-type Job ID to it, and leave the codes pointing at that one ID. Nothing to duplicate and it stays in sync forever.

**Fix B - repoint the existing codes** to your department ID:

```sql
UPDATE mdt_penal_code SET department = 'lspd' WHERE department = 'police';
UPDATE mdt_penal_categories SET department = 'lspd' WHERE department = 'police';
```

**Fix C - copy the codes into a second department** (each department then keeps its own editable copy):

```sql
INSERT INTO mdt_penal_code
    (title, category, fine, jail, description, is_citation, department, strike_weight, community_service, probation, parole)
SELECT title, category, fine, jail, description, is_citation, 'bcso', strike_weight, community_service, probation, parole
FROM mdt_penal_code WHERE department = 'police';
```

Restart the resource (or re-open the MDT) afterwards.

**The server tells you about this on startup.** If any penal code points at a department id that does not exist, the console prints how many rows, which id they use, the ids that do exist, and the `UPDATE` to run.

**Notes**
- Importing `[SQL]/Penal Codes.sql` or `[SEPARATE SQL]/mdt_penal_code.sql` inserts everything as `department = 'police'` - adjust the value before importing if your department ID is different.
- **Renaming** a department ID from `/mdt-admin` cascades automatically: `mdt_penal_code.department` is repointed along with incidents, reports, tasks and the rest ([server/departments.lua:213](server/departments.lua#L213)). Manual SQL is only needed when the codes were imported under an ID that never existed as a department.
- Categories live in their own table (`mdt_penal_categories`, also per-department). If it's empty for a department, the MDT backfills it from the distinct categories of that department's codes - so move codes **first**, categories will follow.

### Jail / fine (billing) functions don't work
1. Check that [bridge/](bridge) contains a file supporting your jail (`bridge/prison`) and billing (`bridge/billing`) script.
2. Make sure `kartik-mdt-v2` starts **after** those resources in `server.cfg`.

---

## 🛠️ Commands

| Command | Purpose |
| --- | --- |
| `/mdt-admin` | Server admin panel - departments, clearance, capabilities |
| `/mdt` | Open the MDT |
| `/opendispatch` | Open the dispatch window |

Still stuck? Check the [FAQs](https://kartik-scripts.gitbook.io/docs/scripts/kartik-mdt-v2/faqs) or open a ticket in the Discord.
