const RES = new URLSearchParams(location.search).get('res') || 'vision-rental';
const $ = (s) => document.querySelector(s);
const CAR = '<svg viewBox="0 0 24 24"><path d="M5 11l1.5-4.5A2 2 0 0 1 8.4 5h7.2a2 2 0 0 1 1.9 1.5L19 11m-14 0h14m-14 0a2 2 0 0 0-2 2v3h2m14-5a2 2 0 0 1 2 2v3h-2M5 16v2m14-2v2"/></svg>';
const ICON_PIN = '<svg viewBox="0 0 24 24"><path d="M12 21s-7-6.2-7-11.5A7 7 0 0 1 19 9.5C19 14.8 12 21 12 21z"/><circle cx="12" cy="9.5" r="2.5"/></svg>';
const ICON_BACK = '<svg viewBox="0 0 24 24"><path d="M15 18l-6-6 6-6"/></svg>';
const ICON_UP = '<svg viewBox="0 0 24 24"><path d="M6 15l6-6 6 6"/></svg>';
const esc = (s) => String(s ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
const imgFor = (v) => (v.image ? v.image : `https://docs.fivem.net/vehicles/${encodeURIComponent(v.model)}.webp`);
const imgTag = (v) => `<img src="${esc(imgFor(v))}" onerror="this.outerHTML='<div class=&quot;noimg&quot;>${CAR.replace(/"/g, '&quot;')}</div>'">`;

async function post(name, data = {}) {
    try {
        const r = await fetch(`https://${RES}/${name}`, { method: 'POST', headers: { 'Content-Type': 'application/json; charset=UTF-8' }, body: JSON.stringify(data) });
        return await r.json();
    } catch (e) { return { ok: false, msg: 'Connection error' }; }
}

const S = {
    interactive: false, station: null, stations: [], vehicles: [], durations: [], currency: '$',
    balance: { cash: 0, bank: 0 }, rental: false, recoverFee: 0,
    view: 'home', tab: 'vehicles', pin: null, cat: 'All', selected: null, duration: 0, payment: 'bank', busy: false,
};
const money = (n) => S.currency + Math.round(Number(n) || 0).toLocaleString('en-US');
const fee = (v, i) => Math.floor(v.price * (S.durations[i] ? S.durations[i].multiplier : 1) + 0.5);

function setAccent(hex) {
    if (!/^#[0-9a-fA-F]{6}$/.test(hex || '')) return;
    const n = parseInt(hex.slice(1), 16);
    const r = (n >> 16) & 255, g = (n >> 8) & 255, b = n & 255;
    const root = document.documentElement.style;
    root.setProperty('--accent', hex);
    root.setProperty('--acc-rgb', `${r}, ${g}, ${b}`);
}

let toastT;
function toast(msg, ok = false) {
    const t = $('#toast');
    t.textContent = msg;
    t.className = 'toast' + (ok ? ' ok' : '');
    clearTimeout(toastT);
    toastT = setTimeout(() => t.classList.add('hidden'), 3500);
}

function fmtTime(sec) {
    sec = Math.max(0, Math.round(sec));
    const h = Math.floor(sec / 3600), m = Math.floor((sec % 3600) / 60), s = sec % 60;
    return (h ? h + ':' + String(m).padStart(2, '0') : m) + ':' + String(s).padStart(2, '0');
}

/* ================= map ================= */
const MAP_W = 574;
// world -> map.png pixel (calibration comes from Config.Tablet.Map)
const MAPCAL = { image: 'map.webp', w: 4096, h: 4096, ox: 1876.8, sx: 0.33152, oy: 2764.8, sy: 0.328, minZoom: 0.18, maxZoom: 1.4, defaultZoom: 0.5 };
const toImg = (x, y) => ({ x: MAPCAL.ox + MAPCAL.sx * x, y: MAPCAL.oy - MAPCAL.sy * y });

function fitZoom(h) {
    const here = toImg(S.station.x, S.station.y);
    let dx = 0, dy = 0;
    S.stations.forEach((s) => {
        if (s.id === S.station.id) return;
        const p = toImg(s.x, s.y);
        dx = Math.max(dx, Math.abs(p.x - here.x)); dy = Math.max(dy, Math.abs(p.y - here.y));
    });
    if (!dx && !dy) return MAPCAL.defaultZoom;
    const z = Math.min((MAP_W / 2 - 60) / (dx || 1), (h / 2 - 60) / (dy || 1));
    return Math.max(MAPCAL.minZoom, Math.min(MAPCAL.maxZoom, z));
}

function mapHtml(h) {
    if (S.zoom == null) S.zoom = fitZoom(h);
    const z = S.zoom;
    const c = toImg(S.station.x, S.station.y);
    const left = MAP_W / 2 - c.x * z, top = h / 2 - c.y * z;
    const pins = (S.stations.length ? S.stations : [S.station]).map((s) => {
        const p = toImg(s.x, s.y);
        const px = Math.min(MAP_W - 40, Math.max(40, MAP_W / 2 + (p.x - c.x) * z));
        const py = Math.min(h - 40, Math.max(40, h / 2 + (p.y - c.y) * z));
        return { s, px, py, here: s.id === S.station.id };
    });
    // draw selected / other pins first, "here" last so it sits on top
    pins.sort((a, b) => (a.here ? 1 : 0) - (b.here ? 1 : 0));
    return `
        <img class="world" src="${esc(MAPCAL.image)}" style="width:${MAPCAL.w * z}px;height:${MAPCAL.h * z}px;left:${left}px;top:${top}px">
        <div class="compass">N</div>
        ${S.interactive ? '<div class="zoom"><div data-zoom="1">+</div><div data-zoom="-1">−</div></div>' : ''}
        ${pins.map((p) => `
            <div class="pin ${p.here ? 'here' : ''} ${p.s.id === S.pin ? 'sel' : ''}" data-pin="${p.s.id}" style="left:${p.px}px;top:${p.py}px">
                <div class="dot">${CAR}</div>
                <div class="tag">${p.here ? 'You are here' : esc(p.s.name)}</div>
            </div>`).join('')}`;
}

/* ================= views ================= */
let tick;
function rentalInfo(r) {
    const pending = r.state === 'pending' || r.state === 'delivering';
    return {
        pending,
        dot: pending ? 'warn' : r.lost ? 'bad' : '',
        title: pending ? 'Awaiting pickup' : r.lost ? 'Vehicle lost' : 'Active rental',
        timed: !pending && !r.lost && r.started,
    };
}
function startTick() {
    clearInterval(tick);
    const r = S.rental;
    if (!r || !rentalInfo(r).timed) return;
    const end = Date.now() + r.remaining * 1000;
    tick = setInterval(() => {
        const t = fmtTime((end - Date.now()) / 1000);
        document.querySelectorAll('[data-time]').forEach((el) => { el.textContent = t; });
    }, 1000);
}

function render() {
    $('#h-station').textContent = S.station ? S.station.name : '';
    $('#h-state').textContent = S.vehicles.length ? 'RENTAL OPEN' : 'NO VEHICLES';
    $('#close').classList.toggle('hidden', !S.interactive);
    if (!S.interactive) renderIdle();
    else if (S.view === 'checkout') renderCheckout();
    else renderHome();
    startTick();
}

function bottomRental() {
    const r = S.rental;
    if (!r) return `<button class="wide" ${S.interactive ? 'data-go="vehicles"' : 'disabled'}>No active rental <span>›</span></button>`;
    const i = rentalInfo(r);
    const t = i.timed ? fmtTime(r.remaining) : i.pending ? r.plate : '--:--';
    return `<button class="wide" data-go="rental"><span><span class="dot ${i.dot}"></span>${i.title} · ${esc(r.label)}</span><span class="t" ${i.timed ? 'data-time' : ''}>${esc(t)}</span></button>`;
}

function bindBottom() {
    $('#bottom').querySelectorAll('[data-go]').forEach((b) => b.onclick = () => { S.view = 'home'; S.tab = b.dataset.go; render(); });
}

/* ---------- idle (kiosk screen, nobody using it) ---------- */
function renderIdle() {
    const v = S.vehicles[0];
    const r = S.rental;
    $('#view').innerHTML = `
        <div class="eyebrow">Vehicle rental / ${S.vehicles.length} available</div>
        <h1 class="headline">Your ride.<br>Ready when you <em>are.</em></h1>
        <section class="hero">
            <div class="h-top"><small>CAPSULE RENTAL</small><h2>Pick. Pay. Drive.</h2></div>
            <div class="h-img">${v ? imgTag(v) : `<div class="noimg">${CAR}</div>`}</div>
            <div class="h-bot"><span>${S.vehicles.length} VEHICLES</span><span>↗ AUTOMATED PICKUP</span></div>
        </section>
        <p class="note">${r
            ? `${rentalInfo(r).title}: <b>${esc(r.label)}</b> (${esc(r.plate)}).<br>Use this screen to manage your rental.`
            : 'Walk up and press E to rent a vehicle.<br>Your car rises from the capsule. The timer starts at pickup.'}</p>
        <div class="secondary">USE KIOSK &nbsp; ↗</div>`;
    $('#bottom').innerHTML = '';
}

/* ---------- home with tabs ---------- */
function renderHome() {
    const n = S.vehicles.length;
    $('#view').innerHTML = `
        <div class="eyebrow">Vehicle rental / ${n} available here</div>
        <h1 class="headline">Your next drive.</h1>
        <p class="lead">Pick a car, choose a plan, and collect it at the capsule.</p>
        <div class="tabs">
            <div class="tab ${S.tab === 'vehicles' ? 'on' : ''}" data-tab="vehicles">Vehicles <sub>${n}</sub></div>
            <div class="tab ${S.tab === 'stations' ? 'on' : ''}" data-tab="stations">Stations <sub>${S.stations.length || 1}</sub></div>
            <div class="tab ${S.tab === 'rental' ? 'on' : ''}" data-tab="rental">My rental <sub>${S.rental ? 1 : 0}</sub></div>
        </div>
        <div class="pane" id="pane"></div>`;
    $('#view').querySelectorAll('[data-tab]').forEach((el) => el.onclick = () => { S.tab = el.dataset.tab; render(); });
    if (S.tab === 'stations') paneStations();
    else if (S.tab === 'rental') paneRental();
    else paneVehicles();
    if (S.tab !== 'rental') { $('#bottom').innerHTML = bottomRental(); bindBottom(); }
}

function paneVehicles() {
    const pane = $('#pane');
    if (!S.vehicles.length) {
        pane.innerHTML = '<div class="empty">No vehicles at this station.<br>Check another station on the map.</div>';
        return;
    }
    const counts = { All: S.vehicles.length };
    S.vehicles.forEach((v) => { counts[v.category] = (counts[v.category] || 0) + 1; });
    if (!counts[S.cat]) S.cat = 'All';
    const list = S.vehicles.filter((v) => S.cat === 'All' || v.category === S.cat);
    const first = S.durations[0] ? S.durations[0].label : '';
    pane.innerHTML = `
        ${Object.keys(counts).length > 2 ? `<div class="chips">${Object.keys(counts).map((c) => `<div class="chip ${S.cat === c ? 'on' : ''}" data-cat="${esc(c)}">${esc(c)} ${counts[c]}</div>`).join('')}</div>` : ''}
        ${list.map((v) => `
            <div class="vrow" data-id="${v.id}">
                <div class="vimg">${imgTag(v)}</div>
                <div class="vmid"><div class="vname">${esc(v.label)}</div><div class="vcat">${esc(v.category)}</div></div>
                <div class="vprice"><b>${money(fee(v, 0))}</b><span>/ ${esc(first)}</span></div>
            </div>`).join('')}`;
    pane.querySelectorAll('[data-cat]').forEach((el) => el.onclick = () => { S.cat = el.dataset.cat; render(); });
    pane.querySelectorAll('[data-id]').forEach((el) => el.onclick = () => {
        S.selected = S.vehicles.find((v) => v.id === Number(el.dataset.id));
        S.duration = 0;
        S.view = 'checkout';
        render();
    });
}

function paneStations() {
    const pane = $('#pane');
    const mapH = 300;
    if (S.pin === null || !S.stations.find((s) => s.id === S.pin)) S.pin = S.station.id;
    const sel = S.stations.find((s) => s.id === S.pin) || S.station;
    const isHere = sel.id === S.station.id;
    const dist = Math.hypot(sel.x - S.station.x, sel.y - S.station.y) * 0.000621371;
    const count = isHere ? S.vehicles.length : (sel.count || 0);
    pane.innerHTML = `
        <div class="map" style="height:${mapH}px">${mapHtml(mapH)}</div>
        <div class="srow">
            <div><div class="vname">${esc(sel.name)}</div><div class="vcat">${isHere ? 'You are here' : 'Rental station'}</div></div>
            <div class="stats">${count} vehicles<br>${dist.toFixed(2)} mi</div>
            ${isHere ? '' : '<button class="btn" id="set-gps">Set GPS</button>'}
        </div>`;
    pane.querySelectorAll('[data-pin]').forEach((el) => el.onclick = () => { S.pin = Number(el.dataset.pin); render(); });
    pane.querySelectorAll('[data-zoom]').forEach((el) => el.onclick = () => {
        S.zoom = Math.max(MAPCAL.minZoom, Math.min(MAPCAL.maxZoom, S.zoom * (el.dataset.zoom === '1' ? 1.35 : 1 / 1.35)));
        render();
    });
    const gps = $('#set-gps'); if (gps) gps.onclick = () => { post('tablet:waypoint', { stationId: sel.id }); toast(`GPS set to ${sel.name}`, true); };
}

function paneRental() {
    const pane = $('#pane');
    const r = S.rental;
    if (!r) {
        pane.innerHTML = '<div class="empty">No active rental.<br>Pick a vehicle to get started.</div>';
        $('#bottom').innerHTML = '<button class="wide" data-go="vehicles">Browse vehicles <span>›</span></button>';
        bindBottom();
        return;
    }
    const i = rentalInfo(r);
    const v = S.vehicles.find((x) => x.model === r.model) || { model: r.model, image: '' };
    let text, actions = '';
    if (i.pending) {
        text = r.stationId === S.station.id
            ? 'Walk up to the capsule bay. It opens automatically, and your timer starts at handover.'
            : `Pickup is at <b>${esc(r.stationName)}</b>.`;
        if (r.stationId !== S.station.id) actions = '<button class="btn" data-act="gps">Set GPS</button>';
    } else if (r.lost) {
        text = `Your vehicle is gone but the rental is still running. Recover it here${S.recoverFee ? ` for ${money(S.recoverFee)}` : ''}.`;
        actions = '<button class="btn acc" data-act="recover">Recover vehicle</button>';
    } else {
        text = 'To return: park on any capsule platform, step out and press <b>E</b> beside the bay.';
        actions = '<button class="btn" data-act="gps">GPS to station</button>';
    }
    const timeTxt = i.timed ? fmtTime(r.remaining) : i.pending ? r.plate : '--:--';
    pane.innerHTML = `
        <div class="rcard">
            <div class="top">
                <div class="vimg">${imgTag(v)}</div>
                <div class="vmid"><div class="vname">${esc(r.label)}</div><div class="vcat">${esc(r.plate)}</div></div>
            </div>
            <div class="label" style="margin-top:20px"><span class="rstate"><span class="dot ${i.dot}"></span>${i.title}</span></div>
            <div class="rtime" ${i.timed ? 'data-time' : ''}>${esc(timeTxt)}</div>
            <div class="rtext">${text}</div>
            ${actions ? `<div class="ractions">${actions}</div>` : ''}
        </div>`;
    $('#bottom').innerHTML = '<button class="wide" data-go="vehicles">Back to vehicles <span>›</span></button>';
    bindBottom();
    pane.querySelectorAll('[data-act]').forEach((b) => b.onclick = async () => {
        if (b.dataset.act === 'gps') { post('tablet:waypoint', { stationId: r.stationId }); return toast('GPS set', true); }
        b.disabled = true;
        const res = await post('tablet:recover');
        if (!res.ok) { b.disabled = false; return toast(res.msg || 'Could not recover'); }
        S.rental = res.rental;
        toast('Recovery booked. Walk to the capsule.', true);
        render();
    });
}

/* ---------- checkout ---------- */
function renderCheckout() {
    const v = S.selected;
    if (!v) { S.view = 'home'; return render(); }
    const f = fee(v, S.duration), total = f + (v.deposit || 0);
    const enough = (S.balance[S.payment] || 0) >= total;
    $('#view').innerHTML = `
        <button class="back" id="back">${ICON_BACK} Vehicles</button>
        <div class="pane" style="margin-top:12px">
            <div class="eyebrow">Checkout / ${esc(v.category)}</div>
            <div class="chero">${imgTag(v)}</div>
            <div class="cname">
                <div class="vname">${esc(v.label)}</div>
                <div class="stats">Deposit ${money(v.deposit)}<br>Refundable</div>
            </div>
            <div class="label">Plan</div>
            <div class="opts">${S.durations.map((d, i) => `<div class="opt ${S.duration === i ? 'on' : ''}" data-dur="${i}"><b>${esc(d.label)}</b><span>${money(fee(v, i))}</span></div>`).join('')}</div>
            <div class="label">Pay with</div>
            <div class="opts">
                <div class="opt ${S.payment === 'cash' ? 'on' : ''}" data-pay="cash"><b>Cash</b><span>${money(S.balance.cash)}</span></div>
                <div class="opt ${S.payment === 'bank' ? 'on' : ''}" data-pay="bank"><b>Bank</b><span>${money(S.balance.bank)}</span></div>
            </div>
            <div class="sum">
                <div class="row"><span>Rental</span><b>${money(f)}</b></div>
                <div class="row"><span>Deposit</span><b>${money(v.deposit)}</b></div>
                <div class="row total"><span>Total</span><b>${money(total)}</b></div>
            </div>
            ${!enough ? `<div class="warn">Not enough ${S.payment} for this rental.</div>` : ''}
            ${S.rental ? '<div class="warn">You already have a rental. Return it first.</div>' : ''}
        </div>`;
    $('#bottom').innerHTML = `<button class="wide acc" id="reserve" ${(!enough || S.busy || S.rental) ? 'disabled' : ''}>${S.busy ? 'Processing...' : 'Reserve &amp; pay ' + money(total)}</button>`;
    $('#back').onclick = () => { S.view = 'home'; S.tab = 'vehicles'; render(); };
    $('#view').querySelectorAll('[data-dur]').forEach((o) => o.onclick = () => { S.duration = Number(o.dataset.dur); render(); });
    $('#view').querySelectorAll('[data-pay]').forEach((o) => o.onclick = () => { S.payment = o.dataset.pay; render(); });
    $('#reserve').onclick = reserve;
}

async function reserve() {
    if (S.busy || !S.selected) return;
    S.busy = true; render();
    const res = await post('tablet:reserve', { vehicleId: S.selected.id, duration: S.duration, payment: S.payment });
    S.busy = false;
    if (!res.ok) { toast(res.msg || 'Could not reserve'); render(); return; }
    S.rental = res.rental;
    S.view = 'home';
    S.tab = 'rental';
    toast('Reserved! Walk to the capsule. It opens automatically.', true);
    render();
}

$('#close').onclick = () => post('tablet:close');

/* ================= messages ================= */
window.addEventListener('message', (e) => {
    const { action, data } = e.data || {};
    if (action === 'idle') {
        Object.assign(S, data, { interactive: false, view: 'home', tab: 'vehicles', pin: null, zoom: null });
        if (data.map) Object.assign(MAPCAL, data.map);
        if (data.station) setAccent(data.station.color);
        render();
    } else if (action === 'open') {
        Object.assign(S, data, { interactive: true, view: 'home', tab: data.rental ? 'rental' : 'vehicles', pin: null, zoom: null, cat: 'All', selected: null, duration: 0, busy: false });
        if (data.map) Object.assign(MAPCAL, data.map);
        S.payment = S.balance.bank >= S.balance.cash ? 'bank' : 'cash';
        setAccent(S.station.color);
        render();
    } else if (action === 'rental') {
        S.rental = data;
        if (S.station) render();
    }
});
