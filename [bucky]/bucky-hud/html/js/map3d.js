'use strict';
// ==================== BUCKY HUD - 3D MAP (racing style) ==================== //
// Settings 'mapView' = 'race': our own minimap in the radar's frame instead of the game's flat
// radar, tilted back like a racing game, turning with the camera and zooming out with speed.
// client/map3d.lua sends where the player is a few times a second ('m3'), the blips near them
// ('m3blips') and the GPS route ('m3route'); this page fills in the frames in between.
//
// The map is the GTA V atlas: img/map/<tone>/base.webp (2000 px, the whole map) under sharp
// 1024 px tiles of the 8192 px atlas near the player (img/map/<tone>/<row>_<col>.webp, 8 x 8).
// Calibrated against landmarks: image fraction = ((117.3 + 0.02072 x) / 256, (172.8 - 0.0205 y) / 256).
// Plane units are metres: X = world x, Y = -world y (down the screen is south).
//
// The map is drawn on a canvas lying on the tilted plane. The canvas is redrawn each frame
// (turned, scaled, moved) at a fixed resolution, so it stays sharp at every zoom; only the tilt
// is left to the browser.

const M3 = (() => {
    const AX = 0.02072, BX = 117.3, AY = 0.0205, BY = 172.8;
    const imgX = fx => (fx * 256 - BX) / AX;             // atlas fraction -> world x
    const imgY = fy => -(BY - fy * 256) / AY;            // atlas fraction -> plane Y (= -world y)
    const ATLAS = { x0: imgX(0), x1: imgX(1), y0: imgY(0), y1: imgY(1) };
    const N = 8, TW = (ATLAS.x1 - ATLAS.x0) / N, TH = (ATLAS.y1 - ATLAS.y0) / N;
    const WATER = { dark: '#050a13', atlas: '#0fa8d2' };

    // Blip sprites the map has a glyph for (the rest are a coloured dot)
    const GLYPH = {
        8: 'pin', 162: 'pin', 1: null,
        50: 'car', 357: 'car', 225: 'car', 326: 'car', 524: 'car', 523: 'car', 56: 'car', 227: 'car', 669: 'car',
        361: 'pump', 415: 'pump', 354: 'pump',
        108: 'bank', 207: 'bank', 431: 'bank', 500: 'cash', 277: 'cash', 434: 'cash',
        60: 'badge', 137: 'badge', 526: 'badge', 188: 'badge',
        61: 'cross', 153: 'cross', 403: 'cross', 489: 'cross', 51: 'cross',
        110: 'gun', 150: 'gun', 313: 'gun', 432: 'gun', 119: 'crosshair',
        52: 'box', 59: 'box', 628: 'box', 478: 'box', 85: 'box', 67: 'box', 477: 'box',
        73: 'users', 71: 'users', 75: 'users', 362: 'users',
        446: 'engine', 72: 'engine', 402: 'engine', 544: 'engine', 643: 'engine',
        40: 'job', 411: 'job', 492: 'job', 350: 'job', 375: 'job', 374: 'job', 475: 'job', 476: 'job',
        90: 'plane', 307: 'plane', 359: 'plane', 423: 'plane', 43: 'rotor', 64: 'rotor', 360: 'rotor',
        410: 'anchor', 356: 'anchor', 404: 'anchor', 455: 'anchor', 471: 'anchor',
        38: 'flag', 309: 'flag', 315: 'flag', 611: 'flag', 127: 'flag',
        93: 'bottle', 121: 'bottle', 140: 'food', 79: 'food', 89: 'food', 106: 'food',
        280: 'heart',
    };

    const el = {};
    const S = {
        on: false, active: true, tone: null, base: null, tiles: new Map(), route: null, accent: '#f2b23a',
        blips: [], blipEls: new Map(), pos: new Map(), glide: 0,
        // last report from Lua and the smoothed view
        rep: null, t: 0, x: 0, y: 0, h: 0, ph: 0, k: 1, ready: false,
        frameW: 0, frameH: 0, raf: 0, last: 0, D: 0, q: 1,
    };
    const cfg = () => Object.assign({ tilt: 55, ahead: 0.7, near: 170, far: 420, farSpeed: 45, persp: 2.2 }, S.cfg || {});

    function build() {
        const host = $('#maplayer');
        const root = document.createElement('div');
        root.id = 'map3d';
        root.innerHTML = '<div class="m3-view"><canvas class="m3-canvas"></canvas></div><div class="m3-fade"></div><div class="m3-blips"></div>';
        host.insertBefore(root, host.firstChild);
        el.root = root;
        el.view = root.querySelector('.m3-view');
        el.cv = root.querySelector('.m3-canvas');
        el.ctx = el.cv.getContext('2d');
        el.blips = root.querySelector('.m3-blips');
    }

    function setTone(tone) {
        if (tone === S.tone) return;
        S.tone = tone;
        S.base = new Image();
        S.base.onerror = () => console.log(`[bucky-hud] 3D map: could not load img/map/${tone}/base.webp (is html/img/map in the fxmanifest files?)`);
        S.base.src = `img/map/${tone}/base.webp`;
        el.root.style.setProperty('--m3-water', WATER[tone]);
        el.root.dataset.tone = tone;
        S.tiles.clear();
    }

    // Sharp tiles round the player out to what the canvas covers; the oldest go when too many
    function updateTiles(reach) {
        const c0 = Math.max(0, Math.floor((S.x - reach - ATLAS.x0) / TW)), c1 = Math.min(N - 1, Math.floor((S.x + reach - ATLAS.x0) / TW));
        const r0 = Math.max(0, Math.floor((S.y - reach - ATLAS.y0) / TH)), r1 = Math.min(N - 1, Math.floor((S.y + reach - ATLAS.y0) / TH));
        const want = [];
        for (let r = r0; r <= r1; r++) for (let c = c0; c <= c1; c++) want.push(`${r}_${c}`);
        for (const key of want) {
            if (S.tiles.has(key)) continue;
            const [r, c] = key.split('_').map(Number);
            const im = new Image();
            im.decoding = 'async';
            im.src = `img/map/${S.tone}/${key}.webp`;
            S.tiles.set(key, { im, x: ATLAS.x0 + c * TW, y: ATLAS.y0 + r * TH });
        }
        if (S.tiles.size > 12) {
            for (const key of [...S.tiles.keys()]) {
                if (S.tiles.size <= 12) break;
                if (!want.includes(key)) S.tiles.delete(key);
            }
        }
        return want;
    }

    const wrap = a => ((a % 360) + 540) % 360 - 180;     // -180..180
    const ready = im => im && im.complete && im.naturalWidth > 0;

    // A point on the map (plane metres) to the frame (px), the same maths the browser does for
    // the tilted canvas: turn, scale, tilt, then perspective round the player's spot
    function project(X, Y) {
        const c = cfg(), t = c.tilt * Math.PI / 180, th = S.h * Math.PI / 180;
        const dx = X - S.x, dy = Y - S.y;
        const rx = (dx * Math.cos(th) - dy * Math.sin(th)) * S.k;
        const ry = (dx * Math.sin(th) + dy * Math.cos(th)) * S.k;
        const P = S.frameH * c.persp;
        const z = ry * Math.sin(t), d = Math.max(P * 0.15, P - z);
        const s = P / d;
        return { x: S.frameW / 2 + rx * s, y: S.frameH * c.ahead + ry * Math.cos(t) * s, s };
    }

    // How big the canvas must be (px on the plane) to cover everything the tilted frame shows
    function sizeCanvas() {
        const c = cfg(), W = S.frameW, H = S.frameH;
        if (!W || !H) return;
        const t = c.tilt * Math.PI / 180, P = H * c.persp, a = H * c.ahead, b = H - a;
        const den = P * Math.cos(t) - a * Math.sin(t);
        const far = Math.min(den > 0 ? a * P / den : 4 * H, 4 * H);
        const halfTop = (W / 2) * (P + far * Math.sin(t)) / P;
        const D = Math.ceil(2 * Math.max(far, halfTop, b / Math.cos(t)) * 1.05) + 4;
        const q = Math.min(1.5, 1600 / D);
        if (D === S.D && q === S.q) return;
        S.D = D;
        S.q = q;
        el.cv.width = Math.round(D * q);
        el.cv.height = Math.round(D * q);
        Object.assign(el.cv.style, { width: D + 'px', height: D + 'px', left: (W / 2 - D / 2) + 'px', top: (a - D / 2) + 'px' });
    }

    function draw(want) {
        const g = el.ctx, D = S.D, q = S.q, k = S.k;
        g.setTransform(1, 0, 0, 1, 0, 0);
        g.fillStyle = WATER[S.tone];
        g.fillRect(0, 0, el.cv.width, el.cv.height);
        g.imageSmoothingEnabled = true;
        g.imageSmoothingQuality = 'high';
        g.setTransform(q, 0, 0, q, 0, 0);
        g.translate(D / 2, D / 2);
        g.rotate(S.h * Math.PI / 180);
        g.scale(k, k);
        g.translate(-S.x, -S.y);
        if (ready(S.base)) g.drawImage(S.base, ATLAS.x0, ATLAS.y0, ATLAS.x1 - ATLAS.x0, ATLAS.y1 - ATLAS.y0);
        const seam = 0.6 / k;
        for (const key of want) {
            const t = S.tiles.get(key);
            if (t && ready(t.im)) g.drawImage(t.im, t.x - seam, t.y - seam, TW + seam * 2, TH + seam * 2);
        }
        // The GPS route, in the accent colour with a dark edge
        const R = S.route;
        if (R) {
            g.beginPath();
            g.moveTo(R[0], -R[1]);
            for (let i = 2; i < R.length; i += 2) g.lineTo(R[i], -R[i + 1]);
            g.lineJoin = 'round';
            g.lineCap = 'round';
            g.strokeStyle = 'rgba(0, 0, 0, .5)';
            g.lineWidth = 11 / k;
            g.stroke();
            g.strokeStyle = S.accent;
            g.lineWidth = 6.5 / k;
            g.stroke();
        }
        // The player's arrow, lying on the map
        g.setTransform(q, 0, 0, q, 0, 0);
        g.translate(D / 2, D / 2);
        g.rotate((S.h - S.ph) * Math.PI / 180);
        const a = 15;
        g.beginPath();
        g.moveTo(0, -a * 1.3);
        g.lineTo(a * 0.85, a * 0.95);
        g.lineTo(0, a * 0.5);
        g.lineTo(-a * 0.85, a * 0.95);
        g.closePath();
        g.shadowColor = S.accent;
        g.shadowBlur = 12;
        g.fillStyle = '#fff';
        g.fill();
        g.shadowBlur = 0;
        g.lineWidth = 2;
        g.strokeStyle = 'rgba(0, 0, 0, .6)';
        g.stroke();
    }

    function frame(now) {
        S.raf = requestAnimationFrame(frame);
        const dt = Math.min(0.1, (now - (S.last || now)) / 1000);
        S.last = now;
        const r = S.rep;
        if (!r || !S.D) return;
        const c = cfg();
        // Where the player is now: the last report moved on by its velocity (at most a little),
        // and the view eases toward that so a late message never jumps
        const age = Math.min(0.25, (now - S.t) / 1000);
        const tx = r.x + (r.vx || 0) * age, ty = -(r.y + (r.vy || 0) * age);
        const th = r.h + (r.hr || 0) * age;
        if (!S.ready) {
            S.x = tx; S.y = ty; S.h = th; S.ph = r.ph; S.ready = true;
        }
        const ease = 1 - Math.exp(-dt * 14), turn = 1 - Math.exp(-dt * 10);
        S.x += (tx - S.x) * ease;
        S.y += (ty - S.y) * ease;
        S.h += wrap(th - S.h) * turn;
        S.ph += wrap(r.ph - S.ph) * turn;
        // Zoom: metres from the player to the frame's side, further out the faster they go
        const f = Math.min(1, Math.max(0, (r.sp || 0) / c.farSpeed));
        const metres = c.near + (c.far - c.near) * (f * f * (3 - 2 * f));
        const k = (S.frameW / 2) / metres;
        S.k += (k - S.k) * (1 - Math.exp(-dt * 2.5));

        el.view.style.perspective = (S.frameH * c.persp) + 'px';
        el.view.style.perspectiveOrigin = `50% ${c.ahead * 100}%`;
        el.cv.style.transform = `rotateX(${c.tilt}deg)`;

        draw(updateTiles(Math.max(500, (S.D / 2) / S.k * 1.1)));
        S.glide = 1 - Math.exp(-dt * 3);
        placeBlips();
    }

    function blipEl(b) {
        let e = S.blipEls.get(b.id);
        if (!e) {
            e = document.createElement('div');
            e.className = 'm3-blip';
            S.blipEls.set(b.id, e);
            el.blips.appendChild(e);
        }
        const g = b.s === 8 ? 'pin' : GLYPH[b.s];
        const look = `${g || ''}|${b.c}|${b.s === 8}`;
        if (e.__look !== look) {
            e.__look = look;
            e.style.setProperty('--bc', b.c || '#fff');
            e.classList.toggle('wp', b.s === 8);
            e.classList.toggle('dot', !g);
            e.innerHTML = g ? `<svg class="ic" viewBox="0 0 24 24"><use href="#i-${g}"/></svg>` : '<i></i>';
        }
        return e;
    }

    // Blips stand upright over their spot; the waypoint and route blips stay on the frame's edge
    // when they're off it, the others only show while they're on the map
    function placeBlips() {
        const W = S.frameW, H = S.frameH, pad = Math.max(12, H * 0.08);
        const seen = new Set();
        for (const b of S.blips) {
            const e = blipEl(b);
            seen.add(b.id);
            // Moving blips (cars, people) glide to their new spot instead of jumping each scan
            let q = S.pos.get(b.id);
            if (!q) { q = { x: b.x, y: b.y }; S.pos.set(b.id, q); }
            q.x += (b.x - q.x) * S.glide;
            q.y += (b.y - q.y) * S.glide;
            const p = project(q.x, -q.y);
            let x = p.x, y = p.y, out = x < pad || x > W - pad || y < pad || y > H - pad;
            if (out && b.pin) {
                // Along the line from the player's spot to the blip, stopped at the edge
                const ax = W / 2, ay = H * cfg().ahead;
                let vx = x - ax, vy = y - ay;
                if (p.s <= 0.16) vy = -Math.abs(vy) || -1;
                const sx = vx ? ((vx > 0 ? W - pad : pad) - ax) / vx : Infinity;
                const sy = vy ? ((vy > 0 ? H - pad : pad) - ay) / vy : Infinity;
                const m = Math.min(Math.abs(sx), Math.abs(sy));
                x = ax + vx * m;
                y = ay + vy * m;
                out = false;
                e.classList.add('edge');
            } else {
                e.classList.remove('edge');
            }
            e.classList.toggle('hide', out);
            if (!out) e.style.transform = `translate(${x.toFixed(1)}px, ${y.toFixed(1)}px) scale(${Math.min(1.15, Math.max(0.7, p.s)).toFixed(3)})`;
        }
        for (const [id, e] of S.blipEls) {
            if (!seen.has(id)) { e.remove(); S.blipEls.delete(id); S.pos.delete(id); }
        }
    }

    function measure() {
        const host = $('#maplayer');
        S.frameW = host.offsetWidth;
        S.frameH = host.offsetHeight;
        sizeCanvas();
    }

    function apply() {
        const s = state.settings;
        const on = s.mapView === 'race' && S.active;
        if (on !== S.on) {
            S.on = on;
            document.body.classList.toggle('map3d', on);
            if (on && !S.raf) { S.last = 0; S.raf = requestAnimationFrame(frame); }
            if (!on && S.raf) { cancelAnimationFrame(S.raf); S.raf = 0; }
            S.ready = false;
        }
        setTone(s.mapTone === 'atlas' ? 'atlas' : 'dark');
        S.accent = getComputedStyle(document.body).getPropertyValue('--accent').trim() || '#f2b23a';
        measure();
    }

    build();
    if (window.ResizeObserver) new ResizeObserver(measure).observe($('#maplayer'));

    handlers.m3 = d => {
        if (d.cfg) { S.cfg = d.cfg; S.D = 0; sizeCanvas(); }
        if (typeof d.active === 'boolean' && d.active !== S.active) { S.active = d.active; apply(); }
        if (typeof d.x !== 'number') return;
        S.rep = d;
        S.t = performance.now();
    };
    handlers.m3blips = d => { S.blips = Array.isArray(d.list) ? d.list : []; };
    // The GPS route as flat world x, y pairs (client/map3d.lua), or none
    handlers.m3route = d => { S.route = Array.isArray(d.pts) && d.pts.length >= 4 ? d.pts : null; };

    return { apply, project, S };
})();

// The map follows the menu: applySettings runs on every settings change
const _m3Apply = applySettings;
applySettings = function (rebuild) { _m3Apply(rebuild); M3.apply(); };
M3.apply();
