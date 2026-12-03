'use strict';
// ==================== BUCKY HUD - NUI ==================== //
// Status, minimap frame and tint, money, street card, speed limit sign, indicator bar,
// prompts, notifications, the settings menu and the layout editor. Speedometers live in
// dash.js. Messages come from the client as { a: action, ... }.

const $ = s => document.querySelector(s);
const RES = typeof GetParentResourceName === 'function' ? GetParentResourceName() : 'bucky-hud';
const post = (name, data = {}) => fetch(`https://${RES}/${name}`, {
    method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(data),
}).then(r => r.json()).catch(() => null);

const H = html => {
    const t = document.createElement('template');
    t.innerHTML = html.trim();
    return t.content.firstElementChild;
};
const icon = id => `<svg class="ic" viewBox="0 0 24 24"><use href="#i-${id}"/></svg>`;
const setText = (el, v) => { v = String(v); if (el.__v !== v) { el.__v = v; el.textContent = v; } };
const flag = (el, cls, on) => { on = !!on; if (el['__' + cls] !== on) { el['__' + cls] = on; el.classList.toggle(cls, on); } };
const clamp = (v, a, b) => Math.max(a, Math.min(b, v));
const rem = () => parseFloat(document.documentElement.style.fontSize) || 16;
const clean = s => String(s ?? '').replace(/<br\s*\/?>/gi, '\n').replace(/<[^>]*>/g, '').replace(/~[a-zA-Z]~/g, '').trim();
const compass = hd => ['N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW'][Math.round(((hd % 360) + 360) % 360 / 45) % 8];
const ROAD_KINDS = { car: 1, ev: 1, bike: 1, truck: 1 };

const ACCENTS = ['#ff4f9a', '#ff6b3d', '#ffc233', '#3ddc84', '#2dd4bf', '#4fa3ff', '#a78bfa', '#f4f4f5'];
// The 3D prompts' selected button (bucky-target): Bucky amber first
const PROMPT_COLORS = ['#f2b23a', '#f6f7f9', '#ff4f9a', '#ff6b3d', '#3ddc84', '#2dd4bf', '#4fa3ff', '#a78bfa'];

const state = {
    server: { stress: true, players: true },     // what the server has switched on (/hudsettings)
    settings: {}, defaults: {}, currency: '$', limitTol: 3,
    auto: { health: 100, hunger: 40, thirst: 40, stress: 15, stamina: 95 },
    notify: { pos: 'right', max: 4, length: 5000 },
    tod: 'night', rect: null, mapOn: false, show: false, revealed: false, pid: null,
    players: null, logo: null, weapon: null, photoMode: false,
    status: {}, veh: null, vt: null, style: null, limit: null, wp: null, loc: null, job: null, nav: null,
};
const hud = $('#hud');

// ==================== SOUND ==================== //
// Synthesised in the browser: indicator relay, seatbelt chime, and stomach rumble (no audio files)
const Sound = (() => {
    let ctx = null;
    let noise = null;
    const ac = () => {
        try {
            ctx = ctx || new (window.AudioContext || window.webkitAudioContext)();
            if (ctx.state === 'suspended') ctx.resume();
        } catch (e) { ctx = null; }
        return ctx;
    };
    const vol = () => clamp((state.settings.volume ?? 60) / 100, 0, 1);
    const click = c => {
        if (noise) return noise;
        const len = Math.floor(c.sampleRate * 0.035);
        noise = c.createBuffer(1, len, c.sampleRate);
        const data = noise.getChannelData(0);
        for (let i = 0; i < len; i++) data[i] = (Math.random() * 2 - 1) * Math.pow(1 - i / len, 5);
        return noise;
    };
    return {
        tick(high) {
            const c = ac();
            if (!c || !vol()) return;
            const src = c.createBufferSource();
            src.buffer = click(c);
            const f = c.createBiquadFilter();
            f.type = 'bandpass';
            f.frequency.value = high ? 3400 : 2300;
            f.Q.value = 2.5;
            const g = c.createGain();
            g.gain.value = vol() * 1.4;
            src.connect(f).connect(g).connect(c.destination);
            src.start();
        },
        chime() {
            const c = ac();
            if (!c || !vol()) return;
            const t = c.currentTime;
            [[1318.5, 0], [987.8, 0.16]].forEach(([hz, at]) => {
                const o = c.createOscillator();
                const g = c.createGain();
                o.type = 'sine';
                o.frequency.value = hz;
                g.gain.setValueAtTime(0.0001, t + at);
                g.gain.exponentialRampToValueAtTime(vol() * 0.22, t + at + 0.01);
                g.gain.exponentialRampToValueAtTime(0.0001, t + at + 0.7);
                o.connect(g).connect(c.destination);
                o.start(t + at);
                o.stop(t + at + 0.75);
            });
        },
        growl() {
            const c = ac();
            if (!c || !vol()) return;
            const t = c.currentTime;
            const dur = 1.4;
            const osc = c.createOscillator();
            const oscGain = c.createGain();
            const lfo = c.createOscillator();
            const lfoGain = c.createGain();
            osc.type = 'sawtooth';
            osc.frequency.setValueAtTime(92, t);
            osc.frequency.exponentialRampToValueAtTime(68, t + dur * 0.45);
            osc.frequency.exponentialRampToValueAtTime(82, t + dur);

            lfo.frequency.setValueAtTime(11, t);
            lfoGain.gain.setValueAtTime(26, t);
            lfo.connect(osc.frequency);

            const filter = c.createBiquadFilter();
            filter.type = 'bandpass';
            filter.frequency.setValueAtTime(170, t);
            filter.frequency.linearRampToValueAtTime(125, t + dur);
            filter.Q.value = 3.6;

            oscGain.gain.setValueAtTime(0.001, t);
            oscGain.gain.exponentialRampToValueAtTime(vol() * 0.42, t + 0.18);
            oscGain.gain.exponentialRampToValueAtTime(vol() * 0.32, t + 0.65);
            oscGain.gain.exponentialRampToValueAtTime(vol() * 0.48, t + 0.95);
            oscGain.gain.exponentialRampToValueAtTime(0.001, t + dur);

            osc.connect(filter);
            filter.connect(oscGain);
            oscGain.connect(c.destination);

            lfo.start(t);
            osc.start(t);
            lfo.stop(t + dur);
            osc.stop(t + dur);
        },
    };
})();

// ==================== LOOK ==================== //
function applyAccent() {
    const hex = /^#[0-9a-f]{6}$/i.test(state.settings.accent) ? state.settings.accent : ACCENTS[0];
    const n = parseInt(hex.slice(1), 16);
    document.documentElement.style.setProperty('--accent', hex);
    document.documentElement.style.setProperty('--accent-rgb', `${n >> 16}, ${(n >> 8) & 255}, ${n & 255}`);
}

function applyScale() {
    const scale = (state.settings.scale || 100) / 100;
    document.documentElement.style.fontSize = (innerHeight / 1080 * 16 * scale).toFixed(3) + 'px';
}

addEventListener('resize', () => { applyScale(); applyLayout(); });

// ==================== LAYOUT ==================== //
const WIDGETS = ['map', 'dash', 'ind', 'status', 'pid', 'money', 'loc', 'weapon', 'logo', 'chat', 'objective'];
const widget = w => document.querySelector(`[data-w="${w}"]`);
const layout = () => {
    const L = state.settings.layout;
    if (!L || Array.isArray(L) || typeof L !== 'object') state.settings.layout = {};
    return state.settings.layout;
};

// A part the player placed is pinned by its top-left corner; the rest sit in their default spots
function applyWidget(w) {
    const el = widget(w);
    const p = layout()[w];
    flag(el, 'placed', !!p);
    unfence(el);
    settle();
    if (w === 'ind') flag(hud, 'ind-placed', !!p);
    if (w === 'map') {
        placeMap();
        if (Edit.on && p) mapMoveSoon(p);
        return;
    }
    if (!p) {
        Object.assign(el.style, { left: '', top: '', right: '', bottom: '', transform: '', transformOrigin: '', width: '' });
        if (w === 'logo') renderLogo();
        return;
    }
    const logoW = w === 'logo' ? (logoBaseWidth() + 'px') : '';
    Object.assign(el.style, {
        left: (p.x * innerWidth) + 'px', top: (p.y * innerHeight) + 'px', right: 'auto', bottom: 'auto',
        transform: `scale(${p.s || 1})`, transformOrigin: 'top left', width: w === 'loc' ? '17rem' : logoW,
    });
}

function applyLayout() {
    WIDGETS.forEach(applyWidget);
    placeMap();
}

// Everything tied to the minimap is placed from where the game draws its radar
// (client/minimap.lua), or where the player moved it in the layout editor
function placeMap(quiet) {
    const r = state.rect;
    const W = innerWidth, Hh = innerHeight;
    if (!r || !W || !Hh) return;
    const k = Hh / 1080, R = rem();
    const n = r.nudge || {};
    // A moved radar keeps its top-left corner where the player put it and grows from there
    const P = layout().map;
    const ms = P ? P.s || 1 : 1;
    const w = (r.w * W + (n.w || 0) * k) * ms, h = (r.h * Hh + (n.h || 0) * k) * ms;
    // One that no longer fits (another resolution or aspect ratio) comes back on screen, and the
    // game's radar with it
    if (P) {
        const fx = clamp(P.x, 0, Math.max(0, 1 - w / W)), fy = clamp(P.y, 0, Math.max(0, 1 - h / Hh));
        if (Math.abs(fx - P.x) > 1e-4 || Math.abs(fy - P.y) > 1e-4) {
            P.x = +fx.toFixed(4);
            P.y = +fy.toFixed(4);
            if (Edit.on) mapMoveSoon(P);
            else save(500);
        }
    }
    // The Street look lifts the radar so the status icons fit under it (client/minimap.lua does the same)
    const lift = !P && themeOf() === 'street' ? (r.lift || 0) * k : 0;
    const x = P ? P.x * W : r.x * W + (n.x || 0) * k;
    const y = P ? P.y * Hh : r.y * Hh + (n.y || 0) * k - lift;
    const layer = $('#maplayer');
    Object.assign(layer.style, { left: x + 'px', top: y + 'px', width: w + 'px', height: h + 'px' });
    // Same corner radius as the rounded radar mask (Config.Map.Radius, px at 1080p)
    // It follows the setting itself, so the frame can't stay square over a rounded radar; only a
    // game build that can't draw the mask keeps it square
    const rounded = state.settings.mapShape === 'rounded' && !state.maskFailed;
    layer.style.setProperty('--r', ((rounded ? state.radius || 20 : 2) * k * ms) + 'px');

    // The status icons go under the map when there's room, otherwise beside it on whichever side
    // has space; the street card sits on top of the map, or under it when the map is at the top
    const L = layout();
    const st = $('#status');
    const sh = st.offsetHeight || 2.8 * R, sw = st.offsetWidth;
    const below = Hh - (y + h) >= sh + 0.9 * R;
    // Both start over without fence offsets, as the edge they hang from can change here
    if (!L.status) {
        unfence(st);
        flag(st, 'beside', !below);
        if (below) Object.assign(st.style, { left: x + 'px', top: (y + h + 0.55 * R) + 'px', bottom: 'auto' });
        else {
            const right = x + w + 0.7 * R, left = x - 0.7 * R - sw;
            const side = right + sw <= W || left < 0 ? right : left;
            Object.assign(st.style, { left: (state.mapOn ? side : x) + 'px', top: 'auto', bottom: (Hh - (y + h)) + 'px' });
        }
    }
    // The turn-by-turn banner takes the street card's spot and the card glides up over it; when
    // the card has to go under the map the banner goes under the card instead
    const loc = $('#loc'), nav = $('#nav');
    const nh = nav.classList.contains('on') ? nav.offsetHeight + 0.4 * R : 0;
    if (!L.loc) {
        unfence(loc);
        const lh = loc.offsetHeight || 3.1 * R;
        let bottom, under = false;
        if (!state.mapOn && !below) bottom = Hh - (y + h) + sh + 0.6 * R;     // map hidden: just above the status icons
        else if (y - 0.5 * R - lh - nh >= 0) bottom = Hh - y + 0.5 * R;       // above the map
        else {
            bottom = Hh - (y + h) - 0.5 * R - lh - (below && !L.status ? sh + 0.55 * R : 0);
            under = true;
        }
        Object.assign(nav.style, { left: x + 'px', top: '', bottom: (under ? bottom - nh : bottom) + 'px', width: w + 'px', transform: '', transformOrigin: '' });
        Object.assign(loc.style, { left: x + 'px', top: '', bottom: (under ? bottom : bottom + nh) + 'px', width: w + 'px' });
    } else {
        // A card the player placed stays put and the banner hangs under it, at its size
        const p = L.loc, s = p.s || 1;
        Object.assign(nav.style, {
            left: (p.x * W) + 'px', top: (p.y * Hh + (loc.offsetHeight + 0.4 * R) * s) + 'px', bottom: 'auto', width: '17rem',
            transform: nav.classList.contains('on') ? `scale(${s})` : '', transformOrigin: 'top left',
        });
    }
    if (!placeMap.glide) placeMap.glide = setTimeout(() => hud.classList.add('glide'), 700);
    if (!quiet) settle();
}

// ==================== SCREEN FENCE ==================== //
// Nothing hangs off the screen. Whenever the screen, the HUD size, the layout or a part's
// contents change, every part is pulled back inside the edges. The pull is only an offset (a
// margin), so a part the player placed goes back to its exact spot once it fits again.
// Parts in their default spots also step aside when they would land on another part that's
// showing: up, or down for the ones hanging from the top of the screen. Parts the player placed
// never step aside, so the player can overlap anything on purpose.
const FENCED = ['map', 'status', 'loc', 'logo', 'pid', 'objective', 'money', 'weapon', 'ind', 'dash', 'notify', 'chat'];     // defaults give way to the ones before them
const fencedEl = w => w === 'notify' ? $('#notify') : widget(w);
const showing = el => el.id === 'status' ? !!el.querySelector('.st.on, .st-dev.on')
    : el.id === 'notify' ? el.childElementCount > 0
        : el.classList.contains('on') || (el.id === 'maplayer' && Edit.on);
// Which screen edges a part hangs from decides which margins move it
const isSet = v => !!v && v !== 'auto';
const fromRight = el => !isSet(el.style.left) && el.id !== 'chat' && !(el.id === 'notify' && el.classList.contains('pos-left'));
const fromBottom = el => !isSet(el.style.top) && (isSet(el.style.bottom) || el.id === 'dash' || el.id === 'ind');
// How far to move the span [p, p + size] to get it inside [0, max]
const into = (p, size, max) => size >= max || p < 0 ? -p : p + size > max ? max - size - p : 0;
const hits = (a, b) => a.x < b.x + b.w - 1 && b.x < a.x + a.w - 1 && a.y < b.y + b.h - 1 && b.y < a.y + a.h - 1;

function offset(el, x, y) {
    el.__fence = { x, y };
    const r = fromRight(el), b = fromBottom(el);
    Object.assign(el.style, {
        marginLeft: !r && x ? x + 'px' : '', marginRight: r && x ? -x + 'px' : '',
        marginTop: !b && y ? y + 'px' : '', marginBottom: b && y ? -y + 'px' : '',
    });
}

function unfence(el) {
    if (!el.__fence) return;
    el.__fence = null;
    Object.assign(el.style, { marginLeft: '', marginRight: '', marginTop: '', marginBottom: '' });
}

// Once per frame at most, before it's drawn; the timer covers pages that aren't drawing frames
function settle() {
    if (settle.t) return;
    const run = () => {
        cancelAnimationFrame(settle.t.raf);
        clearTimeout(settle.t.to);
        settle.t = null;
        fence();
    };
    settle.t = { raf: requestAnimationFrame(run), to: setTimeout(run, 120) };
}

function fence() {
    const W = innerWidth, Hh = innerHeight;
    if (!W || !Hh) return;
    placeMap(true);
    const L = layout(), gap = 0.45 * rem();
    const parts = [];
    for (const w of FENCED) {
        const el = fencedEl(w);
        if (!el.offsetWidth) { unfence(el); continue; }
        // Where the part is without the fence's own offset (read live, as it may be gliding)
        const cs = getComputedStyle(el);
        const ox = fromRight(el) ? -parseFloat(cs.marginRight) : parseFloat(cs.marginLeft);
        const oy = fromBottom(el) ? -parseFloat(cs.marginBottom) : parseFloat(cs.marginTop);
        const s = (w !== 'map' && L[w] && L[w].s) || 1;
        const b = { x: el.offsetLeft - (ox || 0), y: el.offsetTop - (oy || 0), w: el.offsetWidth * s, h: el.offsetHeight * s };
        parts.push({ w, el, b, mine: w === 'map' || !!L[w], on: showing(el) });
    }
    const boxes = [];
    const at = (b, dx, dy) => ({ x: b.x + dx, y: b.y + dy, w: b.w, h: b.h });
    // The player's spots (and the map, fenced in placeMap) come first: pulled on screen, nothing else
    parts.filter(p => p.mine).forEach(p => {
        const dx = p.w === 'map' ? 0 : into(p.b.x, p.b.w, W), dy = p.w === 'map' ? 0 : into(p.b.y, p.b.h, Hh);
        offset(p.el, dx, dy);
        if (p.on) boxes.push(at(p.b, dx, dy));
    });
    // Then the default spots in order, each stepping away from its edge past what's in the way
    parts.filter(p => !p.mine).forEach(p => {
        const dx = into(p.b.x, p.b.w, W);
        let dy = into(p.b.y, p.b.h, Hh);
        if (p.on) {
            const down = !fromBottom(p.el);
            // Only from parts on its own side: a part hanging from the top steps down past what
            // starts above its middle, one standing on the bottom steps up past what ends below it
            for (let i = 0; i < boxes.length; i++) {
                const me = at(p.b, dx, dy), mid = me.y + me.h / 2;
                const hit = boxes.find(o => hits(o, me) && (down ? o.y <= mid : o.y + o.h >= mid));
                if (!hit) break;
                dy = down ? hit.y + hit.h + gap - p.b.y : hit.y - gap - p.b.h - p.b.y;
            }
            dy += into(p.b.y + dy, p.b.h, Hh);         // on screen above all, even if that means overlapping
            boxes.push(at(p.b, dx, dy));
        }
        offset(p.el, dx, dy);
    });
}

// ==================== INTRO ==================== //
// Once the character is in the world (client/main.lua) the whole HUD is laid out again and
// brought in: each part glides a little way in from its side of the screen and fades up, one
// after another, starting at the map. It's layered on top of the part's own transform, so
// placed and scaled parts land exactly where they belong.
const INTRO_ORDER = ['map', 'loc', 'status', 'logo', 'pid', 'objective', 'money', 'weapon', 'ind', 'dash'];

function reveal() {
    state.revealed = true;
    applyScale();
    applyLayout();
    fence();
    clearTimeout(reveal.t);
    hud.classList.add('intro');
    flag(hud, 'on', state.show);
    const W = innerWidth, Hh = innerHeight, R = rem();
    let n = 0;
    INTRO_ORDER.forEach(w => {
        const el = w === 'map' ? $('#maplayer') : widget(w);
        if (!el.offsetWidth || !(showing(el) || (w === 'map' && state.mapOn))) return;
        const r = el.getBoundingClientRect();
        const cx = (r.left + r.right) / 2, cy = (r.top + r.bottom) / 2;
        // Along the nearest side edge; parts in the middle rise from below instead
        const side = cx < W * 0.35 ? -1 : cx > W * 0.65 ? 1 : 0;
        const dx = side * 2.6 * R, dy = side ? 0 : (cy < Hh / 2 ? -1.6 : 1.6) * R;
        const base = getComputedStyle(el).transform, b = base === 'none' ? '' : base;
        el.animate([
            { transform: `translate(${dx}px, ${dy}px) ${b} scale(.96)`, opacity: 0, filter: 'blur(6px)' },
            { transform: b || 'none', opacity: 1, filter: 'blur(0px)' },
        ], { duration: 750, delay: 120 + n * 90, easing: 'cubic-bezier(.16, 1, .3, 1)', fill: 'backwards' });
        n++;
    });
    reveal.t = setTimeout(() => hud.classList.remove('intro'), 120 + n * 90 + 800);
}

// Anything that can change a part's size, visibility or spot runs the fence again
const fenceWatch = new ResizeObserver(() => settle());
const fenceFlags = new MutationObserver(() => settle());
FENCED.forEach(w => {
    fenceWatch.observe(fencedEl(w));
    fenceFlags.observe(fencedEl(w), { attributes: true, attributeFilter: ['class'] });
});
document.addEventListener('transitionend', e => {
    if (/^(left|right|top|bottom|width)$/.test(e.propertyName) && e.target.closest('.w')) settle();
});

// ==================== STATUS ==================== //
const STATS = [
    { id: 'health', ic: 'heart', label: 'Health' },
    { id: 'armor', ic: 'shield', label: 'Armour' },
    { id: 'hunger', ic: 'food', label: 'Hunger' },
    { id: 'thirst', ic: 'bottle', label: 'Thirst' },
    { id: 'stress', ic: 'brain', label: 'Stress' },
    { id: 'stamina', ic: 'lungs', label: 'Stamina' },
    { id: 'voice', ic: 'mic', label: 'Voice' },
];
const stEls = {};
STATS.forEach(s => {
    const el = H(`<div class="st ${s.id}">
        <svg class="st-ring" viewBox="0 0 40 40"><circle class="t c" cx="20" cy="20" r="17"/><circle class="f c" cx="20" cy="20" r="17" pathLength="100"/><rect class="t q" x="3" y="3" width="34" height="34" rx="10"/><rect class="f q" x="3" y="3" width="34" height="34" rx="10" pathLength="100"/></svg>
        <i class="st-lvl"></i>${icon(s.ic)}<i class="st-dfill">${icon(s.ic)}</i><b class="st-pct"></b><span class="st-bar"><i></i></span><em class="st-badge"></em>
    </div>`);
    const uses = el.querySelectorAll('use');
    stEls[s.id] = {
        el, fills: el.querySelectorAll('.f'), lvl: el.querySelector('.st-lvl'), pct: el.querySelector('.st-pct'),
        bar: el.querySelector('.st-bar i'), badge: el.querySelector('.st-badge'), use: uses[0], use2: uses[1],
        dfill: el.querySelector('.st-dfill'),
    };
    $('#status').append(el);
});
const devTag = H('<em class="st-dev">DEV</em>');
$('#status').append(devTag);

function renderStatus() {
    const d = state.status, s = state.settings, a = state.auto;
    const under = d.ox !== undefined;
    const vals = {
        health: d.dead ? 0 : clamp(d.hp ?? 100, 0, 100),
        armor: clamp(d.ar ?? 0, 0, 100),
        hunger: d.hu ?? 100,
        thirst: d.th ?? 100,
        stress: d.sr ?? 0,
        stamina: under ? d.ox : (d.st ?? 100),
        voice: ((d.vr || 2) / 3) * 100,
    };
    const need = {
        health: d.dead || vals.health < a.health,
        armor: vals.armor > 0,
        hunger: vals.hunger < a.hunger,
        thirst: vals.thirst < a.thirst,
        stress: vals.stress > a.stress,
        stamina: under || vals.stamina < a.stamina,
        voice: d.vt || d.rt || d.rc > 0,
    };
    for (const st of STATS) {
        const e = stEls[st.id], mode = s[st.id];
        const show = (st.id !== 'stress' || state.server.stress !== false) && (Edit.on || mode === 'always' || (mode === 'auto' && need[st.id]));
        flag(e.el, 'on', show && (!d.dead || st.id === 'health' || st.id === 'voice'));
        const pct = Math.round(clamp(vals[st.id], 0, 100));
        e.fills.forEach(f => { f.style.strokeDasharray = `${pct} 100`; });
        e.lvl.style.transform = `scaleY(${pct / 100})`;
        e.bar.style.transform = `scaleX(${pct / 100})`;
        // Disc style: the fill rises with the value and holds a dark copy of the icon, so the icon
        // turns dark exactly where the fill covers it
        if (e.dpct !== pct) { e.dpct = pct; e.dfill.style.height = pct + '%'; }
        peekCheck(st.id, pct);
        setText(e.pct, st.id === 'voice' ? (d.vd ? d.vd + 'm' : '—') : pct + (s.statusStyle === 'numeric' ? '' : '%'));
        flag(e.el, 'warn', st.id === 'stress' ? pct > 70 : st.id !== 'voice' && st.id !== 'armor' && pct < 20);
    }
    flag(stEls.stamina.el, 'oxy', under);
    flag(stEls.health.el, 'dead', d.dead);
    const v = stEls.voice;
    flag(v.el, 'talk', d.vt && !d.rt);
    flag(v.el, 'radio', d.rt);
    setText(v.badge, d.rc > 0 ? d.rc : '');
    flag(v.badge, 'on', d.rc > 0);
    const ic = d.rt ? 'radio' : 'mic';
    if (v.use.__ic !== ic) { v.use.__ic = ic; v.use.setAttribute('href', '#i-' + ic); v.use2.setAttribute('href', '#i-' + ic); }
    flag(devTag, 'on', d.dev);
    const box = $('#status');
    box.dataset.style = s.statusStyle || 'ring';
    box.dataset.shape = s.statusShape || 'circle';
    flag(box, 'empty', !box.querySelector('.st.on'));
}

// ==================== CASH, BANK & JOB ==================== //
const MONEY_STYLES = ['pills', 'panel', 'classic', 'compact', 'card', 'minimal', 'ledger', 'inline'];
const wallet = { cash: 0, bank: 0, black: 0, until: 0, timer: null, preview: false, sampleJob: false };
const fmtMoney = v => (v < 0 ? '-' : '') + state.currency + Math.abs(Math.round(v)).toLocaleString('en-US');
// Short form for the compact look: $84,210 / $184.2K / $1.20M / $3.40B
const fmtShort = v => {
    const a = Math.abs(v);
    if (a < 100000) return fmtMoney(v);
    const [n, u] = a >= 1e9 ? [a / 1e9, 'B'] : a >= 1e6 ? [a / 1e6, 'M'] : [a / 1e3, 'K'];
    return (v < 0 ? '-' : '') + state.currency + (n >= 100 ? n.toFixed(0) : n >= 10 ? n.toFixed(1) : n.toFixed(2)) + u;
};

// Cash and bank show always, for a few seconds after they change, or never; the job row
// shows always, along with them, or never. Black money shows along with cash (auto or always).
function renderWallet() {
    const s = state.settings;
    const forced = Edit.on || wallet.preview;
    const money = forced || s.money === 'always' || Date.now() < wallet.until;
    const job = !!state.job && (forced || s.job === 'always' || (s.job !== 'off' && money));
    const rows = money || (job && s.moneyStyle === 'card');
    const showBlack = rows && (s.blackMoney === 'always' || (s.blackMoney !== 'off' && (wallet.black > 0 || forced)));
    flag($('#m-cash-row'), 'hide', !rows);
    flag($('#m-bank-row'), 'hide', !rows);
    flag($('#m-black-row'), 'hide', !showBlack);
    flag($('#m-job'), 'on', job);
    flag($('#money'), 'on', rows || job);
}

// A change shows cash and bank for a few seconds; with them off, only /cash and /bank do
function showMoney(force) {
    if (state.settings.money !== 'off' || force) {
        wallet.until = Date.now() + 6000;
        clearTimeout(wallet.timer);
        wallet.timer = setTimeout(renderWallet, 6050);
    }
    renderWallet();
}

function renderAmounts() {
    setText($('#m-cash'), fmtMoney(wallet.cash));
    setText($('#m-bank'), ['compact', 'inline'].includes(state.settings.moneyStyle) ? fmtShort(wallet.bank) : fmtMoney(wallet.bank));
    setText($('#m-black'), ['compact', 'inline'].includes(state.settings.moneyStyle) ? fmtShort(wallet.black) : fmtMoney(wallet.black));
}

function onMoney(d) {
    if (d.cash !== undefined) wallet.cash = +d.cash || 0;
    if (d.bank !== undefined) wallet.bank = +d.bank || 0;
    if (d.black !== undefined) wallet.black = +d.black || 0;
    if (d.cash !== undefined || d.bank !== undefined || d.black !== undefined) {
        renderAmounts();
    }
    if (d.delta && d.delta.v) {
        const isCash = d.delta.t === 'cash';
        const isBlack = d.delta.t === 'black' || d.delta.t === 'black_money';
        const el = H(`<div class="delta ${d.delta.minus ? 'minus' : 'plus'}"><b></b><em></em></div>`);
        el.querySelector('b').textContent = (d.delta.minus ? '− ' : '+ ') + fmtMoney(d.delta.v);
        el.querySelector('em').textContent = isBlack ? 'DIRTY' : (!isCash ? clean(d.delta.t).toUpperCase() : '');
        const box = $('#m-deltas');
        box.prepend(el);
        while (box.children.length > 3) box.lastElementChild.remove();
        setTimeout(() => el.classList.add('out'), 3200);
        setTimeout(() => el.remove(), 3700);
        showMoney();
    }
    if (d.flash) {
        showMoney(true);
        const row = d.flash === 'bank' ? $('#m-bank-row') : (d.flash === 'black' ? $('#m-black-row') : $('#m-cash-row'));
        if (row) {
            row.classList.remove('flash');
            void row.offsetWidth;
            row.classList.add('flash');
        }
    }
}

// { name, label, grade, duty } from client/main.lua; null clears it
function onJob(d) {
    state.job = d && d.label ? d : null;
    if (state.job) {
        const free = d.name === 'unemployed';
        setText($('#m-job-label'), clean(d.label));
        setText($('#m-job-sub'), [clean(d.grade), free ? '' : d.duty ? 'On duty' : 'Off duty'].filter(Boolean).join(' · '));
        flag($('#m-job'), 'duty', !free && d.duty);
        flag($('#m-job'), 'noduty', free);
    }
    renderWallet();
}

// ==================== PLAYER ID & SERVER COUNT ==================== //
function renderPid() {
    const s = state.settings;
    const showId = s.serverId !== 'off' && state.pid !== null;
    const showPlayers = s.players !== 'off' && state.server.players !== false;
    const on = (showId || showPlayers) || Edit.on;
    flag($('#pid-tag'), 'hide', !showId && !Edit.on);
    flag($('#pid-count'), 'hide', !showPlayers && !Edit.on);
    setText($('#pid-n'), state.pid !== null ? String(state.pid) : '1');
    if (state.players) {
        setText($('#pid-online'), String(state.players.online ?? 1));
        setText($('#pid-total'), String(state.players.max ?? 64));
    } else {
        setText($('#pid-online'), '1');
        setText($('#pid-total'), '64');
    }
    flag($('#pid'), 'on', on);
    $('#pid').dataset.style = s.pidStyle === 'minimal' ? 'minimal' : 'chips';
}

// ==================== SERVER LOGO ==================== //
function logoBaseWidth() {
    const s = state.settings, cfg = state.logo || {};
    const w = cfg.width || 150;
    return Math.round(w * (innerHeight / 1080) * ((s.scale || 100) / 100));
}

function renderLogo() {
    const el = $('#logo');
    if (!el) return;
    const s = state.settings;
    const cfg = state.logo || {};
    const enabled = s.logo !== false && (cfg.enabled !== false);
    flag(el, 'on', enabled || Edit.on);
    const p = layout().logo;
    const img = $('#logo-img');

    const pxW = logoBaseWidth() + 'px';
    el.style.setProperty('--logo-w', pxW);
    el.style.width = pxW;

    if (img) {
        img.style.width = '100%';
        img.style.opacity = enabled ? (cfg.opacity ?? '0.9') : (Edit.on ? '0.6' : '0');
        const src = cfg.image || 'img/logo.svg';
        if (img.getAttribute('src') !== src) img.src = src;
    }

    if (!p) {
        el.dataset.pos = cfg.position || 'top-right';
    } else {
        el.dataset.pos = '';
    }
}

// ==================== WEAPON INFO ==================== //
const WEAPON_STYLES = ['minimal', 'magazine', 'bold', 'compact', 'card'];
// Silhouette widths (index.html symbols w-*, all 24 high)
const WPN_W = { pistol: 36, stungun: 36, smg: 48, rifle: 64, shotgun: 64, sniper: 64, mg: 64, heavy: 64, thrown: 24, melee: 40, bat: 48, petrolcan: 28 };
const SAMPLE_WEAPON = { show: true, name: 'Assault Rifle MK2', clip: 24, reserve: 220, max: 30, cls: 'rifle' };
const wpn = { cls: null, name: null, ticks: -1 };

const CROSS = {
    dot: '<circle cx="16" cy="16" r="2.4" class="f"/>',
    cross: '<path d="M16 5v6.5M16 20.5V27M5 16h6.5M20.5 16H27"/>',
    tcross: '<path d="M16 20.5V27M5 16h6.5M20.5 16H27"/><circle cx="16" cy="16" r="1.4" class="f"/>',
    plus: '<path d="M16 9.5v13M9.5 16h13"/>',
    circle: '<circle cx="16" cy="16" r="8"/><circle cx="16" cy="16" r="1.4" class="f"/>',
    chevron: '<path d="M10 20.5l6-6 6 6"/>',
};
const CROSS_ART = {
    ...CROSS,
    original: '<circle cx="16" cy="16" r="1.7" class="f"/>',
    off: '<circle cx="16" cy="16" r="8" opacity=".35"/><path d="M10.5 21.5l11-11" opacity=".35"/>',
};
const CROSS_COL = { white: '#ffffff', green: '#3ddc84', yellow: '#ffe14d', cyan: '#2de2e6', red: '#ff3b3b' };
const crossArt = k => `<svg viewBox="0 0 32 32">${CROSS_ART[k]}</svg>`;
let crossDrawn = null;

function renderCross() {
    const el = $('#cross');
    if (!el) return;
    const s = state.settings, art = CROSS[s.crosshair];
    if (art && s.crosshair !== crossDrawn) { el.firstElementChild.innerHTML = art; crossDrawn = s.crosshair; }
    el.style.setProperty('--cs', clamp((s.crossSize || 100) / 100, .6, 1.6));
    const cc = s.crossColor === 'accent' ? 'var(--accent)' : (CROSS_COL[s.crossColor] || '#fff');
    el.style.setProperty('--cc', cc);
    $('#menu').style.setProperty('--cc', cc);
    flag(el, 'outline', s.crossOutline !== false);
    flag(el, 'on', !!art && (!!state.aim || !!state.crossPreview));
}

function renderWeapon() {
    const el = $('#weapon');
    if (!el) return;
    const s = state.settings;
    const real = state.weapon && state.weapon.show;
    const w = real ? state.weapon : (Edit.on || state.weaponPreview) ? SAMPLE_WEAPON : null;
    el.dataset.style = WEAPON_STYLES.includes(s.weaponStyle) ? s.weaponStyle : 'minimal';
    flag(el, 'on', (s.weapon !== 'off' && real) || ((Edit.on || state.weaponPreview) && !!w));
    if (!w) return;
    const cls = WPN_W[w.cls] ? w.cls : (w.isMelee ? 'melee' : 'rifle');
    if (cls !== wpn.cls) {
        wpn.cls = cls;
        const art = $('#wpn-art');
        art.setAttribute('viewBox', `0 0 ${WPN_W[cls]} 24`);
        art.firstElementChild.setAttribute('href', '#w-' + cls);
    }
    if (w.name !== wpn.name) {
        if (wpn.name !== null) {
            el.classList.remove('swap');
            void el.offsetWidth;
            el.classList.add('swap');
        }
        wpn.name = w.name;
    }
    const clip = w.clip ?? 0, max = w.max || 0;
    setText($('#wpn-name'), w.name || 'Weapon');
    setText($('#wpn-clip'), w.isMelee ? '—' : clip);
    setText($('#wpn-reserve'), w.isMelee ? 'MELEE' : (w.reserve ?? 0));
    flag(el, 'low-ammo', !w.isMelee && (max > 0 ? max > 2 && clip <= Math.ceil(max * 0.25) : clip <= 3));
    flag(el, 'melee', !!w.isMelee);
    // Magazine look: a tick per round, or per few rounds for big magazines
    if (el.dataset.style === 'magazine') {
        const box = $('#wpn-mag');
        const n = max > 0 ? Math.min(max, 30) : 0;
        if (n !== wpn.ticks) {
            wpn.ticks = n;
            box.innerHTML = '<i></i>'.repeat(n);
        }
        const lit = max > 0 ? Math.round(clamp(clip / max, 0, 1) * n) : 0;
        [...box.children].forEach((t, i) => flag(t, 'out', i >= lit));
        flag(box, 'hide', n === 0);
    }
}

// ==================== STREET CARD, WAYPOINT, SPEED LIMIT ==================== //
function onLoc(d) {
    state.loc = d.street ? d : null;
    flag($('#loc'), 'on', !!state.loc || Edit.on);
    if (!state.loc) return;
    setText($('#loc-hd'), compass(d.hd || 0));
    setText($('#loc-street'), d.street);
    setText($('#loc-sub'), [d.zone, d.cross].filter(Boolean).join('  ·  '));
}

// ==================== TURN BY TURN ==================== //
// [what to do, icon, which way the arrow nudges when the turn is close]
const NAV = {
    left: ['Turn left', 'turn-l', -1], right: ['Turn right', 'turn-r', 1],
    sharpleft: ['Sharp left', 'sharp-l', -1], sharpright: ['Sharp right', 'sharp-r', 1],
    straight: ['Continue straight', 'straight', 0], follow: ['Follow the route', 'straight', 0],
    recalc: ['Recalculating', 'recalc', 0], arrive: ['Arriving', 'pin', 0],
};
const NAV_NOW = 25;         // metres from a turn that show as "Now"

// Rounded the way car navigation reads them out
function navDistance(m) {
    if (state.settings.units === 'kmh') {
        if (m < 1000) return (m < 100 ? Math.round(m / 5) * 5 : Math.round(m / 10) * 10) + ' m';
        return (m / 1000).toFixed(m < 10000 ? 1 : 0) + ' km';
    }
    const mi = m / 1609.34;
    if (mi < 0.1) return Math.round(m * 3.28084 / 10) * 10 + ' ft';
    return mi.toFixed(mi < 10 ? 1 : 0) + ' mi';
}

function onNav(d) {
    state.nav = d.dir && NAV[d.dir] ? { dir: d.dir, m: d.m || 0 } : null;
    renderNav();
}

// navDemo: a sample shown for a moment when the player switches the banner on in the menu
const navDemo = { n: null, timer: null };
function renderNav() {
    const el = $('#nav');
    const n = Edit.on ? null : state.nav || navDemo.n;
    const on = !!n && state.settings.nav !== false;
    if (on) {
        const [label, ic, side] = NAV[n.dir];
        const now = (side !== 0 || n.dir === 'straight') && n.m <= NAV_NOW;
        if (el.dataset.dir !== n.dir) {
            const was = el.dataset.dir && el.classList.contains('on');
            el.dataset.dir = n.dir;
            $('#nav-ic').innerHTML = icon(ic);
            el.style.setProperty('--nx', (side * 0.2) + 'rem');
            if (was) {
                el.classList.remove('swap');
                void el.offsetWidth;
                el.classList.add('swap');
            }
        }
        setText($('#nav-do'), label);
        setText($('#nav-m'), n.dir === 'recalc' ? 'Finding a new way' : n.dir === 'arrive' ? 'Destination ahead' : now ? 'Now' : navDistance(n.m));
        flag(el, 'now', now);
    }
    if (on !== el.classList.contains('on')) {
        flag(el, 'on', on);
        if (!on) el.classList.remove('swap');
        placeMap();
    }
}

function navPreview() {
    clearTimeout(navDemo.timer);
    navDemo.n = { dir: 'right', m: 140 };
    renderNav();
    navDemo.timer = setTimeout(() => {
        navDemo.n = null;
        renderNav();
    }, 3500);
}

function formatDistance(m) {
    if (state.settings.units === 'kmh') return m < 1000 ? [Math.round(m / 10) * 10, 'm'] : [(m / 1000).toFixed(m < 10000 ? 2 : 1), 'km'];
    const mi = m / 1609.34;
    return mi < 0.1 ? [Math.round(m * 3.28084 / 10) * 10, 'ft'] : [mi.toFixed(mi < 10 ? 2 : 1), 'mi'];
}

function onWaypoint(d) {
    state.wp = d.m ?? null;
    flag($('#wp'), 'on', state.wp !== null);
    if (state.wp === null) return;
    const [v, u] = formatDistance(state.wp);
    setText($('#wp b'), v);
    setText($('#wp span'), u);
}

function renderLimit() {
    const el = $('#limit'), s = state.settings;
    const on = !!state.limit && s.speedLimit !== 'off';
    flag(el, 'on', on);
    flag(el, 'eu', s.speedLimit === 'eu');
    if (!on) return flag(el, 'over', false);
    setText(el.querySelector('b'), s.units === 'kmh' ? Math.round(state.limit * 1.609 / 10) * 10 : state.limit);
}

function checkSpeeding(d) {
    if (!state.limit) return;
    flag($('#limit'), 'over', state.settings.limitFlash && (d.s || 0) * 2.23694 > state.limit + state.limitTol);
}

// ==================== INDICATOR BAR ==================== //
const INDS = [
    ['tl', 'tl', 'green'], ['haz', 'hazard', 'red'], ['lo', 'lo', 'green'], ['hi', 'hi', 'blue'], ['cruise', 'cruise', 'green'],
    ['belt', 'belt', 'red'], ['eng', 'engine', 'amber'], ['hb', 'park', 'red'], ['tr', 'tr', 'green'],
];
const indEls = {};
$('#ind').innerHTML = INDS.map(([k, ic, c]) => `<i class="il ${c}" data-k="${k}">${icon(ic)}</i>`).join('');
$('#ind').querySelectorAll('.il').forEach(el => { indEls[el.dataset.k] = el; });

// Indicators blink from one timer so the lights and the relay click stay in step
const blink = { l: false, r: false, timer: null, phase: false };
function blinkStep() {
    blink.phase = !blink.phase;
    flag(indEls.tl, 'lit', blink.phase && blink.l);
    flag(indEls.tr, 'lit', blink.phase && blink.r);
    flag(indEls.haz, 'lit', blink.phase && blink.l && blink.r);
    if (state.settings.tickSound) Sound.tick(blink.phase);
}
function setBlinkers(l, r) {
    blink.l = l;
    blink.r = r;
    if ((l || r) && !blink.timer) {
        blink.phase = false;
        blinkStep();
        blink.timer = setInterval(blinkStep, 380);
    } else if (!l && !r && blink.timer) {
        clearInterval(blink.timer);
        blink.timer = null;
        ['tl', 'tr', 'haz'].forEach(k => flag(indEls[k], 'lit', false));
    }
}

// Seatbelt chime: four chimes when you pull away unbuckled, then one every ten seconds
const belt = { timer: null, n: 0 };
function setBeltWarning(on) {
    if (on && state.settings.beltSound) {
        if (belt.timer) return;
        belt.n = 0;
        const step = () => { belt.n++; if (belt.n <= 4 || belt.n % 9 === 0) Sound.chime(); };
        step();
        belt.timer = setInterval(step, 1100);
    } else if (belt.timer) {
        clearInterval(belt.timer);
        belt.timer = null;
    }
}

function renderInd(d, kind) {
    const road = !!ROAD_KINDS[kind];
    const show = road && state.settings.indicators;
    flag($('#ind'), 'on', show);
    flag(hud, 'with-ind', show);
    flag(indEls.belt, 'hide', kind === 'bike');
    if (!d || !road) {
        setBlinkers(false, false);
        setBeltWarning(false);
        return;
    }
    const unbuckled = kind !== 'bike' && d.on && !d.sb && !(d.hr > 0);
    flag(indEls.lo, 'lit', d.li === 1);
    flag(indEls.hi, 'lit', d.li === 2);
    flag(indEls.cruise, 'lit', d.cr);
    flag(indEls.belt, 'lit', unbuckled);
    flag(indEls.eng, 'lit', d.e < 40);
    flag(indEls.hb, 'lit', d.hb);
    setBlinkers(!!(d.ind & 1), !!(d.ind & 2));
    setBeltWarning(unbuckled && (d.s || 0) > 4.5);
}

// ==================== VEHICLE ==================== //
// The Street look's 'auto' is its own round dial for every road vehicle
const dashCtx = () => ({
    units: state.settings.units,
    roadStyle: state.settings.roadStyle === 'auto' && themeOf() === 'street' ? 'street' : state.settings.roadStyle,
    airStyle: state.settings.airStyle,
});

function renderDash(info, d) {
    state.style = Dash.show($('#dash'), info, dashCtx());
    flag($('#dash'), 'on', !!info);
    flag($('#ind'), 'jewel', state.style === 'classic' || state.style === 'analogue');
    if (info && d) Dash.update(d);
    renderInd(d, info && info.kind);
}

function showVehicle(info) {
    state.veh = info && info.kind ? info : null;
    if (!state.veh) {
        state.limit = null;
        renderLimit();
    }
    if (!demo.kind) renderDash(state.veh, state.vt);
}

// Only the values that changed arrive; the rest are kept from before
function onTelemetry(d) {
    delete d.a;
    state.vt = Object.assign(state.vt || {}, d);
    if (demo.kind) return;
    const vt = state.vt;
    Dash.update(vt);
    renderInd(vt, state.veh && state.veh.kind);
    checkSpeeding(vt);
}

// ==================== PROMPTS ==================== //
// Accepts qb-core style text ("[E] - Open garage", "E - Open", "Press [E] to open", <br> for more
// lines) or { key, label } / a list of them.
function parsePrompt(text) {
    if (Array.isArray(text)) return text.map(p => ({ key: clean(p.key), label: clean(p.label) }));
    if (text && typeof text === 'object') return [{ key: clean(text.key), label: clean(text.label) }];
    return clean(text).split('\n').map(line => {
        line = line.trim();
        let m = line.match(/^\[([^\]]{1,14})\]\s*[-–—:|]?\s*(.*)$/);
        if (m) return { key: m[1].trim(), label: m[2].trim() };
        m = line.match(/^([A-Z0-9]{1,5})\s+[-–—:|]\s+(.*)$/);
        if (m) return { key: m[1], label: m[2].trim() };
        m = line.match(/^(.*?)\[([^\]]{1,14})\](.*)$/);
        if (m) {
            let label = (m[1] + ' ' + m[3]).replace(/^\s*press\s+/i, '').replace(/^\s*to\s+/i, '').replace(/\s+/g, ' ').trim();
            label = label.charAt(0).toUpperCase() + label.slice(1);
            return { key: m[2].trim(), label };
        }
        return { key: null, label: line };
    }).filter(p => p.label || p.key);
}

let promptHide = null;
function onPrompt(d) {
    const box = $('#prompt');
    clearTimeout(promptHide);
    if (!d.text) {
        box.classList.remove('on');
        return;
    }
    const items = parsePrompt(d.text);
    box.className = 'pos-' + (['left', 'right', 'top', 'bottom'].includes(d.pos) ? d.pos : 'left');
    box.innerHTML = items.map(p => `<div class="pr">${p.key ? `<kbd class="${p.key.length > 1 ? 'wide' : ''}"></kbd>` : '<i class="pr-dot"></i>'}<span></span></div>`).join('');
    box.querySelectorAll('.pr').forEach((row, i) => {
        const kbd = row.querySelector('kbd');
        if (kbd) kbd.textContent = items[i].key;
        row.querySelector('span').textContent = items[i].label;
    });
    void box.offsetWidth;
    box.classList.add('on');
}

function onPress() {
    const box = $('#prompt');
    box.classList.add('pressed');
    promptHide = setTimeout(() => box.classList.remove('on'), 420);
}

// ==================== STREET CAPSULE ==================== //
// In the Street look with disc status, the status row is a capsule. A notification takes the capsule
// over for its time (the discs step aside, the message comes in, then the discs come back); several
// queue up. A big health change while the discs are covered pops that disc up beside the capsule.
const capsule = { queue: [], cur: null, timer: null, wt: null, shown: {}, peekT: null };
const capMsg = H(`<div class="st-msg"><i class="sm-dot">${icon('bell')}</i><div class="sm-txt"><b></b><span></span></div><em class="sm-count"></em></div>`);
$('#status').append(capMsg);
const peekEl = H(`<div id="st-peek"><div class="pk-disc">${icon('heart')}<i class="pk-fill">${icon('heart')}</i></div><b></b></div>`);
document.body.append(peekEl);

function capsuleOn() {
    const box = $('#status');
    return themeOf() === 'street' && state.settings.statusStyle === 'disc' && !Edit.on && showing(box);
}

// The width eases from one face to the other: measured, set, then handed back to the layout
function capsuleFace(msg) {
    const box = $('#status');
    const from = box.offsetWidth;
    flag(box, 'msg', msg);
    flag(box, 'back', !msg);
    box.style.width = '';
    const to = box.offsetWidth;
    box.style.width = from + 'px';
    void box.offsetWidth;
    box.style.width = to + 'px';
    clearTimeout(capsule.wt);
    capsule.wt = setTimeout(() => { box.style.width = ''; flag(box, 'back', false); }, 480);
}

function capsuleNote(type, caption, text, length, key) {
    if (capsule.cur && capsule.cur.key === key) {
        capsule.cur.count++;
        setText(capMsg.querySelector('.sm-count'), '×' + capsule.cur.count);
        clearTimeout(capsule.timer);
        capsule.timer = setTimeout(capsuleNext, length);
        return;
    }
    const waiting = capsule.queue.find(n => n.key === key);
    if (waiting) { waiting.count++; return; }
    capsule.queue.push({ type, caption, text, length, key, count: 1 });
    while (capsule.queue.length > Math.max(1, state.notify.max)) capsule.queue.shift();
    if (!capsule.cur) capsuleNext();
}

function capsuleNext() {
    clearTimeout(capsule.timer);
    const n = capsule.queue.shift() || null;
    const box = $('#status');
    const wasMsg = box.classList.contains('msg');
    capsule.cur = n;
    if (!n) { if (wasMsg) capsuleFace(false); return; }
    // what the player last saw on the discs: a big change from it shows while they are covered
    if (!wasMsg) for (const k in stEls) capsule.shown[k] = stEls[k].dpct;
    capMsg.className = 'st-msg ' + n.type;
    capMsg.querySelector('.sm-dot use').setAttribute('href', '#i-' + NTYPES[n.type]);
    capMsg.querySelector('b').textContent = n.caption || n.text;
    capMsg.querySelector('span').textContent = n.caption ? n.text : '';
    setText(capMsg.querySelector('.sm-count'), n.count > 1 ? '×' + n.count : '');
    if (wasMsg) {
        // the next message: restart its entrance and ease to its width
        capMsg.style.animation = 'none';
        void capMsg.offsetWidth;
        capMsg.style.animation = '';
    }
    capsuleFace(true);
    capsule.timer = setTimeout(capsuleNext, n.length);
}

function peekCheck(id, pct) {
    if (id !== 'health' || !$('#status').classList.contains('msg')) return;
    const was = capsule.shown[id];
    if (was === undefined || Math.abs(pct - was) < 15) return;
    capsule.shown[id] = pct;
    const r = $('#status').getBoundingClientRect();
    const fill = peekEl.querySelector('.pk-fill');
    fill.style.transition = 'none';
    fill.style.height = was + '%';
    peekEl.style.left = (r.right + rem() * 0.55) + 'px';
    peekEl.style.top = (r.top + r.height / 2) + 'px';
    setText(peekEl.querySelector('b'), (pct > was ? '+' : '') + (pct - was));
    flag(peekEl, 'up', pct > was);
    flag(peekEl, 'low', pct > 0 && pct < 20);
    flag(peekEl, 'on', true);
    requestAnimationFrame(() => requestAnimationFrame(() => { fill.style.transition = ''; fill.style.height = pct + '%'; }));
    clearTimeout(capsule.peekT);
    capsule.peekT = setTimeout(() => flag(peekEl, 'on', false), 2600);
}

// ==================== NOTIFICATIONS ==================== //
const NTYPES = { success: 'check', primary: 'bell', info: 'bell', inform: 'bell', warning: 'warn', error: 'x', police: 'badge', ambulance: 'cross' };
const notes = [];

function dropNote(n) {
    const i = notes.indexOf(n);
    if (i === -1) return;
    notes.splice(i, 1);
    clearTimeout(n.timer);
    n.el.classList.add('out');
    setTimeout(() => n.el.remove(), 320);
}

function onNotify(d) {
    const type = NTYPES[d.type] ? d.type : 'primary';
    const body = d.text && typeof d.text === 'object' ? d.text : { text: d.text, caption: d.caption };
    const text = clean(body.text), caption = body.caption ? clean(body.caption) : '';
    const length = Math.max(1500, Math.min(20000, d.length || state.notify.length));
    const key = type + '|' + caption + '|' + text;
    if (capsuleOn() || capsule.cur) return capsuleNote(type, caption, text, length, key);
    const same = notes.find(n => n.key === key);
    if (same) {
        same.count++;
        setText(same.el.querySelector('.nt-count'), '×' + same.count);
        same.el.classList.add('multi');
        const bar = same.el.querySelector('.nt-bar');
        bar.style.animation = 'none';
        void bar.offsetWidth;
        bar.style.animation = '';
        bar.style.animationDuration = length + 'ms';
        clearTimeout(same.timer);
        same.timer = setTimeout(() => dropNote(same), length);
        return;
    }
    const el = H(`<div class="note ${type}">
        <i class="nt-ic">${icon(NTYPES[type])}</i>
        <div class="nt-body">${caption ? '<em class="nt-cap"></em>' : ''}<p></p></div>
        <b class="nt-count"></b><i class="nt-bar"></i>
    </div>`);
    el.querySelector('p').textContent = text;
    if (caption) el.querySelector('.nt-cap').textContent = caption;
    el.querySelector('.nt-bar').style.animationDuration = length + 'ms';
    $('#notify').prepend(el);
    const n = { key, el, count: 1 };
    n.timer = setTimeout(() => dropNote(n), length);
    notes.unshift(n);
    while (notes.length > state.notify.max) dropNote(notes[notes.length - 1]);
}

// ==================== DASHBOARD PREVIEW ==================== //
const demo = { kind: null, timer: null, t0: 0 };
const DEMO_AUTO = { car: 'pro', ev: 'pro', bike: 'bold', truck: 'analogue', boat: 'pro', plane: 'analogue', heli: 'display' };
const DEMO_LABEL = { car: 'Car', ev: 'Electric', bike: 'Motorbike', truck: 'Truck', boat: 'Boat', plane: 'Plane', heli: 'Heli' };

function demoData(kind, t) {
    const air = kind === 'plane' || kind === 'heli', sea = kind === 'boat';
    const top = air ? 75 : sea ? 22 : kind === 'truck' ? 30 : kind === 'bike' ? 52 : 46;
    const c = (t % 14000) / 14000;
    const s = c < 0.5 ? top * Math.pow(c / 0.5, 0.75) : c < 0.75 ? top : top * (1 - (c - 0.75) / 0.25);
    const band = top / 6;
    const g = Math.max(1, Math.min(6, Math.ceil(s / band)));
    const r = s < 0.5 ? 0.2 : 0.3 + 0.68 * ((s % band) / band);
    const on = t > 900;
    return {
        s, r: on ? r : 0, g, on, f: 62, e: 88, t: 92, li: 1, ind: (c > 0.8 ? 1 : 0), hb: false, sb: true,
        cr: c > 0.55 && c < 0.72, n: -1, na: false, hr: -1, odo: 7680 + Math.floor(t / 40), rev: false,
        pw: c < 0.5 ? 80 - c * 60 : c < 0.75 ? 12 : 0, rg: c > 0.75 ? 55 : 0, air: Math.round(96 + 22 * Math.sin(t / 2600)), tr: 96,
        rl: air ? 18 * Math.sin(t / 1800) : 38 * Math.sin(t / 1400), p: 6 * Math.sin(t / 2600), hd: Math.floor(t / 45) % 360,
        alt: 420 + 160 * Math.sin(t / 5200), agl: 360 + 140 * Math.sin(t / 5200), vs: 6 * Math.cos(t / 5200),
        gd: c < 0.3 ? 0 : c < 0.35 ? 1 : 3, rot: 97, dp: 18.4,
    };
}

function startDemo(kind) {
    clearInterval(demo.timer);
    demo.kind = kind;
    if (!kind) {
        renderDash(state.veh, state.vt);
        return;
    }
    const info = { kind, auto: DEMO_AUTO[kind], max: kind === 'plane' ? 90 : kind === 'heli' ? 60 : kind === 'boat' ? 25 : 55, label: 'Bucky' };
    renderDash(info, null);
    demo.t0 = performance.now();
    demo.timer = setInterval(() => {
        const d = demoData(kind, performance.now() - demo.t0);
        Dash.update(d);
        renderInd(d, kind);
    }, 60);
}

// ==================== LOOKS ==================== //
// A look is the theme (street.css) plus the styles of the parts that go with it. Picking one in
// the menu sets these; the player can still change any of them afterwards.
const THEMES = {
    street: {
        statusStyle: 'disc', statusShape: 'circle', voice: 'always', health: 'always', armor: 'always', hunger: 'always', thirst: 'always',
        mapShape: 'rounded', roadStyle: 'auto', moneyStyle: 'minimal', pidStyle: 'minimal', chatStyle: 'capsule',
    },
    bucky: {
        statusStyle: 'ring', statusShape: 'circle', voice: 'always', health: 'always', armor: 'auto', hunger: 'auto', thirst: 'auto',
        mapShape: 'rounded', roadStyle: 'auto', moneyStyle: 'pills', pidStyle: 'chips',
    },
};
const themeOf = () => THEMES[state.settings.theme] ? state.settings.theme : 'bucky';

// ==================== OBJECTIVE ==================== //
// What to do next, top right. Other scripts: exports['bucky-hud']:SetObjective(title, subtitle, icon)
const OB_ICONS = ['pin', 'flag', 'target', 'box', 'clock', 'car', 'cash', 'badge', 'warn', 'check'];
const objective = { title: '', sub: '', icon: 'pin', done: false, timer: null };

function onObjective(d) {
    const el = $('#objective');
    clearTimeout(objective.timer);
    const title = clean(d.title), sub = d.sub ? clean(d.sub) : '';
    if (!title) {
        objective.title = '';
        flag(el, 'on', false);
        return;
    }
    const changed = objective.title && (objective.title !== title || objective.sub !== sub);
    objective.title = title;
    objective.sub = sub;
    const ic = OB_ICONS.includes(d.icon) ? d.icon : d.done ? 'check' : 'pin';
    const use = el.querySelector('use');
    if (use.__ic !== ic) { use.__ic = ic; use.setAttribute('href', '#i-' + ic); }
    setText($('#ob-title'), title);
    setText($('#ob-sub'), sub);
    flag(el, 'done', !!d.done);
    if (changed) {
        el.classList.remove('swap');
        void el.offsetWidth;
        el.classList.add('swap');
    }
    flag(el, 'on', true);
    // A finished objective (or one given a time) goes away by itself
    const ms = d.done ? (d.length || 4000) : d.length;
    if (ms) objective.timer = setTimeout(() => onObjective({}), Math.max(1000, Math.min(60000, ms)));
}

// ==================== SETTINGS MENU ==================== //
const TRI = [['always', 'Always'], ['auto', 'Auto'], ['off', 'Off']];
const PAGES = [
    { icon: 'sliders', title: 'General', rows: [
        { k: 'theme', label: 'Look', cols: 2, cards: [
            ['street', 'Street', 'Round icons, capsules, a round dial'], ['bucky', 'Bucky', 'The classic Bucky panels'],
        ] },
        { k: 'accent', label: 'Accent colour', hint: 'Redlines, active lights and your GPS route', swatch: true },
        { k: 'scale', label: 'HUD size', range: [80, 130, 5] },
        { k: 'units', label: 'Units', hint: 'Speeds and distances: mph, miles and feet or km/h, km and metres', opts: [['mph', 'MPH · mi'], ['kmh', 'KM/H · km']] },
        { k: 'location', label: 'Street card', opts: [['always', 'Always'], ['vehicle', 'In vehicle'], ['off', 'Off']] },
        { k: 'serverId', label: 'Player ID', hint: 'Your server ID, top right', opts: [['always', 'Show'], ['off', 'Off']] },
        { k: 'players', label: 'Player count', hint: 'Online players / server slots next to ID', opts: [['always', 'Show'], ['off', 'Off']], when: () => state.server.players !== false },
        { k: 'pidStyle', label: 'ID look', opts: [['chips', 'Chips'], ['minimal', 'Minimal']] },
        { k: 'logo', label: 'Server logo', hint: 'Community logo on screen', toggle: true },
        { k: 'cinematic', label: 'Cinematic bars', hint: 'Letterbox and no HUD, for screenshots', toggle: true },
    ] },
    { icon: 'map', title: 'Map', rows: [
        { k: 'mapView', label: 'View', hint: '3D: tilted like a racing game, turns with you and zooms out with speed', opts: [['flat', 'Game'], ['race', '3D']] },
        { k: 'mapTone', label: '3D map colours', opts: [['dark', 'Dark'], ['atlas', 'Colour']], when: () => state.settings.mapView === 'race' },
        { k: 'mapShape', label: 'Corners', opts: [['rounded', 'Rounded'], ['classic', 'Classic']] },
        { k: 'mapTint', label: 'Day / night tint', hint: 'The map follows the in-game time of day', toggle: true },
        { note: 'Move or resize the map in Edit layout.' },
        { k: 'mapOnFoot', label: 'Show on foot', toggle: true },
        { k: 'speedLimit', label: 'Speed limit sign', opts: [['us', 'US'], ['eu', 'EU'], ['off', 'Off']] },
        { k: 'limitFlash', label: 'Flash when speeding', toggle: true },
        { k: 'nav', label: 'Turn by turn', hint: 'The next turn over the street card while a waypoint is set', toggle: true },
        { k: 'navIndicators', label: 'Auto indicators', hint: 'Your indicator comes on before a GPS turn and cancels after it', toggle: true },
    ] },
    { icon: 'heart', title: 'Status', rows: [
        { k: 'statusStyle', label: 'Style', cols: 4, cards: [
            ['disc', 'Disc', 'Fills like a gauge'], ['ring', 'Ring', 'Progress circle'], ['percent', 'Percent', 'With numbers'], ['fill', 'Fill', 'Fills up'], ['bars', 'Bars', 'Two rows'],
            ['line', 'Line', 'Icon over a hairline'], ['numeric', 'Numeric', 'Icon and value'], ['pips', 'Pips', 'Five steps'],
        ] },
        { k: 'statusShape', label: 'Shape', opts: [['circle', 'Circle'], ['square', 'Rounded square']] },
        { stats: true },
    ] },
    { icon: 'cash', title: 'Cash & job', wallet: true, rows: [
        { k: 'money', label: 'Cash & bank', opts: [['always', 'Always'], ['change', 'On change'], ['off', 'Off']] },
        { k: 'blackMoney', label: 'Dirty money', hint: 'Black / dirty cash account', opts: [['auto', 'Auto'], ['always', 'Always'], ['off', 'Off']] },
        { k: 'job', label: 'Job & duty', hint: 'Your job, grade and duty under the cash', opts: [['always', 'Always'], ['money', 'With cash'], ['off', 'Off']] },
        { k: 'moneyStyle', label: 'Look', cols: 5, cards: [
            ['pills', 'Chips', 'A pill per row'], ['panel', 'Panel', 'One glass card'], ['classic', 'Classic', 'Floating numbers'],
            ['compact', 'Compact', 'One small pill'], ['card', 'Card', 'In your colour'],
            ['minimal', 'Minimal', 'Plain numbers'], ['ledger', 'Ledger', 'Two columns, hairlines'], ['inline', 'Inline', 'One line'],
        ] },
    ] },
    { icon: 'gun', title: 'Weapon', weapon: true, rows: [
        { k: 'weapon', label: 'Weapon info', hint: 'Weapon, ammo in the magazine and spare ammo', opts: [['always', 'Show'], ['off', 'Off']] },
        { k: 'weaponStyle', label: 'Look', cols: 5, cards: [
            ['minimal', 'Minimal', 'Silhouette and count'], ['magazine', 'Magazine', 'A tick per round'], ['bold', 'Bold', 'Big numerals'],
            ['compact', 'Compact', 'One small line'], ['card', 'Card', 'The original'],
        ] },
    ] },
    { icon: 'crosshair', title: 'Crosshair', cross: true, rows: [
        { k: 'crosshair', label: 'Style', cols: 4, cards: [
            ['original', 'Original', "GTA's own", crossArt('original')], ['dot', 'Dot', 'One clean dot', crossArt('dot')],
            ['cross', 'Cross', 'Four lines, a gap', crossArt('cross')], ['tcross', 'T-cross', 'Open top, centre dot', crossArt('tcross')],
            ['plus', 'Plus', 'Small and solid', crossArt('plus')], ['circle', 'Circle', 'Ring and dot', crossArt('circle')],
            ['chevron', 'Chevron', 'An arrow tip', crossArt('chevron')], ['off', 'Off', 'No crosshair', crossArt('off')],
        ] },
        { k: 'crossColor', label: 'Colour', opts: [['white', 'White'], ['accent', 'Accent'], ['green', 'Green'], ['yellow', 'Yellow'], ['cyan', 'Cyan'], ['red', 'Red']], when: () => !!CROSS[state.settings.crosshair] },
        { k: 'crossSize', label: 'Size', range: [60, 160, 5], when: () => !!CROSS[state.settings.crosshair] },
        { k: 'crossShow', label: 'Show', hint: 'Only while aiming, or the whole time a gun is out', opts: [['aim', 'While aiming'], ['armed', 'Gun out']], when: () => !!CROSS[state.settings.crosshair] },
        { k: 'crossOutline', label: 'Outline', hint: 'A thin dark edge so it reads on bright scenes', toggle: true, when: () => !!CROSS[state.settings.crosshair] },
    ] },
    { icon: 'target', title: 'Prompts', rows: [
        { k: 'promptStyle', label: 'Look', hint: 'The 3D buttons on things you can use (car doors, shops, ATMs)', cols: 3, cards: [
            ['bucky', 'Bucky', 'Rounded, in your colour'], ['street', 'Street', 'A white pill'], ['auto', 'Match look', 'Follows the HUD look'],
        ] },
        { k: 'promptColor', label: 'Colour', hint: 'The button the key acts on', swatch: true, colors: PROMPT_COLORS },
    ] },
    { icon: 'chat', title: 'Chat', chat: true, rows: [
        { k: 'chatStyle', label: 'Look', cols: 5, cards: [
            ['glass', 'Glass', 'One dark panel'], ['bubbles', 'Bubbles', 'Like a phone'], ['stripe', 'Stripe', 'Colour-coded cards'],
            ['minimal', 'Minimal', 'Just the text'], ['terminal', 'Terminal', 'Dispatch console'], ['capsule', 'Capsule', 'A pill per message'],
        ] },
        { k: 'chatShow', label: 'Messages', hint: 'Fade shows new messages for a while, then folds them away', opts: [['fade', 'Fade'], ['always', 'Always'], ['hidden', 'While typing']] },
        { k: 'chatFade', label: 'Fade after', range: [4, 30, 1], unit: 's', when: () => state.settings.chatShow === 'fade' },
        { k: 'chatTime', label: 'Timestamps', hint: 'The time next to each message (Terminal always shows it)', toggle: true },
        { note: () => Chat.on
            ? `Press ${esc(Chat.key)} to type: Tab completes a command, the arrows go through what you sent, Page Up / Down scroll. Move or resize the chat in Edit layout.`
            : Chat.enabled ? 'Bucky chat is off because the default chat resource is running. Remove "ensure chat" from server.cfg.' : 'The chat is turned off on this server.' },
    ] },
    { icon: 'car', title: 'Vehicles', demo: 'car', rows: [
        { k: 'roadStyle', label: 'Speedometer', cards: [
            ['auto', 'Auto', 'Picked per vehicle'], ['pro', 'Pro', 'Rev ring & arcs'], ['modern', 'Modern', 'Speed ring'], ['bold', 'Bold', 'Big digits'],
            ['digital', 'Digital', '80s display'], ['analogue', 'Analogue', 'Black dials'], ['classic', 'Classic', 'Chrome & cream'], ['minimal', 'Minimal', 'One pill'],
            ['street', 'Street', 'One round dial'], ['race', 'Race', 'Racing rev dial'],
        ] },
        { demo: ['car', 'ev', 'bike', 'truck', 'boat'] },
        { k: 'dashCase', label: 'Gauge housing', hint: 'The dashboard casing around the Analogue and Classic gauges', toggle: true },
        { k: 'dashBg', label: 'Panel background', hint: 'The dark backing behind the other speedometers', toggle: true },
        { k: 'indicators', label: 'Indicator bar', hint: 'Indicators, lights, cruise, seatbelt and warnings', toggle: true },
    ] },
    { icon: 'plane', title: 'Aircraft', demo: 'plane', rows: [
        { k: 'airStyle', label: 'Instruments', cards: [['auto', 'Auto', 'Planes & helis'], ['analogue', 'Analogue', 'Round gauges'], ['digital', 'Digital', 'Readouts'], ['display', 'Display', 'Flight display']] },
        { demo: ['plane', 'heli'] },
        { k: 'dashBg', label: 'Panel background', hint: 'The dark backing behind the instruments', toggle: true },
    ] },
    { icon: 'volume', title: 'Sound', rows: [
        { k: 'tickSound', label: 'Indicator ticking', toggle: true },
        { k: 'beltSound', label: 'Seatbelt chime', hint: 'When you drive off without buckling up', toggle: true },
        { k: 'needAlerts', label: 'Needs alerts', hint: 'Warnings when starving or dehydrated', toggle: true },
        { k: 'growlSound', label: 'Stomach growl', hint: 'Rumbling stomach sound when hungry', toggle: true, testGrowl: true },
        { k: 'volume', label: 'Volume', range: [0, 100, 5], test: true },
    ] },
    { icon: 'layers', title: 'Profiles', profiles: true, rows: [{ profiles: true }] },
];
let page = 0;

function rowHtml(r) {
    const s = state.settings;
    const head = r.label ? `<div class="mn-lbl"><b>${r.label}</b>${r.hint ? `<small>${r.hint}</small>` : ''}</div>` : '';
    if (r.note) return `<div class="mn-row"><div class="mn-lbl"><small>${typeof r.note === 'function' ? r.note() : r.note}</small></div></div>`;
    if (r.swatch) {
        const base = r.colors || ACCENTS, list = base.includes(s[r.k]) ? base : base.concat([s[r.k]]);
        return `<div class="mn-row">${head}<div class="swatches" data-k="${r.k}">${list.map(c => `<button data-v="${c}" style="--sw:${c}" class="${s[r.k] === c ? 'on' : ''}"></button>`).join('')}</div></div>`;
    }
    if (r.opts) return `<div class="mn-row">${head}<div class="seg" data-k="${r.k}">${r.opts.map(([v, l]) => `<button data-v="${v}" class="${s[r.k] === v ? 'on' : ''}">${l}</button>`).join('')}</div></div>`;
    if (r.toggle) return `<div class="mn-row">${head}<div style="display:flex;align-items:center;gap:.6rem;"><button class="tog ${s[r.k] ? 'on' : ''}" data-k="${r.k}"><i></i></button>${r.testGrowl ? '<button class="mn-btn sm" data-act="test-growl">Test</button>' : ''}</div></div>`;
    if (r.range) return `<div class="mn-row">${head}<div class="rng"><input type="range" data-k="${r.k}" data-u="${r.unit || '%'}" min="${r.range[0]}" max="${r.range[1]}" step="${r.range[2]}" value="${s[r.k]}"><output>${s[r.k]}${r.unit || '%'}</output>${r.test ? '<button class="mn-btn sm" data-act="test">Test</button>' : ''}</div></div>`;
    if (r.cards) return `<div class="mn-row col">${head}<div class="cards" data-k="${r.k}"${r.cols ? ` style="grid-template-columns:repeat(${r.cols},1fr)"` : ''}>${r.cards.map(([v, l, sub, art]) => `<button data-v="${v}" class="${s[r.k] === v ? 'on' : ''}">${art ? `<i class="card-art">${art}</i>` : ''}<b>${l}</b><small>${sub}</small></button>`).join('')}</div></div>`;
    if (r.demo) {
        const mine = state.veh ? `<button data-demo="" class="${demo.kind ? '' : 'on'}">Mine</button>` : '';
        const hint = !state.veh ? 'Try it without a vehicle' : demo.kind ? 'Previewing, pick Mine to go back' : 'Showing on your vehicle';
        return `<div class="mn-row"><div class="mn-lbl"><b>Preview</b><small>${hint}</small></div><div class="seg">${mine}${r.demo.map(k => `<button data-demo="${k}" class="${demo.kind === k ? 'on' : ''}">${DEMO_LABEL[k]}</button>`).join('')}</div></div>`;
    }
    if (r.profiles) return profilesHtml();
    if (r.stats) return `<div class="mn-row col"><div class="mn-lbl"><b>Show</b><small>Auto only shows an icon when it needs your attention</small></div><div class="stat-grid">${STATS.filter(st => st.id !== 'stress' || state.server.stress !== false).map(st => `<div class="sg"><span>${icon(st.ic)}${st.label}</span><div class="seg sm" data-k="${st.id}">${TRI.map(([v, l]) => `<button data-v="${v}" class="${s[st.id] === v ? 'on' : ''}">${l}</button>`).join('')}</div></div>`).join('')}</div></div>`;
    return '';
}

function renderMenu() {
    const p = PAGES[page];
    const m = $('#menu');
    m.querySelectorAll('aside .nav').forEach((b, i) => flag(b, 'on', i === page));
    setText(m.querySelector('header h2'), p.title);
    m.querySelector('.mn-body').innerHTML = p.rows.filter(r => !r.when || r.when()).map(rowHtml).join('');
}

function goPage(i) {
    page = i;
    const want = PAGES[page].demo;
    // The dashboard pages show a preview when the player isn't in a vehicle
    if (want && !state.veh) {
        const air = k => k === 'plane' || k === 'heli';
        if (!demo.kind || air(want) !== air(demo.kind)) startDemo(want);
    } else if (demo.kind && (!want || !state.veh)) {
        startDemo(null);
    }
    wallet.preview = !!PAGES[page].wallet;
    state.weaponPreview = !!PAGES[page].weapon;
    state.crossPreview = !!PAGES[page].cross;
    renderWallet();
    renderWeapon();
    renderCross();
    chatPreview(!!PAGES[page].chat);
    renderMenu();
    if (PAGES[page].profiles) profileAct('list');
}

function buildMenu() {
    const m = $('#menu');
    m.innerHTML = `<div class="mn">
        <aside><div class="mn-logo"><i></i></div>${PAGES.map((p, i) => `<button class="nav" data-page="${i}">${icon(p.icon)}<span>${p.title}</span></button>`).join('')}</aside>
        <main>
            <header><h2></h2><div class="mn-actions">
                <button class="mn-btn" data-act="reset">${icon('reset')}Reset</button>
                <button class="mn-btn" data-act="layout">${icon('move')}Edit layout</button>
                <button class="mn-x" data-act="close">${icon('x')}</button>
            </div></header>
            <section class="mn-body"></section>
        </main>
    </div>`;
    m.addEventListener('click', e => {
        const nav = e.target.closest('[data-page]');
        if (nav) return goPage(+nav.dataset.page);
        const pf = e.target.closest('[data-pf]');
        if (pf) return profileAct(pf.dataset.pf, +pf.dataset.i);
        const act = e.target.closest('[data-act]');
        if (act) {
            const a = act.dataset.act;
            if (a === 'close') closeMenu();
            if (a === 'layout') editStart();
            if (a === 'test') Sound.chime();
            if (a === 'test-growl') Sound.growl();
            if (a === 'reset') post('reset').then(s => { if (s) onSettings({ settings: s }); });
            return;
        }
        const opt = e.target.closest('[data-v]');
        if (opt && opt.parentElement.dataset.k) return change(opt.parentElement.dataset.k, opt.dataset.v);
        const tog = e.target.closest('.tog');
        if (tog) return change(tog.dataset.k, !state.settings[tog.dataset.k]);
        const dm = e.target.closest('[data-demo]');
        if (dm) {
            startDemo(dm.dataset.demo || null);
            renderMenu();
        }
    });
    m.addEventListener('keydown', e => {
        if (e.key === 'Enter' && e.target.classList.contains('pf-name')) profileAct('save');
    });
    m.addEventListener('input', e => {
        if (e.target.classList.contains('pf-name')) {
            Prof.draft = e.target.value;
            return;
        }
        const k = e.target.dataset.k;
        if (!k) return;
        e.target.nextElementSibling.textContent = e.target.value + (e.target.dataset.u || '%');
        change(k, +e.target.value);
    });
}

function change(k, v) {
    if (typeof state.defaults[k] === 'number') v = +v;
    state.settings[k] = v;
    // Picking a look also sets the parts that make it up; each can still be changed afterwards
    if (k === 'theme' && THEMES[v]) Object.assign(state.settings, THEMES[v]);
    applySettings(['units', 'roadStyle', 'airStyle', 'theme'].includes(k));
    if (k === 'nav' && v) navPreview();
    const slider = k === 'scale' || k === 'volume' || k === 'chatFade';
    if (!slider) renderMenu();
    save(slider ? 250 : 0);
}

function save(delay) {
    clearTimeout(save.timer);
    save.timer = setTimeout(() => post('save', state.settings), delay);
}

function openMenu() {
    $('#menu').classList.add('on');
    goPage(page);
}

function closeMenu() {
    if (Edit.on) editStop(true);
    $('#menu').classList.remove('on');
    wallet.preview = false;
    state.weaponPreview = false;
    state.crossPreview = false;
    renderWallet();
    renderWeapon();
    renderCross();
    chatPreview(false);
    startDemo(null);
    post('close');
}

addEventListener('keydown', e => {
    if (e.key !== 'Escape') return;
    if (Edit.on) editStop();
    else if ($('#menu').classList.contains('on')) closeMenu();
});

// ==================== PROFILES ==================== //
// Saved setups live on the client (client/main.lua); this page lists them, saves the current one
// under a name and loads them back. Replacing or deleting asks once more on the same button.
const Prof = { list: [], max: 8, draft: '', sure: null, sureT: null };
const esc = s => String(s ?? '').replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
const cap = s => String(s || '').charAt(0).toUpperCase() + String(s || '').slice(1);
// Settings as one stable string (sorted keys; an empty layout can come back from Lua as []),
// to tell which profile is the setup on screen right now
const stable = v => Array.isArray(v) ? (v.length ? '[' + v.map(stable).join(',') + ']' : '{}')
    : v && typeof v === 'object' ? '{' + Object.keys(v).sort().map(k => JSON.stringify(k) + ':' + stable(v[k])).join(',') + '}'
        : JSON.stringify(v);
const setupKey = s => stable(Object.fromEntries(Object.keys(state.defaults).filter(k => k !== 'cinematic').map(k => [k, s[k] ?? state.defaults[k]])));

function profilesHtml() {
    const P = Prof, full = P.list.length >= P.max, now = setupKey(state.settings);
    const sure = (act, i) => P.sure && P.sure.act === act && P.sure.i === i;
    const rows = P.list.map((p, i) => {
        const s = p.settings || {};
        const moved = s.layout && !Array.isArray(s.layout) ? Object.keys(s.layout).length : 0;
        const using = setupKey(s) === now;
        const accent = /^#[0-9a-f]{6}$/i.test(s.accent) ? s.accent : 'var(--accent)';
        return `<div class="pf ${using ? 'on' : ''}">
            <i class="pf-sw" style="--sw:${accent}"></i>
            <div class="pf-txt"><b>${esc(p.name)}</b><small>${esc(cap(s.roadStyle))} speedo · ${esc(cap(s.statusStyle))} status · ${esc(s.scale || 100)}% size${moved ? ` · ${moved} moved` : ''}</small></div>
            ${using ? '<em class="pf-tag">In use</em>' : `<button class="mn-btn sm solid" data-pf="load" data-i="${i}">Load</button>
            <button class="mn-btn sm ${sure('update', i) ? 'warn' : ''}" data-pf="update" data-i="${i}" title="Save your current setup into this profile">${sure('update', i) ? 'Replace?' : icon('save')}</button>`}
            <button class="mn-btn sm ${sure('delete', i) ? 'warn' : ''}" data-pf="delete" data-i="${i}" title="Delete this profile">${sure('delete', i) ? 'Delete?' : icon('trash')}</button>
        </div>`;
    }).join('');
    return `<div class="mn-row col"><div class="mn-lbl"><b>Save this setup</b><small>Colours, styles, sizes and where everything sits, to switch back any time</small></div>
            <div class="pf-new"><input class="pf-name" maxlength="24" spellcheck="false" placeholder="${full ? `All ${P.max} slots used, delete one first` : 'Name it: Street, Racing, Cruise...'}" value="${esc(P.draft)}" ${full && !sure('save', -1) ? 'disabled' : ''}>
            <button class="mn-btn solid ${sure('save', -1) ? 'warn' : ''}" data-pf="save" ${full && !sure('save', -1) ? 'disabled' : ''}>${sure('save', -1) ? 'Replace?' : icon('save') + 'Save'}</button></div></div>
        <div class="mn-row col"><div class="mn-lbl"><b>Your profiles</b><small>${P.list.length ? `${P.list.length} of ${P.max} saved. Switch with /hudprofile name, or /hudprofile for the next one` : 'None saved yet'}</small></div>
            ${P.list.length ? `<div class="pf-list">${rows}</div>` : ''}</div>`;
}

function profileAct(act, i) {
    const P = Prof;
    const name = P.draft.trim();
    if (act === 'save' && !name) return $('.pf-name') && $('.pf-name').focus();
    const at = act === 'save' ? -1 : i;
    const replacing = act === 'save' && P.list.some(p => p.name.toLowerCase() === name.toLowerCase());
    if ((act === 'update' || act === 'delete' || replacing) && !(P.sure && P.sure.act === act && P.sure.i === at)) {
        P.sure = { act, i: at };
        clearTimeout(P.sureT);
        P.sureT = setTimeout(() => {
            P.sure = null;
            if (PAGES[page].profiles && $('#menu').classList.contains('on')) renderMenu();
        }, 3000);
        return renderMenu();
    }
    P.sure = null;
    // The request carries the settings, so a save still waiting on its timer isn't needed
    const req = act === 'list' ? {} : { act, i: i + 1, name, settings: state.settings };
    if (act !== 'list') clearTimeout(save.timer);
    post('profiles', req).then(r => {
        if (!r) return;
        if (act === 'save' && !r.error) P.draft = '';
        P.list = Array.isArray(r.list) ? r.list : [];
        P.max = r.max || P.max;
        if (r.settings) onSettings({ settings: r.settings });
        if (PAGES[page].profiles && $('#menu').classList.contains('on')) renderMenu();
    });
}

// ==================== LAYOUT EDITOR ==================== //
const Edit = { on: false, drag: null, raf: 0 };

function editStart() {
    Edit.on = true;
    $('#menu').classList.remove('on');
    document.body.classList.add('editing');
    if (!state.veh) startDemo('car');
    if (!state.loc) {
        onLoc({ street: 'Vespucci Blvd', zone: 'Little Seoul', hd: 315 });
        state.loc = null;
    }
    wallet.sampleJob = !state.job;
    if (wallet.sampleJob) onJob({ name: 'police', label: 'Los Santos Police', grade: 'Officer', duty: true });
    renderWallet();
    renderPid();
    renderLogo();
    renderWeapon();
    renderCross();
    renderStatus();
    renderNav();
    chatPreview(true);
    post('editing', { on: true });
    $('#handles').innerHTML = WIDGETS.map(w => `<div class="hbox" data-for="${w}">${['nw', 'ne', 'sw', 'se'].map(c => `<i data-c="${c}"></i>`).join('')}<b></b></div>`).join('');
    trackHandles();
    $('#editbar').innerHTML = `<div class="eb"><b>${icon('move')}Edit layout</b><span>Drag to move, drag a corner or scroll to resize</span><button class="mn-btn" data-act="reset-layout">${icon('reset')}Reset layout</button><button class="solid" data-act="done">Done</button></div>`;
    $('#editbar').classList.add('on');
    placeMap();
}

function editStop(silent) {
    Edit.on = false;
    post('editing', { on: false });
    Edit.drag = null;
    cancelAnimationFrame(Edit.raf);
    $('#handles').innerHTML = '';
    document.body.classList.remove('editing');
    $('#editbar').classList.remove('on');
    save(0);
    if (!state.loc) onLoc({});
    renderNav();
    if (wallet.sampleJob) {
        wallet.sampleJob = false;
        onJob(null);
    }
    renderWallet();
    renderPid();
    renderLogo();
    renderWeapon();
    renderCross();
    renderStatus();
    chatPreview(false);
    if (!silent) {
        $('#menu').classList.add('on');
        goPage(page);
    }
}

$('#editbar').addEventListener('click', e => {
    const act = e.target.closest('[data-act]');
    if (!act) return;
    if (act.dataset.act === 'done') editStop();
    if (act.dataset.act === 'reset-layout') {
        state.settings.layout = {};
        applyLayout();
        save(0);
    }
});

// Moving the radar live while it's dragged, at most ten times a second
function mapMoveSoon(p) {
    mapMoveSoon.next = { x: p.x, y: p.y, s: p.s || 1 };
    if (mapMoveSoon.t) return;
    mapMoveSoon.t = setTimeout(() => {
        mapMoveSoon.t = null;
        post('mapMove', mapMoveSoon.next);
    }, 100);
}

// Start from where the part is now, so the first drag doesn't jump
function pinWidget(w) {
    const L = layout();
    if (!L[w]) {
        const r = widget(w).getBoundingClientRect();
        L[w] = { x: r.left / innerWidth, y: r.top / innerHeight, s: 1 };
    }
    return L[w];
}

// The handles live in their own layer (the parts re-render their insides) and follow each
// part's box every frame while editing. Hidden parts get no handles.
function trackHandles() {
    cancelAnimationFrame(Edit.raf);
    if (!Edit.on) return;
    const pad = 0.35 * (parseFloat(document.documentElement.style.fontSize) || 16);
    $('#handles').querySelectorAll('.hbox').forEach(box => {
        const w = box.dataset.for, el = widget(w);
        const r = el.getBoundingClientRect();
        const shown = r.width > 4 && r.height > 4 && getComputedStyle(el).opacity !== '0';
        box.style.display = shown ? '' : 'none';
        if (!shown) return;
        Object.assign(box.style, { left: (r.left - pad) + 'px', top: (r.top - pad) + 'px', width: (r.width + 2 * pad) + 'px', height: (r.height + 2 * pad) + 'px' });
        const p = layout()[w];
        setText(box.querySelector('b'), Math.round(((p && p.s) || 1) * 100) + '%');
        flag(box, 'on', !!(Edit.drag && Edit.drag.w === w));
    });
    Edit.raf = requestAnimationFrame(trackHandles);
}

// Dragging a corner scales the part around the opposite corner, which stays put
function startResize(e, handle) {
    const w = handle.parentElement.dataset.for, el = widget(w);
    const p = pinWidget(w);
    applyWidget(w);
    const s = p.s || 1;
    const base = w === 'map' ? s : 1;           // the map's box is already sized by its scale
    const bw = el.offsetWidth / base, bh = el.offsetHeight / base;
    const c = handle.dataset.c;
    const left = c[1] === 'w', top = c[0] === 'n';
    const x0 = p.x * innerWidth, y0 = p.y * innerHeight;
    Edit.drag = {
        el, w, resize: true, handle, bw, bh, left, top,
        ax: left ? x0 + bw * s : x0, ay: top ? y0 + bh * s : y0,
    };
    handle.setPointerCapture(e.pointerId);
    handle.classList.add('on');
}

function moveResize(e, g) {
    const p = layout()[g.w];
    const sx = (g.left ? g.ax - e.clientX : e.clientX - g.ax) / g.bw;
    const sy = (g.top ? g.ay - e.clientY : e.clientY - g.ay) / g.bh;
    // No bigger than the room between the fixed corner and the screen edges
    const room = Math.min(g.left ? g.ax / g.bw : (innerWidth - g.ax) / g.bw, g.top ? g.ay / g.bh : (innerHeight - g.ay) / g.bh);
    const s = Math.round(clamp(Math.min(Math.max(sx, sy), room), 0.5, 2) * 100) / 100;
    p.s = s;
    p.x = clamp(g.left ? g.ax - g.bw * s : g.ax, 0, innerWidth) / innerWidth;
    p.y = clamp(g.top ? g.ay - g.bh * s : g.ay, 0, innerHeight) / innerHeight;
    applyWidget(g.w);
    if (g.w === 'status' || g.w === 'loc') placeMap();
}

document.addEventListener('pointerdown', e => {
    if (!Edit.on) return;
    const handle = e.target.closest('.hbox i');
    if (handle) {
        e.preventDefault();
        return startResize(e, handle);
    }
    const el = e.target.closest('.w');
    if (!el) return;
    e.preventDefault();
    const r = el.getBoundingClientRect();
    pinWidget(el.dataset.w);
    Edit.drag = { el, w: el.dataset.w, dx: e.clientX - r.left, dy: e.clientY - r.top };
    el.setPointerCapture(e.pointerId);
    el.classList.add('dragging');
});

document.addEventListener('pointermove', e => {
    const g = Edit.drag;
    if (!g) return;
    if (g.resize) return moveResize(e, g);
    const p = layout()[g.w];
    const r = g.el.getBoundingClientRect();
    p.x = clamp(e.clientX - g.dx, 0, innerWidth - r.width) / innerWidth;
    p.y = clamp(e.clientY - g.dy, 0, innerHeight - r.height) / innerHeight;
    applyWidget(g.w);
    if (g.w === 'status' || g.w === 'loc') placeMap();
});

document.addEventListener('pointerup', () => {
    if (!Edit.drag) return;
    Edit.drag.el.classList.remove('dragging');
    if (Edit.drag.handle) Edit.drag.handle.classList.remove('on');
    Edit.drag = null;
    save(0);
});

document.addEventListener('wheel', e => {
    if (!Edit.on) return;
    const el = e.target.closest('.w');
    if (!el) return;
    const w = el.dataset.w, p = pinWidget(w);
    const base = w === 'map' ? p.s || 1 : 1;
    const room = Math.min((innerWidth - p.x * innerWidth) / (el.offsetWidth / base), (innerHeight - p.y * innerHeight) / (el.offsetHeight / base));
    p.s = Math.round(clamp(Math.min((p.s || 1) + (e.deltaY < 0 ? 0.05 : -0.05), Math.max(room, p.s || 1)), 0.5, 2) * 100) / 100;
    applyWidget(w);
    save(300);
}, { passive: true });

// ==================== SETTINGS ==================== //
function applySettings(rebuildDash) {
    const s = state.settings;
    layout();
    applyAccent();
    applyScale();
    document.body.dataset.theme = themeOf();
    document.body.dataset.tod = state.tod;
    flag(hud, 'tint-off', !s.mapTint);
    flag($('#dash'), 'nocase', !s.dashCase);
    flag($('#dash'), 'nobg', s.dashBg === false);
    flag($('#ind'), 'nobg', s.dashBg === false);
    flag(document.body, 'cine', s.cinematic);
    $('#notify').className = 'pos-' + (state.notify.pos === 'left' ? 'left' : 'right');
    renderStatus();
    $('#money').dataset.style = MONEY_STYLES.includes(s.moneyStyle) ? s.moneyStyle : 'pills';
    renderAmounts();
    renderWallet();
    renderPid();
    renderLogo();
    renderWeapon();
    renderCross();
    renderLimit();
    chatApply();
    if (state.wp !== null) onWaypoint({ m: state.wp });
    renderNav();
    if (rebuildDash) {
        if (demo.kind) startDemo(demo.kind);
        else renderDash(state.veh, state.vt);
    } else if (!demo.kind) {
        renderInd(state.vt, state.veh && state.veh.kind);
    }
    applyLayout();
}

function onSettings(d) {
    state.settings = Object.assign({}, state.defaults, d.settings);
    applySettings(true);
    if ($('#menu').classList.contains('on')) renderMenu();
}

// ==================== MESSAGES ==================== //
const handlers = {
    // Settings as soon as the page is up, before a character is picked (the chat needs them)
    boot(d) {
        state.defaults = d.defaults || {};
        if (d.logo) state.logo = d.logo;
        onSettings(d);
    },
    init(d) {
        state.defaults = d.defaults || {};
        state.currency = d.currency || '$';
        state.auto = Object.assign(state.auto, d.auto || {});
        state.notify = d.notify || state.notify;
        state.limitTol = d.limitTolerance ?? 3;
        if (d.logo) state.logo = d.logo;
        if (d.players) state.players = d.players;
        onSettings(d);
        state.show = true;
        // Held back until the player is really in the world, then brought in by 'reveal'
        state.revealed = !d.hold;
        flag(hud, 'on', state.revealed);
    },
    settings: onSettings,
    // Switched on or off for the whole server by an admin (/hudsettings)
    server(d) {
        state.server = { stress: d.stress !== false, players: d.players !== false };
        if (d.notifyPos) {
            state.notify.pos = d.notifyPos;
            $('#notify').className = 'pos-' + (d.notifyPos === 'left' ? 'left' : 'right');
        }
        renderStatus();
        renderPid();
        if ($('#menu').classList.contains('on')) renderMenu();
    },
    show(d) {
        state.show = !!d.on;
        if (!state.show && !d.paused) state.revealed = false;
        flag(hud, 'on', state.show && state.revealed);
        flag(document.body, 'paused', d.paused);
    },
    status(d) {
        state.status = d;
        renderStatus();
    },
    reveal: reveal,
    pid(d) {
        state.pid = Number.isFinite(+d.id) ? +d.id : null;
        renderPid();
    },
    players(d) {
        state.players = d;
        renderPid();
    },
    logo(d) {
        state.logo = d;
        renderLogo();
    },
    cross(d) {
        state.aim = !!d.on;
        renderCross();
    },
    weapon(d) {
        state.weapon = d;
        renderWeapon();
    },
    growl() {
        if (state.settings.growlSound !== false) Sound.growl();
    },
    toggleHud(d) {
        state.photoMode = !d.on;
        flag(document.body, 'photo-mode', state.photoMode);
    },
    money: onMoney,
    job(d) {
        wallet.sampleJob = false;
        onJob(d);
    },
    tod(d) {
        state.tod = d.tod;
        document.body.dataset.tod = d.tod;
    },
    rect(d) {
        state.rect = d;
        placeMap();
    },
    shape(d) {
        state.maskFailed = !!d.failed;
        state.radius = d.radius;
        placeMap();
    },
    map(d) {
        state.mapOn = !!d.on;
        flag($('#maplayer'), 'on', state.mapOn);
        placeMap();
    },
    loc: onLoc,
    wp: onWaypoint,
    nav: onNav,
    limit(d) {
        state.limit = d.mph || null;
        renderLimit();
    },
    veh(d) {
        state.vt = null;
        showVehicle(d);
    },
    // another script draws its own speedometer for now (bucky-phone CarPlay)
    dashHidden(d) { flag(document.body, 'dash-off', !!d.on); },
    vt: onTelemetry,
    prompt: onPrompt,
    press: onPress,
    notify: onNotify,
    objective: onObjective,
    menu(d) { if (d.open) openMenu(); else closeMenu(); },
    debug() { hud.classList.toggle('debug'); },
};

addEventListener('message', e => {
    const d = e.data;
    if (d && handlers[d.a]) handlers[d.a](d);
});

buildMenu();
applyScale();

post('ready');
