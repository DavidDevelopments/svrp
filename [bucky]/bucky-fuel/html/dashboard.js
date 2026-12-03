// ==================== BUCKY FUEL - MANAGEMENT DASHBOARD ==================== //
// Owner + employee dashboard. Rendered into a shadow root so dashboard.css and
// style.css never collide. Uses post() and closeUI() from script.js.
//
// Public API (used by script.js):
//   BuckyDash.openCard(data, view) - show the corner quick card ('home' | 'info' | 'buy')
//   BuckyDash.openPump(data) - show the retro refuel terminal
//   BuckyDash.open(data)    - show the dashboard for a station payload
//   BuckyDash.update(data)  - live refresh after a server action
//   BuckyDash.hide()        - hide without posting close
//   BuckyDash.isOpen()

(() => {
    const host = document.getElementById('bf-dash');
    const root = host.attachShadow({ mode: 'open' });
    root.appendChild(document.getElementById('bf-dash-tpl').content.cloneNode(true));

    const $ = (s, r = root) => r.querySelector(s);
    const $$ = (s, r = root) => [...r.querySelectorAll(s)];
    const fmtN = n => Math.round(Number(n) || 0).toLocaleString('en-US');
    const fmtP = n => Number(n || 0).toFixed(2);
    const fmtMoneyShort = n => n >= 1e6 ? '$' + +(n / 1e6).toFixed(2) + 'M' : '$' + fmtN(n);
    const clamp = (v, a, b) => Math.max(a, Math.min(b, v));
    const esc = s => String(s ?? '').replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
    const bind = (key, val) => $$(`[data-bind="${key}"]`).forEach(el => { const v = String(val); if (el.textContent !== v) el.textContent = v; });
    const toList = v => Array.isArray(v) ? v : (v && typeof v === 'object' ? Object.keys(v).sort((a, b) => a - b).map(k => v[k]) : []);

    const BASE_PRICE_LIMIT = 10.0;     // server GetStationLimits default
    const BASE_GRACE_HOURS = 24;       // server: 24h + 24h per protection day
    const LOW_PCT = 20;

    let d = null;                      // raw payload from client/main.lua
    let S = {};                        // derived values
    let pendingPrice = null;
    let busy = null;                   // key of the action waiting on a server refresh
    let countdownTimer = null;

    // ==================== TANK GRAPHIC ==================== //
    const WAVE = '<path d="M0 10 Q50 0 100 10 T200 10 T300 10 T400 10 V20 H0Z"/>';
    function mountTanks() {
    $$('[data-tank]:not([data-mounted])').forEach(el => {
        el.dataset.mounted = '1';
        const ticks = [100, 75, 50, 25, 0].map(v => `<span style="bottom:${v}%">${v}</span>`).join('');
        el.innerHTML = `<div class="tank tank-${el.dataset.tank}${el.hasAttribute('data-incoming') ? ' show-incoming' : ''}">
            <div class="tank-ruler">${ticks}</div>
            <div class="tank-body">
                <div class="tank-valve"></div>
                <div class="tank-shell">
                    <div class="tank-incoming"></div>
                    <div class="tank-liquid">
                        <svg class="wave wave-back" viewBox="0 0 400 20" preserveAspectRatio="none">${WAVE}</svg>
                        <svg class="wave wave-front" viewBox="0 0 400 20" preserveAspectRatio="none">${WAVE}</svg>
                        <div class="bubbles"><i></i><i></i><i></i><i></i><i></i></div>
                    </div>
                    <div class="tank-threshold"><span>LOW</span></div>
                    <div class="tank-bands"></div>
                    <div class="tank-gloss"></div>
                    <div class="tank-readout"><b class="tank-pct">0</b><small>FUEL LEVEL %</small></div>
                </div>
                <div class="tank-legs"><i></i><i></i></div>
            </div>
        </div>`;
    });
    }
    mountTanks();

    // ==================== DERIVED DATA ==================== //
    function derive() {
        const cfg = d.upgrades_config || {};
        const priceTiers = toList(cfg.Price), tankTiers = toList(cfg.Tank), truckTiers = toList(cfg.Truck);
        const lvlPrice = +d.level_price || 0, lvlTank = +d.level_tank || 0, lvlTruck = +d.level_truck || 0;

        const baseTank = +d.base_tank_capacity || +d.maxFuel || 50000;
        const truckCap = +d.maxTruck || 10000;
        const truckBase = truckCap - truckTiers.slice(0, lvlTruck).reduce((a, t) => a + (+t.added || 0), 0);
        const priceAt = i => i <= 0 ? BASE_PRICE_LIMIT : +priceTiers[i - 1].limit;
        const tankAt = i => baseTank + tankTiers.slice(0, i).reduce((a, t) => a + (+t.added || 0), 0);
        const truckAt = i => truckBase + truckTiers.slice(0, i).reduce((a, t) => a + (+t.added || 0), 0);

        const demand = d.priceDemand || {};
        S = {
            isOwner: !!d.isOwner,
            fuel: Math.max(0, +d.currentFuel || 0),
            maxFuel: Math.max(1, +d.maxFuel || 1),
            price: +d.fuelPrice || 1.5,
            maxPrice: +d.maxPrice || priceAt(lvlPrice),
            truckCap,
            importCost: Math.floor(truckCap / 4),          // server payForResupply
            tankerCost: +d.tankerCost || 0,                // billed to owner per employee run
            passiveLph: ((+d.passiveMin || 15) + (+d.passiveMax || 25)) / 2 * 60,
            elasticity: demand.Enabled ? (+demand.Elasticity || 0) : 0,
            protDays: +d.protection_days || 0,
            protTiers: toList(cfg.Protection),
            employees: toList(d.employees),
            upgrades: [
                { type: 'Price', title: 'Price Certification', icon: 'i-cert', desc: 'Raise the maximum price you are allowed to charge per litre.',
                  level: lvlPrice, cap: +d.max_price_level || priceTiers.length, tiers: priceTiers, at: priceAt, fmt: v => '$' + fmtP(v) },
                { type: 'Tank', title: 'Titanium Tanks', icon: 'i-bigtank', desc: 'Increase the storage capacity of the station tank.',
                  level: lvlTank, cap: +d.max_tank_level || tankTiers.length, tiers: tankTiers, at: tankAt, fmt: v => fmtN(v) + ' L' },
                { type: 'Truck', title: 'Heavy Hauler', icon: 'i-hauler', desc: 'Bigger tanker trailers carry more fuel on each resupply run.',
                  level: lvlTruck, cap: +d.max_truck_level || truckTiers.length, tiers: truckTiers, at: truckAt, fmt: v => fmtN(v) + ' L' },
            ],
        };
        S.importPerL = S.importCost / S.truckCap;
        S.pct = clamp(S.fuel / S.maxFuel * 100, 0, 100);
        S.levelClass = S.pct <= LOW_PCT ? 'is-low' : S.pct <= 45 ? 'is-mid' : '';
        S.nextPriceLimit = lvlPrice < S.upgrades[0].cap && priceTiers[lvlPrice] ? +priceTiers[lvlPrice].limit : null;
        S.zeroSince = parseZeroSince(d.zero_fuel_since);
    }

    function parseZeroSince(v) {
        if (v == null || v === false) return null;
        const t = typeof v === 'number' ? v : Date.parse(String(v).replace(' ', 'T'));
        return isNaN(t) ? null : t;
    }

    // ==================== PRICE / DEMAND MODEL ==================== //
    // Mirrors server passive sales: litres/min = random(passiveMin, passiveMax) * demand,
    // demand = 1 - Elasticity * (price / maxPrice)^2 (Config.PriceDemand).
    const demandAt = (p, M = S.maxPrice) => clamp(1 - S.elasticity * (p / M) ** 2, 0.05, 1);
    const litresPerHr = (p, M) => S.passiveLph * demandAt(p, M);
    const revPerHr = (p, M) => litresPerHr(p, M) * p;
    const profitPerHr = (p, M) => litresPerHr(p, M) * (p - S.importPerL);
    function bestPrice(M = S.maxPrice) {
        let best = 0.1, bv = -Infinity;
        for (let c = 2; c <= Math.round(M * 20); c++) { const p = c / 20, v = profitPerHr(p, M); if (v > bv) { bv = v; best = p; } }
        return best;
    }
    const efficiency = (p, M = S.maxPrice) => clamp(profitPerHr(p, M) / profitPerHr(bestPrice(M), M), 0, 1);
    const effColor = e => e >= .95 ? '#f3d27a' : e >= .8 ? '#10b981' : e >= .5 ? '#f59e0b' : '#ef4444';

    // Semicircle gauge, centre (170,170)
    const polar = (r, t) => { const a = Math.PI * (1 - t); return [170 + r * Math.cos(a), 170 - r * Math.sin(a)]; };
    const arc = (r, t0, t1) => { const [x0, y0] = polar(r, t0), [x1, y1] = polar(r, t1); return `M${x0} ${y0} A${r} ${r} 0 0 1 ${x1} ${y1}`; };

    function buildGauge() {
        const M = S.maxPrice, N = 40, bt = bestPrice(M) / M;
        const segs = Array.from({ length: N }, (_, i) => [i / N, (i + 1) / N, effColor(efficiency((i + .5) / N * M, M))]);
        const [bx0, by0] = polar(128, bt), [bx1, by1] = polar(156, bt), [lx, ly] = polar(166, bt);
        let ticks = `<line x1="${bx0}" y1="${by0}" x2="${bx1}" y2="${by1}" stroke="#f3d27a" stroke-width="3"/><text x="${lx}" y="${ly}" fill="#f3d27a" font-family="Share Tech Mono" font-size="10" text-anchor="middle">BEST</text>`;
        for (let i = 0; i <= 20; i++) {
            const t = i / 20, [x0, y0] = polar(i % 5 ? 118 : 112, t), [x1, y1] = polar(124, t);
            ticks += `<line x1="${x0}" y1="${y0}" x2="${x1}" y2="${y1}" stroke="${i % 5 ? '#2b3547' : '#6b7280'}" stroke-width="${i % 5 ? 1 : 2}"/>`;
        }
        $('#gauge').innerHTML = `
            <path d="${arc(140, 0, 1)}" stroke="#161d2d" stroke-width="18" fill="none"/>
            ${segs.map(s => `<path d="${arc(140, s[0] + .004, s[1] - .004)}" stroke="${s[2]}" stroke-opacity=".85" stroke-width="10" fill="none"/>`).join('')}
            <path id="gauge-live" d="" stroke="#f3d27a" stroke-width="3" fill="none"/>
            ${ticks}
            <text x="30" y="192" fill="#6b7280" font-family="Share Tech Mono" font-size="12" text-anchor="middle">$0</text>
            <text x="170" y="20" fill="#6b7280" font-family="Share Tech Mono" font-size="12" text-anchor="middle">$${+(M / 2).toFixed(2)}</text>
            <text x="310" y="192" fill="#6b7280" font-family="Share Tech Mono" font-size="12" text-anchor="middle">$${+M.toFixed(2)}</text>
            <g class="gauge-needle" id="gauge-needle"><path d="M166 170 L170 52 L174 170Z" fill="#f3d27a" style="filter:drop-shadow(0 0 6px rgba(212,175,55,.6))"/></g>
            <circle cx="170" cy="170" r="12" fill="#1c2438" stroke="#d4af37" stroke-width="2"/>
            <circle cx="170" cy="170" r="4" fill="#d4af37"/>`;
    }

    function buildProfitChart() {
        const M = S.maxPrice, M2 = S.nextPriceLimit;
        const W = 440, H = 200, pl = 46, pr = 14, pt = 22, pb = 26, X = M2 || M;
        const yMax = Math.max(1, profitPerHr(bestPrice(X), X) * 1.12);
        const x = p => pl + p / X * (W - pl - pr), y = v => pt + (1 - Math.max(v, 0) / yMax) * (H - pt - pb);
        const curve = Mx => { let s = ''; for (let i = 0; i <= 60; i++) { const p = 0.1 + (Mx - 0.1) * i / 60; s += (s ? 'L' : 'M') + x(p).toFixed(1) + ' ' + y(profitPerHr(p, Mx)).toFixed(1); } return s; };
        const cur = curve(M), bp = bestPrice(M), pp = pendingPrice;
        const kfmt = v => v >= 1000 ? '$' + (v / 1000).toFixed(1) + 'k' : '$' + Math.round(v);
        let grid = '';
        for (let i = 0; i <= 3; i++) { const v = yMax * i / 3; grid += `<line x1="${pl}" x2="${W - pr}" y1="${y(v)}" y2="${y(v)}" stroke="#1f2937"/><text x="${pl - 6}" y="${y(v) + 3}" text-anchor="end">${kfmt(v)}</text>`; }
        const locked = M2 ? `<rect x="${x(M)}" y="${pt}" width="${x(M2) - x(M)}" height="${H - pt - pb}" fill="url(#lockHatch)"/>
            <text x="${(x(M) + x(M2)) / 2}" y="${pt + 14}" text-anchor="middle" style="fill:#6b7280;font-size:9px;letter-spacing:1px">LOCKED</text>
            <path d="${curve(M2)}" fill="none" stroke="#10b981" stroke-width="1.5" stroke-dasharray="5 4" opacity=".8"/>
            <text x="${x(M2) - 4}" y="${y(profitPerHr(M2, M2)) + 16}" text-anchor="end" style="fill:#10b981">after next cert.</text>` : '';
        $('#profit-chart').innerHTML = `<defs>
                <linearGradient id="pfg" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#d4af37" stop-opacity=".35"/><stop offset="1" stop-color="#d4af37" stop-opacity="0"/></linearGradient>
                <pattern id="lockHatch" width="8" height="8" patternUnits="userSpaceOnUse" patternTransform="rotate(45)"><rect width="8" height="8" fill="#0d121d"/><line x1="0" y1="0" x2="0" y2="8" stroke="#1c2438" stroke-width="3"/></pattern>
            </defs>
            ${grid}${locked}
            <path d="${cur} L${x(M)} ${y(0)} L${x(0.1)} ${y(0)}Z" fill="url(#pfg)"/>
            <path d="${cur}" fill="none" stroke="#d4af37" stroke-width="2.5" stroke-linejoin="round"/>
            <line x1="${x(bp)}" x2="${x(bp)}" y1="${pt}" y2="${H - pb}" stroke="#f3d27a" stroke-dasharray="3 3" opacity=".7"/>
            <text x="${x(bp)}" y="${pt - 8}" text-anchor="middle" style="fill:#f3d27a">BEST $${fmtP(bp)}</text>
            <circle cx="${x(pp)}" cy="${y(profitPerHr(pp, M))}" r="6" fill="#0a0e17" stroke="${effColor(efficiency(pp))}" stroke-width="3"/>
            <text x="${pl}" y="${H - 8}" text-anchor="middle">$0</text>
            <text x="${x(M)}" y="${H - 8}" text-anchor="middle" style="fill:#d4af37">$${+M.toFixed(2)}</text>
            ${M2 ? `<text x="${x(M2)}" y="${H - 8}" text-anchor="end">$${+M2.toFixed(2)}</text>` : ''}`;
    }

    // ==================== RENDER ==================== //
    function render() {
        derive();
        if (pendingPrice == null) pendingPrice = S.price;
        pendingPrice = clamp(pendingPrice, 0.1, S.maxPrice);

        $('#app').classList.toggle('employee', !S.isOwner);
        bind('stationName', d.stationName || 'Station');
        bind('stationId', d.stationId);
        bind('roleLabel', S.isOwner ? 'Owner Dashboard' : 'Employee Dashboard');
        const brand = d.brand || {};
        bind('brand', brand.name || 'Fuel Co.');
        $('#sign-brand').textContent = brand.short || 'FUEL';
        bind('greeting', S.isOwner ? `Welcome back, ${String(d.owner || 'Owner').split(' ')[0]}` : `On shift at ${d.stationName || 'the station'}`);
        bind('owner', d.owner || '—');
        bind('tier', d.tier != null ? 'Tier ' + d.tier : '—');
        bind('pumps', d.pumps != null ? d.pumps : '—');
        bind('price', fmtP(S.price));
        bind('maxPrice', fmtP(S.maxPrice));
        bind('empCount', S.employees.length);

        renderTank();
        renderStatus();
        renderKpis();
        renderMission();
        renderInventory();
        if (S.isOwner) {
            renderPricing();
            renderUpgrades();
            renderProtection();
            renderEmployees();
        }
        renderCountdown();
        $('#sign-price').textContent = fmtP(S.price);
    }

    function renderTank() {
        const incPct = Math.min(S.truckCap / S.maxFuel * 100, 100 - S.pct);
        $$('.tank:not(.tank-un)').forEach(t => {
            t.style.setProperty('--level', S.pct.toFixed(2));
            t.style.setProperty('--incoming', incPct.toFixed(2));
            t.classList.remove('is-low', 'is-mid');
            if (S.levelClass) t.classList.add(S.levelClass);
            $('.tank-pct', t).textContent = Math.floor(S.pct);
        });
        const levelText = S.fuel <= 0 ? 'Empty' : S.levelClass === 'is-low' ? 'Low' : S.levelClass === 'is-mid' ? 'Medium' : 'Healthy';
        $$('.fuel-widget').forEach(w => {
            w.classList.remove('is-low', 'is-mid');
            if (S.levelClass) w.classList.add(S.levelClass);
            w.style.setProperty('--level', S.pct.toFixed(2));
            $('[data-level-status] span', w).textContent = levelText;
        });

        bind('fuel', fmtN(S.fuel)); bind('maxFuel', fmtN(S.maxFuel)); bind('free', fmtN(S.maxFuel - S.fuel));
        bind('pct', Math.floor(S.pct)); bind('pctBadge', Math.floor(S.pct) + '%');
        $$('[data-level-pill]').forEach(el => {
            el.className = 'pill ' + (S.levelClass === 'is-low' ? 'bad' : S.levelClass === 'is-mid' ? 'warn' : 'ok');
            el.textContent = S.fuel <= 0 ? 'Empty' : S.levelClass === 'is-low' ? 'Low' : S.levelClass === 'is-mid' ? 'Medium' : 'Healthy';
        });
        const al = $('#art-level'), artH = 48 * S.pct / 100;
        al.setAttribute('y', 1 + 48 - artH); al.setAttribute('height', artH);
        al.setAttribute('fill', S.levelClass === 'is-low' ? '#ef4444' : S.levelClass === 'is-mid' ? '#f59e0b' : '#e8b23a');
    }

    function renderStatus() {
        const empty = S.fuel <= 0;
        const pill = $('#status-pill');
        pill.className = 'pill ' + (empty ? 'bad' : S.levelClass === 'is-low' ? 'warn' : 'ok');
        const txt = empty ? 'Tank Empty' : S.levelClass === 'is-low' ? 'Low Stock' : 'Operational';
        bind('statusText', txt);
        $$('.info-row [data-bind="statusText"]').forEach(el => el.style.color = empty ? 'var(--red)' : S.levelClass === 'is-low' ? 'var(--amber)' : 'var(--green)');
        $('#sale-pill').style.display = d.forSale ? '' : 'none';
        bind('salePrice', fmtN(d.salePrice));
        $('#btn-list-sale').style.display = d.forSale ? 'none' : '';
        $('#btn-cancel-sale').style.display = d.forSale ? '' : 'none';
    }

    function renderKpis() {
        bind('income', fmtN(d.totalIncome));
        bind('customers', fmtN(d.totalCustomers));
        bind('sold', fmtN(d.totalSales));
        bind('periodHint', S.isOwner ? 'Since your last income withdrawal' : 'All-time at this station');
        bind('litresHr', fmtN(litresPerHr(S.price)));
        $$('[data-action="withdraw"]').forEach(b => b.disabled = !(+d.totalIncome > 0) || busy === 'withdraw');

        const days = S.protDays;
        bind('protDays', days);
        bind('protDaysText', days > 0 ? `+${days} day${days > 1 ? 's' : ''} buffer` : 'No buffer');
        bind('protBadge', days + 'd');
        bind('graceHours', BASE_GRACE_HOURS * (1 + days));
        $$('[data-shield]').forEach(el => el.classList.toggle('on', days > 0));

        const counting = S.fuel <= 0 && S.zeroSince != null;
        const pill = $('[data-prot-pill]');
        pill.className = 'pill ' + (counting ? 'bad' : days > 0 ? 'ok' : 'warn');
        pill.textContent = counting ? 'Countdown' : days > 0 ? 'Protected' : 'Unprotected';
        const val = $('[data-prot-value]');
        val.classList.toggle('none', days <= 0);
        val.innerHTML = days > 0 ? `+${days}<small>day${days > 1 ? 's' : ''}</small>` : 'No buffer';
        const segs = Math.min(days, 7);
        $('[data-prot-segs]').innerHTML = '<i title="24 h base"></i>' + '<i class="day"></i>'.repeat(segs);

        const me = d.myEmployment || {};
        bind('myDeliveries', fmtN(me.deliveries));
        bind('mySalary', fmtN(me.salary));
    }

    function renderMission() {
        const lockedForEmployee = !S.isOwner && d.refuelingLocked && S.fuel > 0;
        const free = S.maxFuel - S.fuel;
        let notice = '';
        if (lockedForEmployee) notice = `<div class="notice bad"><svg><use href="#i-lock"/></svg>Refueling is locked until the tank drops below 50%.</div>`;
        else if (free < S.truckCap) notice = `<div class="notice warn"><svg><use href="#i-warn"/></svg>Only ${fmtN(free)} L of free space — ${fmtN(S.truckCap - free)} L of the next load will be wasted.</div>`;
        const payStep = S.isOwner ? `Pay import<br><b>$${fmtN(S.importCost)}</b>` : `Import<br><b>free for staff</b>`;
        const html = `
            <div class="mission">
                <div class="m-step"><div class="m-dot"><svg><use href="#i-truck"/></svg></div><span>Truck spawns<br>at the station</span></div>
                <div class="m-step"><div class="m-dot"><svg><use href="#i-factory"/></svg></div><span>Hook a trailer<br>at any depot</span></div>
                <div class="m-step"><div class="m-dot"><svg><use href="#i-wallet"/></svg></div><span>${payStep}</span></div>
                <div class="m-step"><div class="m-dot"><svg><use href="#i-pump"/></svg></div><span>Unload here<br><b>+${fmtN(S.truckCap)} L</b></span></div>
            </div>
            ${notice}
            <div class="mission-meta">
                <div><div class="label">Load</div><b>${fmtN(S.truckCap)} L</b></div>
                <div><div class="label">Tank after</div><b>${Math.floor(Math.min(100, (S.fuel + S.truckCap) / S.maxFuel * 100))}%</b></div>
                <button class="btn btn-gold" data-action="resupply" ${lockedForEmployee ? 'disabled' : ''}><svg><use href="#i-truck"/></svg>Start Mission</button>
            </div>`;
        $$('[data-mission]').forEach(el => el.innerHTML = html);
    }

    function renderInventory() {
        const incPct = Math.min(S.truckCap / S.maxFuel * 100, 100 - S.pct);
        $$('[data-sb="fuel"]').forEach(el => el.style.width = S.pct + '%');
        $$('[data-sb="inc"]').forEach(el => el.style.width = incPct + '%');
        bind('truckCap', fmtN(S.truckCap));
        bind('importCost', fmtN(S.importCost));
        const trips = Math.ceil((S.maxFuel - S.fuel) / S.truckCap);
        bind('tripsNeeded', trips);
        const shown = Math.min(Math.max(trips, 1), 10);
        $('[data-trips]').innerHTML = Array.from({ length: shown }, (_, i) => `<span class="${i < trips ? 'on' : ''}"><svg viewBox="0 0 96 44"><use href="#i-tanker"/></svg></span>`).join('')
            + (trips > 10 ? `<span style="width:auto;padding:0 6px">+${trips - 10}</span>` : '');

        const rate = litresPerHr(S.price);
        const hrs = rate > 0 ? S.fuel / rate : 0;
        bind('runwayHrs', hrs > 99 ? '99+' : Math.floor(hrs));
        const col = hrs < 6 ? '#ef4444' : hrs < 18 ? '#f59e0b' : '#10b981';
        const bar = $('[data-segbar]');
        if (!bar.children.length) bar.innerHTML = '<i></i>'.repeat(24);
        [...bar.children].forEach((seg, i) => { seg.style.background = i < hrs ? col : ''; seg.style.opacity = i < hrs ? 1 - 0.5 * i / 24 : 1; });
    }

    let gaugeFor = null;
    function renderPricing() {
        const M = S.maxPrice, pp = pendingPrice, t = clamp(pp / M, 0, 1);
        const key = M + '|' + S.elasticity + '|' + S.importPerL;
        if (gaugeFor !== key) { gaugeFor = key; buildGauge(); }
        buildProfitChart();
        $('#gauge-needle').style.transform = `rotate(${-90 + 180 * t}deg)`;
        $('#gauge-live').setAttribute('d', arc(152, 0, Math.max(t, .001)));

        bind('pendingPrice', fmtP(pp));
        $$('[data-price-range]').forEach(r => {
            r.max = M;
            if (root.activeElement !== r) r.value = pp;
            r.style.setProperty('--p', ((pp - 0.1) / (M - 0.1) * 100) + '%');
        });
        const unsaved = Math.abs(pp - S.price) > 0.001;
        $$('[data-unsaved]').forEach(el => el.classList.toggle('show', unsaved));
        $$('[data-action="savePrice"]').forEach(b => { b.disabled = !unsaved || busy === 'price'; b.textContent = busy === 'price' ? 'Saving…' : 'Update Price'; });

        const eff = efficiency(pp), bp = bestPrice(M);
        const verdict = pp > bp && eff < .95 ? ['warn', 'Too high'] : eff >= .95 ? ['gold', 'Sweet spot'] : eff >= .8 ? ['ok', 'Good'] : eff > 0 ? ['warn', 'Underpriced'] : ['bad', 'Losing money'];
        $$('[data-verdict]').forEach(el => { el.className = 'pill ' + verdict[0]; el.textContent = verdict[1]; });
        $$('[data-eff-bar]').forEach(el => { el.style.width = (eff * 100) + '%'; el.style.background = effColor(eff); });
        bind('effPct', Math.round(eff * 100) + '%');
        bind('bestPrice', fmtP(bp));
        bind('estLitres', fmtN(litresPerHr(pp)));
        bind('estRev', fmtN(revPerHr(pp)));
        bind('estProfit', fmtN(profitPerHr(pp)));
        bind('demandHint', S.elasticity > 0
            ? 'Raising the price earns more on every litre. Some drivers go elsewhere, but profit keeps climbing until you are close to your certified max. Each certification raises the cap and what customers will accept.'
            : 'Price demand is disabled on this server — every litre sells regardless of price, so charging the max earns the most.');
        const M2 = S.nextPriceLimit;
        bind('nextMaxPrice', M2 ? '$' + fmtP(M2) : 'MAXED');
        bind('certGain', M2 ? fmtN(profitPerHr(bestPrice(M2), M2) - profitPerHr(bp, M)) : '0');
        $$('[data-cert-gain]').forEach(el => el.style.display = M2 ? '' : 'none');
    }

    function renderUpgrades() {
        let owned = 0, total = 0;
        $('#upgrades').innerHTML = S.upgrades.map(u => {
            const L = u.level, cap = Math.min(u.cap, u.tiers.length);
            owned += Math.min(L, cap); total += cap;
            const maxed = L >= cap, next = maxed ? null : u.tiers[L];
            const top = u.at(u.tiers.length);
            const w = v => (v / top * 100).toFixed(1);
            const pips = u.tiers.map((_, i) => `<i class="${i < L ? 'on' : i >= cap ? 'locked' : ''}"></i>`).join('');
            const capNote = cap < u.tiers.length ? `<span class="label" style="margin-left:6px">Station limit: L${cap}</span>` : '';
            const isBusy = busy === 'upg-' + u.type;
            return `<div class="card upg ${maxed ? 'maxed' : ''}">
                <div class="upg-top">
                    <div class="upg-art"><svg><use href="#${u.icon}"/></svg></div>
                    <div style="flex:1"><h3>${u.title}</h3><p>${u.desc}</p>
                        <div class="pips">${pips}<span class="label" style="margin-left:6px">Level ${L}/${cap}</span>${capNote}</div>
                    </div>
                </div>
                <div class="compare">
                    <div class="cmp-row"><span class="label">Current</span><div class="cmp-track"><div class="cmp-now" style="width:${w(u.at(L))}%"></div></div><b>${u.fmt(u.at(L))}</b></div>
                    ${maxed ? '' : `<div class="cmp-row"><span class="label">Next</span><div class="cmp-track"><div class="cmp-next" style="width:${w(u.at(L + 1))}%"></div><div class="cmp-now" style="width:${w(u.at(L))}%"></div></div><b style="color:var(--green)">${u.fmt(u.at(L + 1))}</b></div>`}
                </div>
                <div class="upg-foot">
                    ${maxed
                        ? `<span class="pill ok"><span class="dot"></span>${cap < u.tiers.length ? 'Station limit reached' : 'Fully upgraded'}</span>`
                        : `<div class="cost"><div class="label">Cost</div><b>${fmtMoneyShort(+next.cost)}</b></div>
                           <button class="btn btn-gold" data-buy="${u.type}" ${isBusy || busy ? 'disabled' : ''}><svg><use href="#i-up"/></svg>${isBusy ? 'Installing…' : 'Upgrade'}</button>`}
                </div>
            </div>`;
        }).join('');
        bind('upgBadge', owned + '/' + total);
    }

    // Tier availability mirrors the original UI rule: a tier is offered while the
    // buffer is below its days; the top tier may stack up to 2x its days.
    function tierDisabled(tier, i) {
        const last = i === S.protTiers.length - 1;
        return last ? S.protDays >= tier.days * 2 : S.protDays >= tier.days;
    }

    function renderProtection() {
        const days = S.protDays;
        const segs = [`<div class="grace-base">24h base</div>`].concat(Array.from({ length: Math.min(days, 12) }, (_, i) => `<div class="grace-day">+24h</div>`));
        if (days > 12) segs.push(`<div class="grace-day">+${days - 12}d</div>`);
        $('[data-grace]').innerHTML = segs.join('');
        $('#prot-badge').classList.toggle('alert', S.fuel <= 0);

        $('#prot-tiers').innerHTML = S.protTiers.map((t, i) => {
            const dis = tierDisabled(t, i), isBusy = busy === 'prot-' + (i + 1);
            const reason = i === S.protTiers.length - 1 ? `Available until your buffer reaches ${t.days * 2} days` : `Available while your buffer is under ${t.days} day${t.days > 1 ? 's' : ''}`;
            return `<div class="card tier">
                <div class="shield on"><svg><use href="#i-shield-fill"/></svg><b>+${t.days}</b></div>
                <h3>+${t.days} Day${t.days > 1 ? 's' : ''}</h3>
                <div class="hint">Adds ${t.days * 24} h of grace → total <b style="color:var(--text)">${BASE_GRACE_HOURS * (1 + days + t.days)} h</b></div>
                <div class="price">${fmtMoneyShort(+t.cost)}</div>
                <button class="btn btn-gold" data-prot="${i + 1}" ${dis || busy ? 'disabled' : ''}><svg><use href="#i-shield-sm"/></svg>${isBusy ? 'Purchasing…' : dis ? 'Buffer already covered' : 'Add to buffer'}</button>
                <div class="label" style="letter-spacing:.08em;text-transform:none">${reason}</div>
            </div>`;
        }).join('');
    }

    const AV = [['#38bdf8', 'rgba(56,189,248,.15)'], ['#a78bfa', 'rgba(167,139,250,.15)'], ['#f472b6', 'rgba(244,114,182,.15)'], ['#34d399', 'rgba(52,211,153,.15)'], ['#fbbf24', 'rgba(251,191,36,.15)']];
    const hashStr = s => [...String(s)].reduce((a, c) => (a * 31 + c.charCodeAt(0)) >>> 0, 7);

    function renderEmployees() {
        const list = S.employees;
        const total = list.reduce((a, e) => a + (+e.deliveries || 0), 0);
        bind('totalTrips', fmtN(total));
        const avgSalary = list.length ? list.reduce((a, e) => a + (+e.salary || 0), 0) / list.length : 0;
        bind('avgTripCost', list.length ? fmtN(avgSalary + S.tankerCost) : '0');

        const box = $('#employees');
        if (!list.length) {
            box.innerHTML = `<div class="empty">
                <svg viewBox="0 0 120 80"><use href="#i-tanker" x="12" y="18" width="96" height="44" opacity=".35"/><circle cx="96" cy="20" r="12" fill="none" stroke="#2b3547" stroke-width="2" stroke-dasharray="4 3"/><path d="M96 15v10M91 20h10" stroke="#d4af37" stroke-width="2"/></svg>
                <div style="font-size:16px;font-weight:300">No drivers hired yet</div>
                <div class="muted">Hire employees to run resupply missions for your station.</div></div>`;
            return;
        }
        box.innerHTML = list.map(e => {
            const [c, bg] = AV[hashStr(e.citizenId) % AV.length];
            const ini = String(e.name || '?').split(' ').map(s => s[0] || '').join('').slice(0, 2).toUpperCase();
            const share = total ? (+e.deliveries || 0) / total * 100 : 0;
            return `<div class="card emp">
                <div class="emp-top">
                    <div class="avatar" style="color:${c};background:${bg};box-shadow:0 0 0 2px ${c}40">${esc(ini)}</div>
                    <div><div class="emp-name">${esc(e.name)}</div><div class="emp-id">${esc(e.citizenId)}</div></div>
                    <div class="emp-actions">
                        <button class="icon-btn" data-salary="${esc(e.citizenId)}" title="Edit salary"><svg><use href="#i-edit"/></svg></button>
                        <button class="icon-btn danger" data-fire="${esc(e.citizenId)}" title="Fire employee"><svg><use href="#i-trash"/></svg></button>
                    </div>
                </div>
                <div class="emp-stats">
                    <div><span class="label">Salary / trip</span><b>$${fmtN(e.salary)}</b></div>
                    <div><span class="label">Deliveries</span><b>${fmtN(e.deliveries)}</b></div>
                </div>
                <div>
                    <div style="display:flex;justify-content:space-between;margin-bottom:6px"><span class="label">Share of deliveries</span><span class="mono muted" style="font-size:11px">${Math.round(share)}%</span></div>
                    <div class="share-bar"><div style="width:${share}%"></div></div>
                </div>
            </div>`;
        }).join('');
    }

    function renderCountdown() {
        clearInterval(countdownTimer);
        const active = S.fuel <= 0 && S.zeroSince != null;
        $('#alert-term').classList.toggle('show', active && S.isOwner);
        $('#prot-term').classList.toggle('show', active && S.isOwner);
        if (!active) return;
        const deadline = S.zeroSince + BASE_GRACE_HOURS * (1 + S.protDays) * 3600e3;
        const tick = () => {
            const s = Math.floor((deadline - Date.now()) / 1000);
            if (s <= 0) { bind('termCountdown', 'TERMINATED'); clearInterval(countdownTimer); return; }
            bind('termCountdown', [s / 3600 | 0, (s % 3600) / 60 | 0, s % 60].map(v => String(v).padStart(2, '0')).join(':'));
        };
        tick();
        countdownTimer = setInterval(tick, 1000);
    }

    // ==================== QUICK CARD ==================== //
    // First interaction with the station NPC. Views: home | info | buy | tos
    let cardView = 'home';
    let mode = null;                   // 'card' | 'dash'

    const icon = (id, cls = '') => `<svg class="${cls}"><use href="#${id}"/></svg>`;
    const initials = n => String(n || '?').split(' ').map(s => s[0] || '').join('').slice(0, 2).toUpperCase();

    function cardRole() {
        if (d.isOwner) return { key: 'owner', pill: 'gold', text: 'Your Station' };
        if (d.isEmployee) return { key: 'employee', pill: 'info', text: 'Employed Here' };
        if (d.forSale) return { key: 'sale', pill: 'ok', text: 'For Sale' };
        return { key: 'owned', pill: 'neutral', text: 'Privately Owned' };
    }

    function cardHeader(back) {
        const brand = d.brand || {};
        return `<div class="qhead">
            ${back ? `<button class="qicon-btn" data-card="home" title="Back">${icon('i-arrow', 'flip')}</button>`
                   : `<div class="brand-mark">${icon('i-drop')}</div>`}
            <div class="qtitle">
                <div class="qbrand">${esc(brand.name || 'Fuel Co.')}</div>
                <div class="qname">${esc(d.stationName || 'Station')}</div>
                <div class="qsub">Station #${d.stationId}${d.tier != null ? ` · Tier ${d.tier}` : ''}${d.pumps != null ? ` · ${d.pumps} pumps` : ''}</div>
            </div>
            <button class="qicon-btn" data-action="close" title="Close">${icon('i-x')}</button>
        </div>`;
    }

    function fuelWidget() {
        return `<div class="fuel-widget">
            <div class="fw-top"><span class="label">Fuel Stock</span><span class="fw-status" data-level-status><i></i><span></span></span></div>
            <div class="fw-pct"><b data-bind="pct">0</b><small>%</small></div>
            <div class="fw-capsule"><div class="fw-liquid"></div><div class="fw-ticks"><i style="left:25%"></i><i style="left:50%"></i><i style="left:75%"></i></div><div class="fw-low"></div></div>
            <div class="fw-foot"><span><b data-bind="fuel">0</b> L</span><span>of <span data-bind="maxFuel">0</span> L</span></div>
        </div>`;
    }

    function termAlert() {
        if (!(S.fuel <= 0 && S.zeroSince != null)) return '';
        return `<div class="qalert">
            <div class="kpi-icon red">${icon('i-warn')}</div>
            <div><b>Tank empty</b><span>Repossession in</span></div>
            <div class="qcount mono" data-bind="termCountdown">--:--:--</div>
        </div>`;
    }

    function ownerRow() {
        if (d.forSale && !d.isOwner) return `<div class="qowner sale">
            <div class="kpi-icon green">${icon('i-tag')}</div>
            <div><span class="label">Asking price</span><b class="mono qprice">$${fmtN(d.salePrice)}</b></div>
            ${d.owner && d.owner !== 'None' ? `<div class="qowner-by">Listed by<br><b>${esc(d.owner)}</b></div>` : ''}
        </div>`;
        const [c, bg] = AV[hashStr(d.owner) % AV.length];
        return `<div class="qowner">
            <div class="avatar" style="color:${c};background:${bg};box-shadow:0 0 0 2px ${c}40">${esc(initials(d.owner))}</div>
            <div><span class="label">Owned by</span><b>${esc(d.owner || 'Unknown')}</b></div>
            <span class="pill neutral">${icon('i-lock', 'pill-ic')}Private</span>
        </div>`;
    }

    function cardHome() {
        const role = cardRole();
        const customersLabel = d.isOwner ? 'Customers (since payout)' : 'Customers';
        let extra = '', actions = '';

        if (role.key === 'owner') {
            const days = S.protDays;
            extra = `<div class="qrow">
                <div class="qmini"><span class="label">Available Income</span><b class="mono" style="color:var(--gold-2)">$${fmtN(d.totalIncome)}</b></div>
                <div class="qmini"><span class="label">Protection</span><b class="${days > 0 ? '' : 'warn'}">${icon('i-shield-sm', 'inline-ic')}${days > 0 ? `+${days} day${days > 1 ? 's' : ''}` : 'None'}</b></div>
            </div>${termAlert()}`;
            actions = `<button class="btn btn-gold btn-lg btn-block" data-card-action="manage">${icon('i-grid')}Manage Station</button>`;
        } else if (role.key === 'employee') {
            const me = d.myEmployment || {};
            extra = `<div class="qrow">
                <div class="qmini"><span class="label">Your Deliveries</span><b class="mono">${fmtN(me.deliveries)}</b></div>
                <div class="qmini"><span class="label">Salary / Trip</span><b class="mono">$${fmtN(me.salary)}</b></div>
            </div>`;
            actions = `<button class="btn btn-gold btn-lg btn-block" data-card-action="manage">${icon('i-truck')}Open Work Menu</button>`;
        } else if (role.key === 'sale') {
            extra = ownerRow() + termAlert();
            actions = `<button class="btn btn-green btn-lg btn-block" data-card="buy">${icon('i-wallet')}Buy This Station</button>`;
        } else {
            extra = ownerRow();
        }

        return cardHeader(false) + `<div class="qbody">
            <div class="qstatus">
                <span class="pill ${role.pill}"><span class="dot"></span>${role.text}</span>
                <span class="pill" data-level-pill></span>
            </div>
            <div class="qhero">
                <div data-tank="sm"></div>
                <div class="qstats">
                    <div class="qstat"><div class="kpi-icon gold">${icon('i-drop')}</div><div><b><span data-bind="fuel">0</span> L</b><span>Fuel in stock</span></div></div>
                    <div class="qstat"><div class="kpi-icon green">${icon('i-pump')}</div><div><b class="lcd-mini">$${fmtP(S.price)}</b><span>Pump price / L</span></div></div>
                    <div class="qstat"><div class="kpi-icon blue">${icon('i-car')}</div><div><b>${fmtN(d.totalCustomers)}</b><span>${customersLabel}</span></div></div>
                </div>
            </div>
            ${extra}
            <div class="qactions">
                ${actions}
                <button class="btn btn-block" data-card="info">${icon('i-info')}Station Info</button>
            </div>
        </div>`;
    }

    function cardInfo() {
        const role = cardRole();
        const up = S.upgrades.map(u => {
            const cap = Math.min(u.cap, u.tiers.length);
            const pips = u.tiers.map((_, i) => `<i class="${i < u.level ? 'on' : i >= cap ? 'locked' : ''}"></i>`).join('');
            return `<div class="qupg"><div class="kpi-icon gold">${icon(u.icon)}</div><div class="qupg-txt"><b>${u.title}</b><span>${u.fmt(u.at(u.level))}</span></div><div class="pips">${pips}</div></div>`;
        }).join('');
        const soldLabel = d.isOwner ? 'Sold since payout' : 'Fuel sold';
        let action = '';
        if (role.key === 'owner') action = `<button class="btn btn-gold btn-block" data-card-action="manage">${icon('i-grid')}Manage Station</button>`;
        else if (role.key === 'employee') action = `<button class="btn btn-gold btn-block" data-card-action="manage">${icon('i-truck')}Open Work Menu</button>`;
        else if (role.key === 'sale') action = `<button class="btn btn-green btn-block" data-card="buy">${icon('i-wallet')}Buy for $${fmtN(d.salePrice)}</button>`;

        return cardHeader(true) + `<div class="qbody">
            <div class="qsection-title">${icon('i-info')}Station Details<span class="spacer"></span><span class="pill ${role.pill}">${role.text}</span></div>
            ${role.key === 'owner' || role.key === 'employee' ? `<div class="qowner">
                <div class="avatar" style="color:var(--gold);background:var(--gold-soft);box-shadow:0 0 0 2px rgba(212,175,55,.3)">${esc(initials(d.owner))}</div>
                <div><span class="label">Owner</span><b>${esc(d.owner)}</b></div>
            </div>` : ownerRow()}
            ${fuelWidget()}
            ${termAlert()}
            <div class="qgrid">
                <div class="qtile"><span class="label">Pump price</span><b class="mono" style="color:#7dffb0">$${fmtP(S.price)}</b></div>
                <div class="qtile"><span class="label">Price limit</span><b class="mono">$${fmtP(S.maxPrice)}</b></div>
                <div class="qtile"><span class="label">Customers</span><b class="mono">${fmtN(d.totalCustomers)}</b></div>
                <div class="qtile"><span class="label">${soldLabel}</span><b class="mono">${fmtN(d.totalSales)} L</b></div>
                <div class="qtile"><span class="label">Employees</span><b class="mono">${S.employees.length}</b></div>
                <div class="qtile"><span class="label">Tanker load</span><b class="mono">${fmtN(S.truckCap)} L</b></div>
            </div>
            <div class="qsection-title">${icon('i-up')}Upgrades</div>
            <div class="qupgs">${up}</div>
            ${action ? `<div class="qactions">${action}</div>` : ''}
        </div>`;
    }

    function cardBuy() {
        const perks = [
            ['i-lock', 'Full ownership of the station'],
            ['i-wallet', '100% of fuel sales income (ownership tax on withdrawal)'],
            ['i-users', 'Hire and manage delivery drivers'],
            ['i-tank', `${fmtN(S.maxFuel)} L storage tank`],
            ['i-truck', `Resupply missions with a ${fmtN(S.truckCap)} L tanker`],
            ['i-up', 'Upgrades, pricing control and protection'],
        ].map(([ic, t]) => `<div class="qperk">${icon('i-check', 'ok-ic')}<span>${t}</span></div>`).join('');
        return cardHeader(true) + `<div class="qbody">
            <div class="qbuy-hero">
                <span class="label">Asking price</span>
                <div class="qbuy-price mono">$${fmtN(d.salePrice)}</div>
                <span class="hint">Paid from your bank account</span>
            </div>
            ${termAlert()}
            <div class="qsection-title">${icon('i-check')}What you get</div>
            <div class="qperks">${perks}</div>
            ${fuelWidget()}
            <div class="qactions">
                <button class="btn btn-green btn-lg btn-block" data-card="tos">${icon('i-wallet')}Continue to Purchase</button>
                <button class="btn btn-block" data-card="home">Back</button>
            </div>
        </div>`;
    }

    function cardTos() {
        return cardHeader(true) + `<div class="qbody">
            <div class="qtos-head">${icon('i-warn')}<b>Terms of Service</b></div>
            <div class="qtos">
                <p>By proceeding with this purchase, you acknowledge and accept the following <b>Anti-Exploit Policy</b>:</p>
                <ul>
                    <li>Purchasing stations that are "Fully Upgraded" due to bugs or exploits is <b>strictly prohibited</b>.</li>
                    <li><b>Duty to report:</b> any technical issues or bugs must be reported to the Government immediately. Using them for advantage is a criminal offense.</li>
                    <li><b>Suspicious activity:</b> the Reserve Authority reserves the right to flag any transaction deemed suspicious.</li>
                    <li><b>Mandatory summons:</b> flagged citizens may be summoned for an interview or court hearing to verify legitimacy. Failure to comply will result in immediate seizure.</li>
                    <li>You are responsible for verifying the legitimacy of the station's state before buying.</li>
                </ul>
                <div class="qtos-box"><b>Violations will result in</b>Heavy financial fines · Immediate asset seizure · Forced asset degradation</div>
                <div class="hint">${icon('i-info', 'inline-ic')}This action is logged and monitored by the Reserve.</div>
            </div>
            <label class="qcheck"><input type="checkbox" id="tos-check"><span></span>I confirm this station is legitimate and I accept the Anti-Exploit Policy.</label>
            <div class="qactions">
                <button class="btn btn-red btn-lg btn-block" id="tos-accept" data-card-action="purchase" disabled>I Understand &amp; Accept · $${fmtN(d.salePrice)}</button>
                <button class="btn btn-block" data-card="buy">Cancel</button>
            </div>
        </div>`;
    }

    function renderCard(view = cardView) {
        cardView = view;
        const views = { home: cardHome, info: cardInfo, buy: cardBuy, tos: cardTos };
        $('#qcard').innerHTML = (views[view] || cardHome)();
        mountTanks();
    }

    function setMode(m) {
        mode = m;
        $('#qwrap').classList.toggle('show', m === 'card');
        $('#qwrap').classList.remove('leaving');
        $('#pwrap').classList.toggle('show', m === 'pump');
        $('.stage').style.display = m === 'dash' ? '' : 'none';
    }

    function enterDashboard() {
        closeModals();
        go('dashboard');
        setMode('dash');
        const stage = $('.stage');
        stage.classList.remove('enter');
        void stage.offsetWidth;            // restart the entrance animation
        stage.classList.add('enter');
    }

    // Card slides out, dashboard scales in.
    function cardToDashboard() {
        const wrap = $('#qwrap');
        wrap.classList.add('leaving');
        setTimeout(() => { if (mode === 'card') enterDashboard(); }, 200);
    }

    // ==================== RETRO PUMP TERMINAL ==================== //
    // Vehicle fuel is 0-100 "litres". Mirrors the old terminal: the player can add up to
    // what the car still needs, capped by the station's stock; cost is ceil(litres * price).
    let pump = null;

    // Mechanical counter: one rolling wheel per digit.
    function wheelMarkup(intDigits, decDigits) {
        const cell = () => `<span class="wheel"><span class="strip">${'0123456789'.split('').map(n => `<i>${n}</i>`).join('')}</span></span>`;
        return `<span class="wheels">${Array.from({ length: intDigits }, cell).join('')}${decDigits ? `<span class="wdot">.</span>${Array.from({ length: decDigits }, cell).join('')}` : ''}</span>`;
    }
    function setWheels(el, value, intDigits, decDigits) {
        const txt = Number(value).toFixed(decDigits).replace('.', '').padStart(intDigits + decDigits, '0').slice(-(intDigits + decDigits));
        [...el.querySelectorAll('.strip')].forEach((strip, i) => {
            strip.style.transform = `translateY(${-Number(txt[i]) * 10}%)`;
        });
    }

    // Analog tank gauge: E at the left, F at the right.
    function gaugeMarkup() {
        const cx = 110, cy = 104, r = 80;
        const pt = (t, rr) => { const a = Math.PI * (1 - t); return [cx + rr * Math.cos(a), cy - rr * Math.sin(a)]; };
        let ticks = '';
        for (let i = 0; i <= 16; i++) {
            const t = i / 16, major = i % 4 === 0;
            const [x0, y0] = pt(t, major ? r - 14 : r - 8), [x1, y1] = pt(t, r);
            ticks += `<line x1="${x0}" y1="${y0}" x2="${x1}" y2="${y1}" stroke="#1b1b1b" stroke-width="${major ? 3 : 1.5}" stroke-linecap="round"/>`;
        }
        const [ex, ey] = pt(0, r - 28), [hx, hy] = pt(.5, r - 30), [fx, fy] = pt(1, r - 28);
        const [rz0x, rz0y] = pt(0, r - 3), [rz1x, rz1y] = pt(.125, r - 3);
        return `<svg viewBox="0 0 220 124" class="pgauge-svg">
            <path d="M${pt(0, r - 3)} A${r - 3} ${r - 3} 0 0 1 ${pt(1, r - 3)}" fill="none" stroke="#d9cfb8" stroke-width="6"/>
            <path d="M${rz0x} ${rz0y} A${r - 3} ${r - 3} 0 0 1 ${rz1x} ${rz1y}" fill="none" stroke="#c0392b" stroke-width="6"/>
            <path id="pg-fill" d="" fill="none" stroke="#e0a526" stroke-width="6" opacity=".85"/>
            ${ticks}
            <text x="${ex}" y="${ey + 4}" class="pg-lbl">E</text>
            <text x="${hx}" y="${hy + 4}" class="pg-lbl sm">½</text>
            <text x="${fx}" y="${fy + 4}" class="pg-lbl">F</text>
            <g id="pg-target" class="pg-needle"><path d="M${cx - 2} ${cy} L${cx} ${cy - r + 16} L${cx + 2} ${cy}Z" fill="#e0a526" opacity=".9"/></g>
            <g id="pg-current" class="pg-needle"><path d="M${cx - 3.5} ${cy} L${cx} ${cy - r + 10} L${cx + 3.5} ${cy}Z" fill="#b3261e"/></g>
            <circle cx="${cx}" cy="${cy}" r="11" fill="url(#chromeG)" stroke="#6b6b6b"/>
            <circle cx="${cx}" cy="${cy}" r="4" fill="#2a2a2a"/>
            <defs><radialGradient id="chromeG" cx=".35" cy=".3"><stop offset="0" stop-color="#fff"/><stop offset=".5" stop-color="#b9b9b9"/><stop offset="1" stop-color="#5c5c5c"/></radialGradient></defs>
        </svg>`;
    }

    function pumpMarkup(p) {
        const brand = (p.brand && p.brand.short) || 'FUEL';
        return `<div class="pump">
            <div class="pglobe"><div class="pglobe-glass"><span>${esc(brand)}</span><small>REGULAR</small></div></div>
            <div class="pbody">
                <div class="pplate">
                    <span>${esc(p.stationName || 'Gas Station')}</span>
                    <button class="pclose" data-pump="cancel" title="Hang up">${icon('i-x')}</button>
                </div>

                <div class="pcounter">
                    <div class="pc-row big"><label>TOTAL SALE</label><b class="cur">$</b><span data-w="sale">${wheelMarkup(4, 2)}</span></div>
                    <div class="pc-row"><label>LITRES</label><span data-w="litres">${wheelMarkup(3, 0)}</span><b class="unit">L</b></div>
                    <div class="pc-row small"><label>PRICE / LITRE</label><b class="cur">$</b><span data-w="ppl">${wheelMarkup(2, 2)}</span></div>
                </div>

                <div class="pgauge">
                    ${gaugeMarkup()}
                    <div class="pg-caption"><span class="dot cur"></span>NOW <b data-p="now">0%</b><span class="dot tgt"></span>AFTER <b data-p="after">0%</b></div>
                </div>

                <div class="pselect">
                    <button class="parrow" data-pstep="-1" title="Less">${arrowSvg(false)}</button>
                    <div class="pamount"><b data-p="amount">0</b><small>LITRES</small></div>
                    <button class="parrow" data-pstep="1" title="More">${arrowSvg(true)}</button>
                </div>

                <div class="pkeys">
                    <button class="pkey" data-preset="10">10 L</button>
                    <button class="pkey" data-preset="25">25 L</button>
                    <button class="pkey" data-preset="50">50 L</button>
                    <button class="pkey fill" data-preset="fill">FILL</button>
                </div>

                <div class="ppay">
                    <span>PAY BY</span>
                    <div class="pswitch" data-pay-switch>
                        <button data-pay="bank">CARD</button>
                        <button data-pay="cash">CASH</button>
                        <i class="knob"></i>
                    </div>
                </div>

                <div class="pnote" data-p="note"></div>

                <button class="pstart" data-pump="start"><span data-p="startLabel">START PUMP</span><small data-p="startCost">$0</small><i class="pprog" data-p="prog"></i></button>
            </div>
            <div class="pbase"></div>
        </div>`;
    }

    function arrowSvg(up) {
        return `<svg viewBox="0 0 40 40"><path d="${up ? 'M20 8 L34 30 L6 30Z' : 'M20 32 L34 10 L6 10Z'}" fill="currentColor"/></svg>`;
    }

    function pumpLimit() {
        const need = Math.max(0, 100 - pump.currentFuel);
        return Math.floor(pump.stock > 0 ? Math.min(need, pump.stock) : need);
    }

    function setLitres(l) {
        pump.litres = clamp(Math.round(l), 0, pumpLimit());
        renderPump();
    }

    function renderPump() {
        const root2 = $('#pwrap');
        const limit = pumpLimit(), l = pump.litres, cost = Math.ceil(l * pump.price);
        setWheels($('[data-w="sale"]', root2), cost, 4, 2);
        setWheels($('[data-w="litres"]', root2), l, 3, 0);
        setWheels($('[data-w="ppl"]', root2), pump.price, 2, 2);
        $('[data-p="amount"]', root2).textContent = l;

        const now = clamp(pump.currentFuel, 0, 100), after = clamp(pump.currentFuel + l, 0, 100);
        $('#pg-current').style.transform = `rotate(${-90 + 180 * now / 100}deg)`;
        $('#pg-target').style.transform = `rotate(${-90 + 180 * after / 100}deg)`;
        $('#pg-fill').setAttribute('d', l > 0 ? gaugeArc(now, after) : '');
        $('[data-p="now"]', root2).textContent = Math.round(now) + '%';
        $('[data-p="after"]', root2).textContent = Math.round(after) + '%';

        $$('[data-preset]', root2).forEach(b => {
            const v = b.dataset.preset === 'fill' ? limit : +b.dataset.preset;
            b.disabled = limit <= 0 || (b.dataset.preset !== 'fill' && v > limit);
            b.classList.toggle('on', limit > 0 && l === v);
        });
        $$('[data-pstep]', root2).forEach(b => b.disabled = limit <= 0);
        $$('[data-pay]', root2).forEach(b => b.classList.toggle('on', b.dataset.pay === pump.payment));
        $('[data-pay-switch]', root2).classList.toggle('cash', pump.payment === 'cash');

        const note = pump.currentFuel >= 100 ? 'Tank is already full'
            : limit <= 0 ? 'Pump empty — station is out of fuel'
            : limit < 100 - pump.currentFuel ? `Station can only dispense ${limit} L`
            : '';
        $('[data-p="note"]', root2).textContent = note;
        $('[data-p="note"]', root2).style.display = note ? '' : 'none';

        const start = $('[data-pump="start"]', root2);
        start.disabled = l <= 0;
        $('[data-p="startCost"]', root2).textContent = l > 0 ? `$${fmtN(cost)} · ${pump.payment === 'cash' ? 'CASH' : 'CARD'}` : 'SELECT LITRES';
    }

    // Gold arc on the pump gauge between two fuel percentages
    function gaugeArc(from, to) {
        const cx = 110, cy = 104, r = 77;
        const pt = t => { const a = Math.PI * (1 - t); return `${cx + r * Math.cos(a)} ${cy - r * Math.sin(a)}`; };
        return to > from ? `M${pt(from / 100)} A${r} ${r} 0 0 1 ${pt(to / 100)}` : '';
    }

    // ---- Dispensing: the terminal stays up while fuel flows (Lua drives start / end) ----
    let dispenseRaf = 0, dispenseTimer = 0;

    function renderDispense(l, p) {
        const r2 = $('#pwrap');
        const now = clamp(pump.currentFuel + l, 0, 100), after = clamp(pump.currentFuel + pump.litres, 0, 100);
        setWheels($('[data-w="sale"]', r2), Math.ceil(l * pump.price), 4, 2);
        setWheels($('[data-w="litres"]', r2), Math.floor(l), 3, 0);
        $('#pg-current').style.transform = `rotate(${-90 + 180 * now / 100}deg)`;
        $('#pg-fill').setAttribute('d', gaugeArc(now, after));
        $('[data-p="now"]', r2).textContent = Math.round(now) + '%';
        $('[data-p="prog"]', r2).style.width = (p * 100).toFixed(1) + '%';
    }

    function setStartText(label, small) {
        const r2 = $('#pwrap');
        $('[data-p="startLabel"]', r2).textContent = label;
        $('[data-p="startCost"]', r2).textContent = small;
    }

    function beginAuthorise() {
        pump.dispensing = true;
        stopHold();
        $('.pump', $('#pwrap')).classList.add('dispensing');
        renderDispense(0, 0);
        setStartText('AUTHORISING', `${pump.litres} L · ${pump.payment === 'cash' ? 'CASH' : 'CARD'}`);
        const note = $('[data-p="note"]', $('#pwrap'));
        note.textContent = 'Press X to stop pumping';
        note.style.display = '';
    }

    function pumpDispense(data) {
        if (!pump || !pump.dispensing) return;
        const dur = Math.max(500, +data.duration || 3000), t0 = performance.now();
        let lastWheel = -1;
        const step = now => {
            if (!pump || !pump.dispensing) return;
            const p = Math.min(1, (now - t0) / dur);
            const l = pump.litres * p;
            // Wheels roll on their own transition; feeding them every frame would make them jitter
            if (now - lastWheel > 110 || p >= 1) { renderDispense(l, p); lastWheel = now; }
            else $('[data-p="prog"]', $('#pwrap')).style.width = (p * 100).toFixed(1) + '%';
            setStartText('PUMPING', `${Math.floor(p * 100)}% · ${Math.floor(l)} / ${pump.litres} L`);
            if (p < 1) dispenseRaf = requestAnimationFrame(step);
        };
        dispenseRaf = requestAnimationFrame(step);
    }

    function pumpDone(data) {
        if (!pump || !pump.dispensing) return;
        cancelAnimationFrame(dispenseRaf);
        const litres = Math.max(0, +data.litres || 0);
        renderDispense(litres, pump.litres > 0 ? Math.min(1, litres / pump.litres) : 1);
        const el = $('.pump', $('#pwrap'));
        el.classList.add(data.ok ? 'done-ok' : 'done-fail');
        if (data.ok) setStartText('PAID', `${litres} L · $${fmtN(Math.ceil(litres * pump.price))} · ${pump.payment === 'cash' ? 'CASH' : 'CARD'}`);
        else setStartText(data.label || 'DECLINED', 'NOTHING WAS CHARGED');
        $('[data-p="note"]', $('#pwrap')).textContent = data.ok ? 'Thank you · Drive safe' : (data.message || 'Refuel failed');
        clearTimeout(dispenseTimer);
        dispenseTimer = setTimeout(() => { if (pump && pump.dispensing) closePumpUI(false); }, 1800);
    }

    let holdTimer = null, holdDelay = null;
    function stopHold() { clearTimeout(holdDelay); clearInterval(holdTimer); holdDelay = holdTimer = null; }

    function closePumpUI(sendClose) {
        stopHold();
        cancelAnimationFrame(dispenseRaf);
        clearTimeout(dispenseTimer);
        if (sendClose) post('closeRefuelTerminal');
        pump = null;
        setMode(null);
        releaseHost();
    }

    // Hides the UI layer unless something is still on it (station UI or the tanker unload)
    function releaseHost() {
        if (mode || unl) return;
        host.style.display = 'none';
        if (!(window.BuckyCan && BuckyCan.isShown())) document.body.style.display = 'none';
    }

    // ==================== UI HELPERS ==================== //
    function toast(title, msg, type = '') {
        const el = document.createElement('div');
        el.className = 'toast ' + type;
        el.innerHTML = `<small>${esc(title)}</small><div>${esc(msg)}</div>`;
        $('#toasts').appendChild(el);
        setTimeout(() => { el.classList.add('out'); setTimeout(() => el.remove(), 300); }, 3200);
    }

    function go(page) {
        $$('.nav-item').forEach(n => n.classList.toggle('active', n.dataset.page === page));
        $$('.page').forEach(p => p.classList.toggle('active', p.id === 'page-' + page));
        $('main').scrollTop = 0;
    }

    const openModal = id => $(id).classList.add('show');
    const closeModals = () => $$('.modal.show').forEach(m => m.classList.remove('show'));

    let confirmFn = null;
    // Purchase layout: a before -> after comparison, optional level pips and the cost line
    function purchaseBody({ lead, change, level, cost }) {
        let h = lead ? `<p class="cf-lead">${lead}</p>` : '';
        if (change) h += `
            <div class="cf-compare">
                <div class="cf-side"><small>${change.fromTag}</small><b>${change.from}</b></div>
                <div class="cf-arrow"><svg viewBox="0 0 24 24"><path d="M5 12h13M13 6l6 6-6 6"/></svg></div>
                <div class="cf-side up"><small>${change.toTag}</small><b>${change.to}</b>${change.delta ? `<em>${change.delta}</em>` : ''}</div>
            </div>`;
        if (level) h += `
            <div class="cf-pips"><span>${Array.from({ length: level.cap }, (_, i) =>
                `<i class="${i < level.now ? 'on' : i === level.now ? 'next' : ''}"></i>`).join('')}</span>
                <small>Level ${level.now + 1} of ${level.cap}</small></div>`;
        h += `
            <div class="cf-cost">
                <div><span>Total cost</span><small>Charged to your bank account</small></div>
                <div class="cf-price"><b>${fmtMoneyShort(cost)}</b>${cost >= 1e6 ? `<small>$${fmtN(cost)}</small>` : ''}</div>
            </div>`;
        return h;
    }

    function confirmBox({ title, sub = '', body, ok = 'Confirm', danger = false, icon = 'i-check' }, fn) {
        $('#confirm-title').textContent = title;
        $('#confirm-sub').textContent = sub;
        $('#confirm-body').innerHTML = body.trim().startsWith('<div') || body.trim().startsWith('<p') ? body : `<p class="cf-lead">${body}</p>`;
        $('#confirm-ok').textContent = ok;
        $('#confirm-ok').className = 'btn ' + (danger ? 'btn-red' : 'btn-gold');
        $('#confirm-box').classList.toggle('danger', danger);
        $('#confirm-icon').className = 'kpi-icon ' + (danger ? 'red' : 'gold');
        $('#confirm-icon').innerHTML = `<svg><use href="#${icon}"/></svg>`;
        confirmFn = fn;
        openModal('#modal-confirm');
    }

    // Marks an action as waiting for the server; cleared by the next update().
    function send(action, payload, busyKey) {
        busy = busyKey || null;
        post(action, Object.assign({ stationId: d.stationId }, payload));
        if (busy) render();
    }

    function setPending(p) {
        pendingPrice = Math.round(clamp(p, 0.1, S.maxPrice) * 100) / 100;
        renderPricing();
    }

    // ==================== EVENTS ==================== //
    root.addEventListener('click', e => {
        const t = e.target.closest('button, [data-close]');
        if (!t) return;

        if (t.hasAttribute('data-close')) { closeModals(); return; }
        if (mode === 'pump') {
            if (pump && pump.dispensing) return;
            if (t.dataset.preset) setLitres(t.dataset.preset === 'fill' ? pumpLimit() : +t.dataset.preset);
            else if (t.dataset.pay) { pump.payment = t.dataset.pay; renderPump(); }
            else if (t.dataset.pump === 'cancel') closePumpUI(true);
            else if (t.dataset.pump === 'start' && pump.litres > 0) {
                post('confirmRefuelOrder', { liters: pump.litres, paymentType: pump.payment, stationId: pump.stationId, netId: pump.netId });
                beginAuthorise();
            }
            return;
        }
        if (t.dataset.card) { renderCard(t.dataset.card); render(); return; }
        if (t.dataset.cardAction === 'manage') { cardToDashboard(); return; }
        if (t.dataset.cardAction === 'purchase') {
            if (!$('#tos-check').checked) return;
            post('purchase', { stationId: d.stationId });
            closeUI();
            return;
        }
        if (t.dataset.page) { go(t.dataset.page); return; }
        if (t.dataset.goto) { go(t.dataset.goto); return; }
        if (t.dataset.step) { setPending(pendingPrice + parseFloat(t.dataset.step)); return; }

        if (t.dataset.buy) {
            const u = S.upgrades.find(x => x.type === t.dataset.buy), next = u.tiers[u.level];
            const now = u.at(u.level), after = u.at(u.level + 1);
            confirmBox({ title: `Upgrade ${u.title}`, sub: `Station upgrade · Level ${u.level} → ${u.level + 1}`, icon: u.icon, ok: 'Buy Upgrade',
                body: purchaseBody({
                    lead: u.desc,
                    change: { fromTag: `Current · Lvl ${u.level}`, from: u.fmt(now), toTag: `After · Lvl ${u.level + 1}`, to: u.fmt(after),
                              delta: after > now ? '+' + u.fmt(after - now) : '' },
                    level: { now: u.level, cap: u.cap },
                    cost: +next.cost,
                }) },
                () => send('purchaseUpgrade', { type: u.type }, 'upg-' + u.type));
            return;
        }
        if (t.dataset.prot) {
            const i = +t.dataset.prot, tier = S.protTiers[i - 1];
            const days = n => `${n} day${n === 1 ? '' : 's'}`;
            confirmBox({ title: 'Buy Termination Protection', sub: `Protection tier ${i} · +${days(tier.days)}`, icon: 'i-shield-sm', ok: 'Add Protection',
                body: purchaseBody({
                    lead: 'Extra days your station survives with an empty tank, on top of the 24-hour grace period.',
                    change: { fromTag: 'Current buffer', from: days(S.protDays), toTag: 'New buffer', to: days(S.protDays + tier.days),
                              delta: `+${days(tier.days)}` },
                    cost: +tier.cost,
                }) },
                () => send('buyProtection', { tier: i }, 'prot-' + i));
            return;
        }
        if (t.dataset.fire) {
            const emp = S.employees.find(x => x.citizenId === t.dataset.fire);
            confirmBox({ title: 'Fire Employee', danger: true, icon: 'i-trash', ok: 'Fire',
                body: `Remove <b>${esc(emp && emp.name)}</b> from your station? They will lose access to resupply missions.` },
                () => send('fire', { citizenId: t.dataset.fire }));
            return;
        }
        if (t.dataset.salary) {
            const emp = S.employees.find(x => x.citizenId === t.dataset.salary);
            $('#salary-name').textContent = emp ? emp.name : '';
            $('#salary-input').value = emp ? emp.salary : '';
            $('#salary-input').dataset.cid = t.dataset.salary;
            $('#salary-err').classList.remove('show');
            openModal('#modal-salary');
            return;
        }

        switch (t.dataset.action || t.id) {
            case 'close': closeUI(); break;
            case 'withdraw':
                send('withdraw', {}, 'withdraw');
                break;
            case 'best': setPending(bestPrice()); break;
            case 'savePrice':
                send('setFuelPrice', { price: pendingPrice.toFixed(2) }, 'price');
                break;
            case 'resupply':
                post('spawnTanker', { stationId: d.stationId });
                closeUI();
                break;
            case 'hire':
                $('#hire-id').value = '';
                $('#hire-err').classList.remove('show');
                openModal('#modal-hire');
                $('#hire-id').focus();
                break;
            case 'hire-confirm': {
                const id = parseInt($('#hire-id').value, 10);
                if (!id || id < 1) { $('#hire-err').classList.add('show'); return; }
                const salary = Math.max(1, parseInt($('#hire-salary').value, 10) || 10000);
                closeModals();
                send('hire', { playerId: id, salary });
                break;
            }
            case 'salary-confirm': {
                const salary = parseInt($('#salary-input').value, 10);
                if (!salary || salary < 1) { $('#salary-err').classList.add('show'); return; }
                closeModals();
                send('updateSalary', { citizenId: $('#salary-input').dataset.cid, salary });
                break;
            }
            case 'listSale':
                $('#sale-input').value = '';
                $('#sale-err').classList.remove('show');
                openModal('#modal-sale');
                $('#sale-input').focus();
                break;
            case 'sale-confirm': {
                const price = parseInt($('#sale-input').value, 10);
                if (!price || price < 1) { $('#sale-err').classList.add('show'); return; }
                closeModals();
                send('listForSale', { price });
                break;
            }
            case 'cancelSale':
                confirmBox({ title: 'Cancel Sale Listing', ok: 'Cancel Listing', icon: 'i-x',
                    body: 'Take your station off the market? Players will no longer be able to buy it.' },
                    () => send('cancelSale', {}));
                break;
            case 'leaveJob':
                confirmBox({ title: 'Leave Job', danger: true, icon: 'i-logout', ok: 'Leave Job',
                    body: `Resign from <b>${esc(d.stationName)}</b>? You will no longer be able to run deliveries here.` },
                    () => { post('leaveJob', { stationId: d.stationId }); closeUI(); });
                break;
            case 'confirm-ok': {
                const fn = confirmFn; confirmFn = null;
                closeModals();
                if (fn) fn();
                break;
            }
        }
    });

    root.addEventListener('input', e => {
        if (e.target.matches('[data-price-range]')) setPending(parseFloat(e.target.value));
    });

    root.addEventListener('pointerdown', e => {
        const b = e.target.closest('[data-pstep]');
        if (!b || !pump || b.disabled) return;
        const dir = +b.dataset.pstep;
        stopHold();
        setLitres(pump.litres + dir);
        holdDelay = setTimeout(() => { holdTimer = setInterval(() => setLitres(pump.litres + dir), 60); }, 350);
    });
    ['pointerup', 'pointerleave', 'pointercancel'].forEach(ev => root.addEventListener(ev, stopHold));

    root.addEventListener('change', e => {
        if (e.target.id === 'tos-check') $('#tos-accept').disabled = !e.target.checked;
    });

    // ESC closes an open modal first; the global handler in script.js closes the UI otherwise.
    root.addEventListener('keydown', e => {
        if (e.key === 'Escape' && $('.modal.show')) { e.stopPropagation(); closeModals(); }
        if (e.key === 'Enter' && e.target.matches('.input')) {
            const btn = e.target.closest('.modal-box').querySelector('.modal-foot .btn:last-child');
            if (btn) btn.click();
        }
    });

    // ==================== TANKER UNLOAD ==================== //
    // Right-side screen while a resupply tanker unloads at the station: the trailer drains
    // through the hose into the station tank (the same tank graphic as the dashboard). No NUI
    // focus. Lua sends tankerUnload { stationName, brand, current, maxTank, load, deliver,
    // duration } and tankerUnloadEnd { ok, label }.
    let unl = null, unlRaf = 0, unlTimer = 0;
    const UT_WAVE = (() => { let p = 'M40 0'; for (let x = 40; x < 260; x += 40) p += ' q10 -3 20 0 q10 3 20 0'; return p + ' V60 H40Z'; })();
    // Hose from the trailer's rear outlet, along the ground, into the tank's inlet (scene px)
    const HOSE = 'M180 174 Q180 179 186 179 H207 Q214 179 214 172 V157 Q214 150 221 150 H232';

    function unloadTruckSvg() {
        return `<svg class="utruck" viewBox="0 0 220 110">
            <defs>
                <clipPath id="ut-clip"><rect x="54" y="32" width="148" height="48" rx="24"/></clipPath>
                <linearGradient id="ut-shell" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#1a2336"/><stop offset="1" stop-color="#0a0e18"/></linearGradient>
                <linearGradient id="ut-fuel" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#ffd67a"/><stop offset=".22" stop-color="#e8b23a"/><stop offset="1" stop-color="#b8820f"/></linearGradient>
                <linearGradient id="ut-gloss" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#fff" stop-opacity=".22"/><stop offset=".35" stop-color="#fff" stop-opacity="0"/><stop offset="1" stop-color="#000" stop-opacity=".35"/></linearGradient>
            </defs>
            <ellipse cx="108" cy="103" rx="104" ry="4" fill="rgba(0,0,0,.45)"/>
            <rect x="8" y="80" width="198" height="6" rx="2" fill="#374151"/>
            <path d="M48 42 H24 L8 60 V84 H48 Z" fill="#d4af37"/>
            <path d="M42 47 H26 L15 60 H42 Z" fill="#0a0e17" opacity=".75"/>
            <rect x="6" y="72" width="6" height="5" rx="1" fill="#fde68a"/>
            <rect x="48" y="56" width="6" height="26" fill="#2a3242"/>
            <rect x="52" y="30" width="152" height="52" rx="26" fill="url(#ut-shell)"/>
            <g clip-path="url(#ut-clip)">
                <g class="ut-liq" id="ut-liq"><g class="ut-wave"><path d="${UT_WAVE}" fill="url(#ut-fuel)"/></g></g>
            </g>
            <g fill="#9aa4b6" opacity=".45"><rect x="92" y="30" width="3" height="52"/><rect x="128" y="30" width="3" height="52"/><rect x="164" y="30" width="3" height="52"/></g>
            <rect x="52" y="30" width="152" height="52" rx="26" fill="url(#ut-gloss)"/>
            <rect x="52" y="30" width="152" height="52" rx="26" fill="none" stroke="#cdd5e3" stroke-width="3"/>
            <rect x="104" y="24" width="12" height="7" rx="2" fill="#d4af37"/>
            <rect x="148" y="24" width="12" height="7" rx="2" fill="#d4af37"/>
            <rect x="189" y="80" width="6" height="14" fill="#6b778e"/>
            <circle cx="192" cy="88" r="3.2" fill="#d4af37"/>
            <g fill="#0b0f19" stroke="#6b7280" stroke-width="3"><circle cx="28" cy="92" r="9"/><circle cx="136" cy="92" r="9"/><circle cx="158" cy="92" r="9"/></g>
            <g fill="#4b5566"><circle cx="28" cy="92" r="2.5"/><circle cx="136" cy="92" r="2.5"/><circle cx="158" cy="92" r="2.5"/></g>
        </svg>`;
    }

    function unloadMarkup(u) {
        const brand = u.brand || {};
        return `<div class="unload run">
            <div class="qhead">
                <div class="brand-mark">${icon('i-hauler')}</div>
                <div class="qtitle">
                    <div class="qbrand">${esc(brand.name || 'Fuel Co.')}</div>
                    <div class="qname">Tanker Unloading</div>
                    <div class="qsub">${esc(u.stationName || 'Station')}</div>
                </div>
                <span class="pill gold" id="u-pill"><span class="dot"></span>Live</span>
            </div>
            <div class="ubody">
                <div class="uscene">
                    ${unloadTruckSvg()}
                    <div class="utank"><div data-tank="un" data-incoming></div></div>
                    <svg class="uhose" viewBox="0 0 332 200">
                        <path class="uh-outer" d="${HOSE}"/>
                        <path class="uh-inner" d="${HOSE}"/>
                        <path class="uh-flow" d="${HOSE}"/>
                        <rect x="222" y="144" width="11" height="12" rx="2" fill="#6b778e" stroke="#2a3242"/>
                        <g transform="translate(197 179)">
                            <circle r="7" fill="#141b2b" stroke="#d4af37" stroke-width="1.5"/>
                            <g class="uh-rotor"><path d="M0 -5 L1.6 0 L0 5 L-1.6 0Z" fill="#d4af37"/><path d="M-5 0 L0 1.6 L5 0 L0 -1.6Z" fill="#d4af37" opacity=".55"/></g>
                        </g>
                    </svg>
                    <div class="ustamp" id="u-stamp"></div>
                </div>
                <div class="tank-stats">
                    <div><span class="label">Tanker</span><b id="u-truck">0 L</b></div>
                    <div><span class="label">Transferred</span><b id="u-moved" class="gold">+0 L</b></div>
                    <div><span class="label">Station</span><b id="u-station">0 L</b></div>
                </div>
                <div class="uprog"><i id="u-bar"></i><span id="u-pct">Unloading 0%</span></div>
                <div class="uhint" id="u-hint"><kbd>X</kbd>Stop unloading · keep the truck still</div>
            </div>
        </div>`;
    }

    function renderUnload(p) {
        const w = $('#uwrap');
        const moved = unl.deliver * p;
        const truckL = Math.max(0, unl.load - moved);
        const stationL = Math.min(unl.maxTank, unl.current + moved);
        const pct = stationL / unl.maxTank * 100;
        const targetPct = Math.min(100, (unl.current + unl.deliver) / unl.maxTank * 100);
        const tank = $('.tank', w);
        tank.style.setProperty('--level', pct.toFixed(2));
        tank.style.setProperty('--incoming', Math.max(0, targetPct - pct).toFixed(2));
        tank.classList.toggle('is-low', pct <= LOW_PCT);
        tank.classList.toggle('is-mid', pct > LOW_PCT && pct <= 45);
        $('.tank-pct', tank).textContent = Math.floor(pct);
        const truckLevel = unl.load > 0 ? truckL / unl.load : 0;
        $('#ut-liq', w).style.transform = `translateY(${(80 - truckLevel * 48).toFixed(2)}px)`;
        $('#u-truck', w).textContent = fmtN(truckL) + ' L';
        $('#u-moved', w).textContent = '+' + fmtN(moved) + ' L';
        $('#u-station', w).innerHTML = `${fmtN(stationL)} L<small>of ${fmtN(unl.maxTank)}</small>`;
        $('#u-bar', w).style.width = (p * 100).toFixed(1) + '%';
        if (!unl.done) $('#u-pct', w).textContent = `Unloading ${Math.floor(p * 100)}%`;
    }

    function unloadTick(now) {
        if (!unl || unl.done) return;
        const p = Math.min(1, (now - unl.t0) / unl.dur);
        renderUnload(p);
        if (p < 1) unlRaf = requestAnimationFrame(unloadTick);
    }

    function openUnload(data) {
        cancelAnimationFrame(unlRaf);
        clearTimeout(unlTimer);
        unl = {
            current: Math.max(0, +data.current || 0),
            maxTank: Math.max(1, +data.maxTank || 1),
            load: Math.max(0, +data.load || 0),
            deliver: Math.max(0, +data.deliver || 0),
            dur: Math.max(1000, +data.duration || 20000),
            t0: performance.now(),
            done: false,
        };
        const w = $('#uwrap');
        w.innerHTML = unloadMarkup(data);
        mountTanks();
        w.className = 'uwrap show';
        if (!mode) setMode(null);            // nothing else of the station UI on screen
        host.style.display = 'block';
        renderUnload(0);
        unlRaf = requestAnimationFrame(unloadTick);
    }

    function endUnload(data) {
        if (!unl || unl.done) return;
        unl.done = true;
        cancelAnimationFrame(unlRaf);
        const w = $('#uwrap'), card = $('.unload', w);
        renderUnload(data.ok ? 1 : 0);       // stopped early: nothing was transferred
        card.classList.remove('run');
        card.classList.add(data.ok ? 'ok' : 'fail');
        const pill = $('#u-pill', w);
        pill.className = 'pill ' + (data.ok ? 'ok' : 'bad');
        pill.innerHTML = `<span class="dot"></span>${data.ok ? 'Delivered' : 'Stopped'}`;
        $('#u-stamp', w).textContent = data.ok ? `+${fmtN(unl.deliver)} L` : (data.label || 'Stopped');
        $('#u-pct', w).textContent = data.ok ? 'Unload complete' : 'Nothing was delivered';
        $('#u-hint', w).textContent = data.ok ? 'Station tank refilled' : 'Press E at the station to start again';
        unlTimer = setTimeout(() => {
            w.classList.add('out');
            unlTimer = setTimeout(() => {
                w.className = 'uwrap';
                w.innerHTML = '';
                unl = null;
                releaseHost();
            }, 300);
        }, data.ok ? 2200 : 2600);
    }

    // ==================== PUBLIC API ==================== //
    window.BuckyDash = {
        openPump(data) {
            const cur = clamp(Math.floor(+data.currentFuel || 0), 0, 100);
            pump = {
                stationId: data.stationId ?? null,
                netId: data.netId,
                stationName: data.stationName,
                brand: data.brand,
                price: +data.price || 1.5,
                currentFuel: cur,
                stock: +data.stationStock || 0,
                payment: 'bank',
                litres: 0,
            };
            cancelAnimationFrame(dispenseRaf);
            clearTimeout(dispenseTimer);
            closeModals();
            $('#pwrap').innerHTML = pumpMarkup(pump);
            host.style.display = 'block';
            setMode('pump');
            renderPump();
            // Counters roll up from zero to a full fill, like a pump resetting.
            requestAnimationFrame(() => setTimeout(() => { if (pump) setLitres(pumpLimit()); }, 250));
        },
        closePump() { if (pump && !pump.dispensing) closePumpUI(true); },
        pumpDispense(data) { pumpDispense(data || {}); },
        pumpDone(data) { pumpDone(data || {}); },
        mode: () => mode,
        openCard(data, view = 'home') {
            d = data; busy = null; pendingPrice = null;
            closeModals();
            derive();
            renderCard(view);
            render();
            setMode('card');
            host.style.display = 'block';
        },
        open(data) {
            d = data; busy = null; pendingPrice = null;
            render();
            host.style.display = 'block';
            enterDashboard();
        },
        update(data) {
            if (!d || data.stationId !== d.stationId) return;
            const oldPrice = S.price;
            d = data; busy = null;
            if (Math.abs((+data.fuelPrice || 0) - oldPrice) > 0.001) pendingPrice = null; // server saved a new price
            if (mode === 'card' && cardView !== 'tos') { derive(); renderCard(); }
            render();
        },
        hide() {
            setMode(null);
            releaseHost();
            clearInterval(countdownTimer);
            closeModals();
            d = null;
        },
        isOpen: () => host.style.display === 'block',
        unload(data) { openUnload(data || {}); },
        unloadEnd(data) { endUnload(data || {}); },
        unloading: () => !!unl,
        toast,
    };
})();
