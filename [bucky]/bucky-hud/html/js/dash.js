'use strict';
// ==================== BUCKY HUD - DASHBOARDS ==================== //
// Speedometer styles for cars, EVs, bikes, trucks and boats (pro, modern, bold, digital,
// analogue, classic, minimal, street) and instrument sets for aircraft (analogue, digital, display).
// Each builder returns { root, update(d, sweeping) }. d is the telemetry from
// client/vehicle.lua: s speed (m/s), r rpm (0.2 idle - 1.0), g gear (0 = R), mg manual gear from bucky-driving ('N', 'R', '1'..), rev, on, f fuel,
// e engine, t temp, li lights, ind indicators, hb handbrake, sb seatbelt, cr cruise,
// n / na nitrous, hr harness, odo trip (10 m), pw / rg EV power and regen, air psi, tr trailer,
// rl roll, p pitch, hd heading, alt / agl metres, vs m/s, gd landing gear, rot rotor, dp depth.

window.Dash = (() => {
    const NS = 'http://www.w3.org/2000/svg';
    const MS = { mph: 2.23694, kmh: 3.6, kt: 1.943844 };
    const FT = 3.28084;
    let uid = 0;

    const clamp = (v, a, b) => Math.max(a, Math.min(b, v));
    const S = (tag, attrs, parent) => {
        const e = document.createElementNS(NS, tag);
        for (const k in attrs) e.setAttribute(k, attrs[k]);
        if (parent) parent.appendChild(e);
        return e;
    };
    const H = html => {
        const t = document.createElement('template');
        t.innerHTML = html.trim();
        return t.content.firstElementChild;
    };
    const T = (parent, x, y, text, cls) => {
        const t = S('text', { x: +(+x).toFixed(2), y: +(+y).toFixed(2), class: cls }, parent);
        t.textContent = text;
        return t;
    };
    const set = (el, v) => {
        v = String(v);
        if (el.__v !== v) { el.__v = v; el.textContent = v; }
    };
    const flag = (el, cls, on) => {
        on = !!on;
        const key = '__' + cls;
        if (el[key] !== on) { el[key] = on; el.classList.toggle(cls, on); }
    };
    const pt = (cx, cy, r, deg) => {
        const a = (deg - 90) * Math.PI / 180;
        return [cx + r * Math.cos(a), cy + r * Math.sin(a)];
    };
    const arc = (cx, cy, r, a0, a1) => {
        const [x0, y0] = pt(cx, cy, r, a0);
        const [x1, y1] = pt(cx, cy, r, a1);
        return `M${x0.toFixed(2)} ${y0.toFixed(2)}A${r} ${r} 0 ${Math.abs(a1 - a0) > 180 ? 1 : 0} ${a1 > a0 ? 1 : 0} ${x1.toFixed(2)} ${y1.toFixed(2)}`;
    };
    const icon = id => `<svg class="ic" viewBox="0 0 24 24"><use href="#i-${id}"/></svg>`;
    const useIcon = (parent, id, x, y, size, cls) =>
        S('use', { href: '#i-' + id, x: (x - size / 2).toFixed(2), y: (y - size / 2).toFixed(2), width: size, height: size, class: cls }, parent);
    const fmt = n => Math.round(n).toLocaleString('en-US');
    const compass = hd => ['N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW'][Math.round(((hd % 360) + 360) % 360 / 45) % 8];
    const level = (el, v, warn, bad) => { flag(el, 'warn', v < warn && v >= bad); flag(el, 'bad', v < bad); };

    // ---------- vehicle specifics ----------
    // Tachometer per kind: dial maximum, redline and label step; the game's rpm (0.2 idle to 1.0)
    // is spread between idle and top so the needle reads like a real engine.
    const TACH = {
        car: { max: 8, red: 6.5, step: 1, idle: 0.8, top: 7.2, lab: '×1000 RPM' },
        bike: { max: 14, red: 11.5, step: 2, idle: 1.4, top: 12.8, lab: '×1000 RPM' },
        truck: { max: 30, red: 25, step: 5, idle: 6, top: 24, lab: '×100 RPM' },
        boat: { max: 6, red: 5, step: 1, idle: 0.7, top: 5.4, lab: '×1000 RPM' },
    };
    const tachOf = info => TACH[info.kind] || TACH.car;
    const isEV = info => info.kind === 'ev';
    const unitOf = (info, ctx) => info.kind === 'boat' ? 'kt' : ctx.units === 'kmh' ? 'kmh' : 'mph';
    const UNIT = { mph: 'MPH', kmh: 'KM/H', kt: 'KNOTS' };
    const DIST = { mph: 'MI', kmh: 'KM', kt: 'NM' };
    const speedOf = (d, u) => Math.round((d.s || 0) * MS[u]);
    const SCALES = { mph: [80, 100, 120, 140, 160, 180, 200, 220, 240, 260], kmh: [120, 160, 200, 240, 280, 320, 360, 400], kt: [30, 40, 50, 60, 80, 100] };
    const speedMax = (info, u) => {
        const v = (info.max || 45) * 1.12 * MS[u];
        return SCALES[u].find(m => m >= v) || SCALES[u][SCALES[u].length - 1];
    };
    const majorFor = max => max <= 100 ? 10 : max <= 200 ? 20 : 40;
    const rpmOf = (d, t) => (!d.on || !d.r) ? 0 : t.idle + clamp((d.r - 0.2) / 0.8, 0, 1) * (t.top - t.idle);
    const gearText = (d, info) => {
        if (d.mg) return d.mg; // bucky-driving manual gearbox: the selected gear, even when stalled
        if (!d.on) return 'P';
        if (d.rev || d.g === 0) return 'R';
        if (info.kind === 'ev') return 'D';
        if ((d.s || 0) < 0.4) return 'N';
        if (info.kind === 'boat') return 'F';
        return String(d.g || 1);
    };
    const odoText = (d, u) => (((d.odo || 0) * 10) / (u === 'kt' ? 1852 : u === 'kmh' ? 1000 : 1609.34)).toFixed(1).padStart(7, '0');

    // ---------- shared parts ----------
    // Arc gauge: track plus a fill drawn with a dash (pathLength 100)
    const arcBar = (svg, cx, cy, r, a0, a1, cls, fillOnly) => {
        if (!fillOnly) S('path', { d: arc(cx, cy, r, a0, a1), class: 'ab-t ' + cls }, svg);
        const f = S('path', { d: arc(cx, cy, r, a0, a1), class: 'ab-f ' + cls, pathLength: 100 }, svg);
        f.style.strokeDasharray = '0 100';
        let last = -1;
        return {
            el: f,
            // An empty fill is hidden: its round caps would otherwise leave a dot at each end
            set(p) {
                const v = Math.round(clamp(p || 0, 0, 1) * 1000) / 10;
                if (v === last) return;
                last = v;
                f.style.strokeDasharray = `${v} 1000`;
                f.style.opacity = v > 0 ? '' : '0';
            },
        };
    };

    // Where a tick label goes: a fixed gap inside the ticks, pulled in by how far the label's box
    // reaches towards the rim at its angle, so wide numbers never touch the ticks and every
    // label sits the same distance from them. fs is the font size, cw a character's width in fs.
    const labelR = (inner, a, text, fs, cw) => {
        const r = a * Math.PI / 180;
        return inner - text.length * cw * fs / 2 * Math.abs(Math.sin(r)) - 0.37 * fs * Math.abs(Math.cos(r));
    };

    // Odometer pill used by the modern styles
    const odoPill = (svg, cx, y, u) => {
        S('rect', { x: cx - 36, y, width: 72, height: 18, rx: 9, class: 'odo-bg' }, svg);
        const t = S('text', { x: cx, y: y + 9.5, class: 'odo-t' }, svg);
        const n = S('tspan', {}, t);
        const unit = S('tspan', { class: 'u', dx: 3 }, t);
        unit.textContent = DIST[u];
        return n;
    };

    // Analog dial. Angles in degrees, 0 = up, clockwise; needles turn with a CSS transform.
    const dial = o => {
        const svg = S('svg', { viewBox: '0 0 200 200', class: 'dial ' + (o.cls || '') });
        S('circle', { cx: 100, cy: 100, r: 99, class: 'bezel' }, svg);
        S('circle', { cx: 100, cy: 100, r: 91, class: 'face' }, svg);
        S('circle', { cx: 100, cy: 100, r: 91, class: 'vig' }, svg);
        S('circle', { cx: 100, cy: 100, r: 91.5, class: 'lip' }, svg);
        const ang = v => o.a0 + (clamp(v, o.min, o.max) - o.min) / (o.max - o.min) * (o.a1 - o.a0);
        (o.zones || []).forEach(z => S('path', { d: arc(100, 100, z.r || 83, ang(z.from), ang(z.to)), class: 'zone ' + z.cls }, svg));
        const tr = o.tickR || 86;
        const steps = Math.round((o.max - o.min) / o.major * o.minor);
        const labels = [];
        for (let i = 0; i <= steps; i++) {
            const v = o.min + i * o.major / o.minor;
            const a = ang(v);
            const major = i % o.minor === 0;
            const [x0, y0] = pt(100, 100, tr, a);
            const [x1, y1] = pt(100, 100, tr - (major ? 10 : 5), a);
            S('line', { x1: x0.toFixed(2), y1: y0.toFixed(2), x2: x1.toFixed(2), y2: y1.toFixed(2), class: major ? 'tk mj' : 'tk' }, svg);
            if (major && o.label) {
                const text = o.label(Math.round(v * 100) / 100);
                if (text !== null && text !== undefined) labels.push([a, String(text)]);
            }
        }
        // Three-digit scales get a smaller face so the numbers keep some air between them
        if (labels.length) {
            const cream = (o.cls || '').split(' ').includes('cream');
            const len = Math.max(...labels.map(l => l[1].length));
            const dense = len >= 3 && labels.length > 8;
            const fs = o.lfs || (len >= 3 ? (dense ? 12.5 : 14.5) : cream ? 15 : 16);
            labels.forEach(([a, text]) => {
                const r = o.labelR || labelR(tr - 10 - 5, a, text, fs, cream ? 0.5 : 0.6);
                const l = T(svg, ...pt(100, 100, r, a), text, 'lbl');
                l.style.fontSize = fs + 'px';
                if (dense) l.style.letterSpacing = '-.3px';
            });
        }
        const mid = S('g', { class: 'mid' }, svg);
        // Each needle carries its own flat shadow (a blur filter would be redrawn on every move)
        const needles = (o.needles || [{ len: o.needleLen || 82, tail: 16, w: 2.4, cls: '' }]).map(n => {
            const g = S('g', { class: 'needle ' + n.cls }, svg);
            const shape = `M100 ${100 - n.len}L${100 + n.w} 100L100 ${100 + n.tail}L${100 - n.w} 100Z`;
            S('path', { d: shape, class: 'nd-sh', transform: 'translate(1.6 2.6)' }, g);
            S('path', { d: shape, class: 'nd' }, g);
            return g;
        });
        S('circle', { cx: 100, cy: 100, r: o.hub || 7.5, class: 'hub' }, svg);
        S('circle', { cx: 100, cy: 100, r: 91, class: 'glare' }, svg);
        S('path', { d: 'M24 86A77 77 0 0 1 150 32A92 92 0 0 0 24 86Z', class: 'gloss' }, svg);
        const last = [];
        const turn = (i, deg) => {
            const v = deg.toFixed(1);
            if (last[i] !== v) { last[i] = v; needles[i].style.transform = `rotate(${v}deg)`; }
        };
        needles.forEach((_, i) => turn(i, o.a0));
        return { svg, mid, ang, turn, set: v => turn(0, ang(v)) };
    };

    // 7-segment digits; unlit segments stay faintly visible, like a real display
    const SEG = { 0: 'abcdef', 1: 'bc', 2: 'abged', 3: 'abgcd', 4: 'fgbc', 5: 'afgcd', 6: 'afgedc', 7: 'abc', 8: 'abcdefg', 9: 'abcdfg', '-': 'g', ' ': '' };
    const hSeg = (x1, x2, y, t) => `${x1},${y} ${x1 + t / 2},${y - t / 2} ${x2 - t / 2},${y - t / 2} ${x2},${y} ${x2 - t / 2},${y + t / 2} ${x1 + t / 2},${y + t / 2}`;
    const vSeg = (x, y1, y2, t) => `${x},${y1} ${x + t / 2},${y1 + t / 2} ${x + t / 2},${y2 - t / 2} ${x},${y2} ${x - t / 2},${y2 - t / 2} ${x - t / 2},${y1 + t / 2}`;
    const SEG_PTS = (() => {
        const g = 1.6, t = 6;
        return {
            a: hSeg(5 + g, 35 - g, 5, t), g: hSeg(5 + g, 35 - g, 35, t), d: hSeg(5 + g, 35 - g, 65, t),
            f: vSeg(5, 5 + g, 35 - g, t), b: vSeg(35, 5 + g, 35 - g, t), e: vSeg(5, 35 + g, 65 - g, t), c: vSeg(35, 35 + g, 65 - g, t),
        };
    })();
    const seg7 = (n, cls) => {
        const svg = S('svg', { viewBox: `0 0 ${n * 46 - 6} 70`, class: 'seg7 ' + (cls || '') });
        const digits = [];
        for (let i = 0; i < n; i++) {
            const g = S('g', { transform: `translate(${i * 46} 0)` }, svg);
            const segs = {};
            for (const k in SEG_PTS) segs[k] = S('polygon', { points: SEG_PTS[k] }, g);
            digits.push(segs);
        }
        let last = '';
        return {
            svg,
            set(str) {
                str = String(str).padStart(n, ' ').slice(-n);
                if (str === last) return;
                last = str;
                for (let i = 0; i < n; i++) {
                    const on = SEG[str[i]] || '';
                    for (const k in digits[i]) flag(digits[i][k], 'on', on.includes(k));
                }
            },
        };
    };

    // Mechanical odometer: digit drums that roll into each other like a fuel pump counter.
    // The tenths drum turns continuously; each drum to its left turns while the one on its
    // right goes from 9 to 0, just like the real thing.
    const rollOdo = (digits, u) => {
        const strip = '<b>' + '01234567890'.split('').map(n => `<s>${n}</s>`).join('') + '</b>';
        const el = H(`<div class="roll"><span class="roll-win">${Array.from({ length: digits }, (_, i) => `<i class="${i === digits - 1 ? 't' : ''}">${strip}</i>`).join('')}</span></div>`);
        const drums = [...el.querySelectorAll('b')].reverse();
        const last = drums.map(() => -1);
        return {
            el,
            set(d) {
                const tenths = Math.max(0, ((d.odo || 0) * 10) / (u === 'kt' ? 1852 : u === 'kmh' ? 1000 : 1609.34) * 10);
                drums.forEach((drum, k) => {
                    const place = Math.pow(10, k);
                    let pos;
                    if (k === 0) {
                        pos = tenths % 10;
                    } else {
                        const below = tenths % place;
                        pos = Math.floor(tenths / place) % 10;
                        if (below > place - 1) pos += below - (place - 1);
                    }
                    pos = Math.round(pos * 100) / 100;
                    if (pos === last[k]) return;
                    // 9 -> 0 lands on the spare 0 at the bottom of the drum, then resets unseen
                    const wrapped = last[k] >= 0 && pos < last[k] - 5;
                    drum.style.transition = wrapped ? 'none' : '';
                    drum.style.transform = `translateY(${(-pos / 11 * 100).toFixed(3)}%)`;
                    last[k] = pos;
                });
            },
        };
    };

    // A gauge sunk into the dashboard housing; anything else on the face (the odometer) goes in
    // cup.firstElementChild, which is exactly the dial's box
    const cup = (svg, size) => {
        const el = H(`<div class="cup ${size}"><div class="cup-in"></div></div>`);
        el.firstElementChild.append(svg);
        return el;
    };

    // EV power needle value: regen swings below zero
    const evPower = d => d.rg > 0 ? -0.3 * d.rg / 100 : (d.pw || 0) / 100;

    // ======================================================================
    //  PRO: disc with RPM ring, fuel and engine arcs outside
    // ======================================================================
    const pro = (info, ctx) => {
        const u = unitOf(info, ctx), ev = isEV(info), t = tachOf(info);
        const root = H('<div class="dash pro"><svg viewBox="0 0 240 240"></svg></div>');
        const svg = root.firstElementChild;
        const C = 120;
        S('circle', { cx: C, cy: C, r: 101, class: 'disc' }, svg);
        const fuel = arcBar(svg, C, C, 112.5, -142, -52, 'side');
        const eng = arcBar(svg, C, C, 112.5, 142, 52, 'side');
        useIcon(svg, ev ? 'battery' : 'pump', ...pt(C, C, 112.5, -38), 15, 'side-ic');
        useIcon(svg, 'engine', ...pt(C, C, 112.5, 38), 15, 'side-ic');
        let meter, regen, hot;
        if (ev) {
            S('path', { d: arc(C, C, 91.5, -165, 135), class: 'ab-t rpm' }, svg);
            regen = arcBar(svg, C, C, 91.5, -118, -165, 'regen', true);
            meter = arcBar(svg, C, C, 91.5, -118, 135, 'rpm', true);
            for (const a of [-165, -118, -55, 8, 71, 135]) {
                const [x0, y0] = pt(C, C, 84, a), [x1, y1] = pt(C, C, a === -118 ? 76 : 79, a);
                S('line', { x1: x0, y1: y0, x2: x1, y2: y1, class: 'tk mj' + (a === 135 ? ' red' : '') }, svg);
            }
            T(svg, ...pt(C, C, 64, -128), 'CHG', 'tk-l ev');
            T(svg, ...pt(C, C, 68, -65), 'ECO', 'tk-l ev');
            T(svg, ...pt(C, C, 68, 120), 'PWR', 'tk-l ev');
            hot = 0.85;
        } else {
            const ang = v => -135 + v / t.max * 270;
            for (let i = 0; i <= (t.max / t.step) * 2; i++) {
                const v = i * t.step / 2, a = ang(v), major = i % 2 === 0;
                const [x0, y0] = pt(C, C, 84, a), [x1, y1] = pt(C, C, major ? 76.5 : 80.5, a);
                S('line', { x1: x0, y1: y0, x2: x1, y2: y1, class: 'tk' + (major ? ' mj' : '') + (v >= t.red ? ' red' : '') }, svg);
                if (major) T(svg, ...pt(C, C, labelR(72, a, String(v), 14, 0.62), a), String(v), 'tk-l' + (v >= t.red ? ' red' : ''));
            }
            T(svg, C, 207, t.lab, 'tk-c');
            meter = arcBar(svg, C, C, 91.5, -135, 135, 'rpm');
            hot = t.red / t.max;
        }
        // Top to bottom: gear, speed, unit, then the odometer in the gap at the bottom of the ring
        const gearBg = S('circle', { cx: C, cy: 80, r: 11, class: 'gear-bg' }, svg);
        const gear = T(svg, C, 80.5, 'P', 'gear-t');
        const spd = T(svg, C, 124, '0', 'spd');
        T(svg, C, 156, UNIT[u], 'unit');
        const odo = odoPill(svg, C, 177, u);
        return {
            root, sweep: true,
            update(d, sw) {
                set(spd, speedOf(d, u));
                const g = gearText(d, info);
                set(gear, g);
                flag(gearBg, 'rev', g === 'R');
                fuel.set(sw ? 1 : d.f / 100);
                level(fuel.el, d.f, 25, 12);
                eng.set(sw ? 1 : d.e / 100);
                level(eng.el, d.e, 60, 30);
                const p = sw ? 1 : ev ? (d.pw || 0) / 100 : rpmOf(d, t) / t.max;
                meter.set(p);
                flag(meter.el, 'hot', p >= hot);
                if (regen) regen.set(sw ? 0 : (d.rg || 0) / 100);
                set(odo, odoText(d, u));
                flag(root, 'dark', !d.on);
            },
        };
    };

    // ======================================================================
    //  MODERN: speed ring with engine and fuel rings beside it
    // ======================================================================
    const miniRing = (ic, cls) => {
        const svg = S('svg', { viewBox: '0 0 80 80', class: 'mini-ring ' + cls });
        S('circle', { cx: 40, cy: 40, r: 37, class: 'disc' }, svg);
        const bar = arcBar(svg, 40, 40, 28.5, -135, 135, 'mini');
        useIcon(svg, ic, 40, 40, 22, 'mini-ic');
        return { svg, bar };
    };

    const modern = (info, ctx) => {
        const u = unitOf(info, ctx), ev = isEV(info), t = tachOf(info), max = speedMax(info, u);
        const root = H('<div class="dash modern"><div class="mo-side"></div><svg class="mo-dial" viewBox="0 0 200 200"></svg></div>');
        const eng = miniRing('engine', 'eng');
        const fuel = miniRing(ev ? 'battery' : 'pump', 'fuel');
        root.firstElementChild.append(eng.svg, fuel.svg);
        const svg = root.lastElementChild;
        S('circle', { cx: 100, cy: 100, r: 93, class: 'disc' }, svg);
        const sp = arcBar(svg, 100, 100, 80, -135, 135, 'spd-arc');
        const rpm = arcBar(svg, 100, 100, 67, -135, 135, 'thin');
        const gearBg = S('circle', { cx: 100, cy: 54, r: 12, class: 'gear-bg' }, svg);
        const gear = T(svg, 100, 54.5, 'P', 'gear-t');
        const spd = T(svg, 100, 100, '0', 'spd m');
        T(svg, 100, 129, UNIT[u], 'unit');
        const odo = odoPill(svg, 100, 146, u);
        return {
            root, sweep: true,
            update(d, sw) {
                const v = speedOf(d, u);
                set(spd, v);
                sp.set(sw ? 1 : v / max);
                const p = sw ? 1 : ev ? (d.pw || 0) / 100 : rpmOf(d, t) / t.max;
                rpm.set(p);
                flag(rpm.el, 'hot', ev ? p > 0.85 : p >= t.red / t.max);
                eng.bar.set(sw ? 1 : d.e / 100);
                level(eng.svg, d.e, 60, 30);
                fuel.bar.set(sw ? 1 : d.f / 100);
                level(fuel.svg, d.f, 25, 12);
                const g = gearText(d, info);
                set(gear, g);
                flag(gearBg, 'rev', g === 'R');
                set(odo, odoText(d, u));
                flag(root, 'dark', !d.on);
            },
        };
    };

    // ======================================================================
    //  BOLD: big digits with unlit leading zeros
    // ======================================================================
    const bold = (info, ctx) => {
        const u = unitOf(info, ctx), ev = isEV(info), t = tachOf(info);
        const zone = ev ? 15 : Math.round((1 - t.red / t.max) * 100);
        const root = H(`<div class="dash bold">
            <div class="bd-num"><span class="gh"></span><span class="nv">0</span></div>
            <div class="bd-mid"><div class="bd-rpm"><i class="zone" style="width:${zone}%"></i><b></b></div><span class="bd-gear">P</span><span class="bd-unit">${UNIT[u]}</span></div>
            <div class="bd-foot">
                <span class="bd-mini fuel">${icon(ev ? 'battery' : 'pump')}<i><b></b></i></span>
                <span class="bd-mini eng">${icon('engine')}<i><b></b></i></span>
                <span class="bd-odo"><b></b><em>${DIST[u]}</em></span>
            </div>
        </div>`);
        const q = s => root.querySelector(s);
        const gh = q('.gh'), nv = q('.nv'), rpm = q('.bd-rpm > b'), gear = q('.bd-gear'), odo = q('.bd-odo b');
        const fuel = q('.bd-mini.fuel'), eng = q('.bd-mini.eng');
        const fb = fuel.querySelector('b'), eb = eng.querySelector('b');
        return {
            root, sweep: true,
            update(d, sw) {
                const v = String(speedOf(d, u));
                set(gh, v.length < 3 ? '0'.repeat(3 - v.length) : '');
                set(nv, v);
                const p = sw ? 1 : ev ? (d.pw || 0) / 100 : rpmOf(d, t) / t.max;
                rpm.style.transform = `scaleX(${clamp(p, 0, 1).toFixed(3)})`;
                flag(rpm, 'hot', p >= 1 - zone / 100);
                const g = gearText(d, info);
                set(gear, g);
                flag(gear, 'rev', g === 'R');
                fb.style.transform = `scaleX(${clamp(sw ? 1 : d.f / 100, 0, 1)})`;
                eb.style.transform = `scaleX(${clamp(sw ? 1 : d.e / 100, 0, 1)})`;
                level(fuel, d.f, 25, 12);
                level(eng, d.e, 60, 30);
                set(odo, odoText(d, u));
                flag(root, 'dark', !d.on);
            },
        };
    };

    // ======================================================================
    //  DIGITAL: 80s vacuum fluorescent display
    // ======================================================================
    const digital = (info, ctx) => {
        const u = unitOf(info, ctx), ev = isEV(info), t = tachOf(info);
        const root = H(`<div class="dash digital">
            <div class="vf-main">
                <div class="vf-tags"><span class="vf-tag state">${ev ? 'READY' : 'ENGINE'}</span><span class="vf-tag gear">P</span><span class="vf-unit">${UNIT[u]}</span></div>
                <div class="vf-speed"></div>
                <div class="vf-bars"></div>
                <div class="vf-scale"><span>0</span><span>${ev ? 'POWER' : t.lab}</span><span>${ev ? 100 : t.max}</span></div>
            </div>
            <div class="vf-side">
                <div class="vf-tile eng">${icon('engine')}<span class="n"></span><em>%</em></div>
                <div class="vf-tile fuel">${icon(ev ? 'battery' : 'pump')}<span class="n"></span><em>%</em></div>
                <div class="vf-odo"><b></b><em>${DIST[u]}</em></div>
            </div>
        </div>`);
        const q = s => root.querySelector(s);
        const spd = seg7(3, 'big');
        q('.vf-speed').append(spd.svg);
        const engN = seg7(3, 'small'), fuelN = seg7(3, 'small');
        q('.vf-tile.eng .n').append(engN.svg);
        q('.vf-tile.fuel .n').append(fuelN.svg);
        const bars = [];
        const hotFrom = Math.round(26 * (ev ? 0.85 : t.red / t.max));
        for (let i = 0; i < 26; i++) {
            const b = H(`<i style="height:${30 + i * 2.8}%"></i>`);
            if (i >= hotFrom) b.classList.add('hot');
            q('.vf-bars').append(b);
            bars.push(b);
        }
        const st = q('.vf-tag.state'), gear = q('.vf-tag.gear'), odo = q('.vf-odo b');
        return {
            root, sweep: true,
            update(d, sw) {
                spd.set(speedOf(d, u));
                const p = sw ? 1 : ev ? (d.pw || 0) / 100 : rpmOf(d, t) / t.max;
                const lit = Math.round(clamp(p, 0, 1) * bars.length);
                bars.forEach((b, i) => flag(b, 'on', i < lit));
                engN.set(Math.round(d.e));
                fuelN.set(Math.round(d.f));
                flag(q('.vf-tile.eng'), 'bad', d.e < 30);
                flag(q('.vf-tile.fuel'), 'bad', d.f < 12);
                set(gear, gearText(d, info));
                flag(st, 'on', d.on);
                set(odo, odoText(d, u));
                flag(root, 'dark', !d.on);
            },
        };
    };

    // ======================================================================
    //  ANALOGUE: black-faced dials with red needles in a moulded binnacle
    // ======================================================================
    const miniFuel = (cls, ic) => {
        const m = dial({ cls: cls + ' mini', min: 0, max: 1, a0: -60, a1: 60, major: 0.5, minor: 2, lfs: 22, label: v => v === 0 ? 'E' : v === 1 ? 'F' : null, zones: [{ from: 0, to: 0.15, cls: 'red', r: 82 }], needleLen: 72, hub: 9 });
        useIcon(m.mid, ic, 100, 132, 28, 'mid-ic');
        return m;
    };

    const powerDial = cls => {
        const m = dial({ cls: cls + ' tach', min: -0.3, max: 1, a0: -130, a1: 130, major: 0.1, minor: 1, zones: [{ from: -0.3, to: 0, cls: 'eco' }, { from: 0.85, to: 1, cls: 'red' }] });
        [[-0.2, 'CHG'], [0.2, 'ECO'], [0.8, 'PWR']].forEach(([v, l]) => T(m.mid, ...pt(100, 100, 60, m.ang(v)), l, 'lbl sm'));
        return m;
    };

    const tempDial = cls => {
        const m = dial({ cls: cls + ' mini', min: 60, max: 140, a0: -60, a1: 60, major: 40, minor: 2, lfs: 22, label: v => v === 60 ? 'C' : v === 140 ? 'H' : null, zones: [{ from: 120, to: 140, cls: 'red', r: 82 }], needleLen: 72, hub: 9 });
        useIcon(m.mid, 'temp', 100, 132, 28, 'mid-ic');
        return m;
    };

    // Shared cluster: tach on the left, fuel and temperature in the middle, speedo on the right
    const cluster = (info, ctx, skin) => {
        const u = unitOf(info, ctx), ev = isEV(info), t = tachOf(info), max = speedMax(info, u), major = majorFor(max);
        const root = H(`<div class="dash cluster ${skin === 'cream' ? 'classic' : 'analogue'}"><div class="case"></div></div>`);
        const fuelD = miniFuel(skin, ev ? 'battery' : 'pump');
        const tempD = tempDial(skin);
        const tach = ev
            ? powerDial(skin)
            : dial({ cls: skin + ' tach', min: 0, max: t.max, a0: -130, a1: 130, major: t.step, minor: t.step === 2 ? 4 : 5, label: v => v, zones: [{ from: t.red, to: t.max, cls: 'red' }] });
        // Classic wears the car's name under the tach hub like an old maker's plate, with the scale
        // up top; the open space there is the same on every tach, whatever its numbers
        const badge = skin === 'cream' && (info.label || '').toUpperCase().slice(0, 10);
        if (badge) T(tach.mid, 100, 124, badge, 'badge');
        if (!ev) {
            if (badge) T(tach.mid, 100, 64, t.lab, 'cap sm');
            else {
                T(tach.mid, 100, 64, 'RPM', 'cap');
                T(tach.mid, 100, 127, t.lab.replace(' RPM', ''), 'cap sm');
            }
        }
        S('rect', { x: 88, y: 143, width: 24, height: 20, rx: 4, class: 'gear-win' }, tach.mid);
        const gear = T(tach.mid, 100, 153.5, 'P', 'gear-num');
        const speedo = dial({ cls: skin + ' speedo', min: 0, max, a0: -135, a1: 135, major, minor: major === 10 ? 2 : 4, label: v => v });
        T(speedo.mid, 100, 64, UNIT[u], 'cap');
        let prnd = null;
        if (skin === 'cream') prnd = ['P', 'R', 'N', 'D'].map((g, i) => T(speedo.mid, 79 + i * 14, 126, g, 'prnd'));
        // The odometer drums sit in the open gap at the bottom of the speedo face
        const odo = rollOdo(6, u);
        const speedCup = cup(speedo.svg, 'big');
        speedCup.firstElementChild.append(odo.el);
        const mid = H('<div class="case-mid"></div>');
        mid.append(cup(fuelD.svg, 'small'), cup(tempD.svg, 'small'));
        root.firstElementChild.append(cup(tach.svg, 'big'), mid, speedCup);
        return {
            root, sweep: true,
            update(d, sw) {
                speedo.set(sw ? max : speedOf(d, u));
                tach.set(sw ? (ev ? 1 : t.max) : ev ? evPower(d) : rpmOf(d, t));
                fuelD.set(sw ? 1 : d.f / 100);
                tempD.set(sw ? 140 : (d.on ? clamp(d.t || 60, 60, 140) : 60));
                const g = gearText(d, info);
                set(gear, g);
                if (prnd) {
                    const pos = g === 'P' ? 0 : g === 'R' ? 1 : g === 'N' ? 2 : 3;
                    prnd.forEach((el, i) => flag(el, 'on', i === pos));
                }
                odo.set(d);
                flag(root, 'dark', !d.on);
            },
        };
    };

    const analogue = (info, ctx) => cluster(info, ctx, 'flat');

    // ======================================================================
    //  CLASSIC: chrome and cream Americana in a wood-grain case (backlit amber at night)
    // ======================================================================
    const classic = (info, ctx) => cluster(info, ctx, 'cream');

    // ======================================================================
    //  MINIMAL: one pill
    // ======================================================================
    const minimal = (info, ctx) => {
        const u = unitOf(info, ctx), ev = isEV(info);
        const root = H(`<div class="dash minimal">
            <div class="mn-bars"><span class="fuel">${icon(ev ? 'battery' : 'pump')}<i><b></b></i></span><span class="eng">${icon('engine')}<i><b></b></i></span></div>
            <div class="mn-pill"><i class="mn-gear">P</i><b class="mn-spd">0</b><em>${UNIT[u]}</em></div>
        </div>`);
        const q = s => root.querySelector(s);
        const fuel = q('.fuel'), eng = q('.eng'), fb = fuel.querySelector('b'), eb = eng.querySelector('b');
        const gear = q('.mn-gear'), spd = q('.mn-spd');
        return {
            root,
            update(d) {
                set(spd, speedOf(d, u));
                set(gear, gearText(d, info));
                fb.style.transform = `scaleX(${clamp(d.f / 100, 0, 1)})`;
                eb.style.transform = `scaleX(${clamp(d.e / 100, 0, 1)})`;
                level(fuel, d.f, 25, 12);
                level(eng, d.e, 60, 30);
                flag(root, 'dark', !d.on);
            },
        };
    };

    const cycle = (info, ctx) => {
        const u = unitOf(info, ctx);
        const root = H(`<div class="dash minimal cycle"><div class="mn-pill"><b class="mn-spd">0</b><em>${UNIT[u]}</em></div></div>`);
        const spd = root.querySelector('.mn-spd');
        return { root, update(d) { set(spd, speedOf(d, u)); } };
    };

    // ======================================================================
    //  EXTRAS: small readouts under any road speedometer
    // ======================================================================
    const extras = (info, ctx) => {
        const el = H('<div class="dx"></div>');
        const chips = {};
        const chip = (id, ic, label, withBar) => {
            const c = H(`<span class="dx-c ${id}">${icon(ic)}${label ? `<em>${label}</em>` : ''}<b></b>${withBar ? '<i><s></s></i>' : ''}</span>`);
            el.append(c);
            chips[id] = { el: c, v: c.querySelector('b'), bar: c.querySelector('s') };
        };
        if (info.kind === 'truck') { chip('air', 'air', 'AIR', true); chip('trailer', 'trailer', ''); }
        if (info.kind === 'bike') chip('lean', 'lean', 'LEAN');
        if (info.kind === 'boat') { chip('hdg', 'compass', ''); chip('depth', 'anchor', 'DEPTH'); }
        chip('nos', 'flame', 'NOS', true);
        chip('harness', 'harness', '');
        return {
            el,
            set(d) {
                const c = chips;
                if (c.air) {
                    set(c.air.v, (d.air || 0) + ' psi');
                    c.air.bar.style.transform = `scaleX(${clamp((d.air || 0) / 125, 0, 1)})`;
                    flag(c.air.el, 'bad', d.air < 60);
                }
                if (c.trailer) {
                    flag(c.trailer.el, 'on', d.tr >= 0);
                    set(c.trailer.v, d.tr >= 0 ? d.tr + '%' : '');
                    flag(c.trailer.el, 'bad', d.tr >= 0 && d.tr < 40);
                }
                if (c.lean) set(c.lean.v, Math.abs(Math.round(d.rl || 0)) + '°');
                if (c.hdg) set(c.hdg.v, compass(d.hd || 0) + '  ' + String(d.hd || 0).padStart(3, '0') + '°');
                if (c.depth) set(c.depth.v, d.dp >= 0 ? (ctx.units === 'kmh' ? d.dp.toFixed(1) + ' m' : Math.round(d.dp * FT) + ' ft') : '—');
                flag(c.nos.el, 'on', d.n >= 0);
                c.nos.bar.style.transform = `scaleX(${clamp((d.n || 0) / 100, 0, 1)})`;
                flag(c.nos.el, 'live', d.na);
                flag(c.harness.el, 'on', d.hr > 0);
                set(c.harness.v, d.hr > 0 ? d.hr : '');
                flag(el, 'empty', !el.querySelector('.dx-c.air, .dx-c.lean, .dx-c.hdg, .dx-c.on'));
            },
        };
    };

    // ======================================================================
    //  AIRCRAFT
    // ======================================================================
    const airFlags = (d, info) => ({
        stall: info.kind === 'plane' && (d.agl || 0) > 8 && (d.s || 0) * MS.kt < 45,
        pull: (d.agl || 0) < 150 && (d.vs || 0) < -14,
    });
    const asiScale = info => [[120, 20], [160, 20], [200, 40], [250, 50], [300, 50], [400, 100]].find(([m]) => m >= (info.max || 60) * MS.kt * 1.2) || [400, 100];

    // Warning lights with labels: green ok, red fault, dark off
    const airLamps = info => {
        const heli = info.kind === 'heli';
        const list = [['eng', 'ENG'], ['light', 'LIGHT'], ['fuel', 'FUEL'], heli ? ['rotor', 'ROTOR'] : ['gear', 'GEAR'], ['stall', 'STALL']];
        const el = H(`<div class="al">${list.map(([k, l]) => `<span data-k="${k}"><i></i>${l}</span>`).join('')}</div>`);
        const m = {};
        el.querySelectorAll('span').forEach(s => { m[s.dataset.k] = s; });
        const st = (k, s) => { flag(m[k], 'ok', s === 'ok'); flag(m[k], 'bad', s === 'bad' || s === 'blink'); flag(m[k], 'blink', s === 'blink'); };
        return {
            el,
            set(d) {
                st('eng', !d.on ? '' : d.e < 40 ? 'bad' : 'ok');
                st('light', d.li > 0 ? 'ok' : '');
                st('fuel', d.f < 15 ? 'bad' : 'ok');
                if (heli) st('rotor', (d.rot ?? 100) < 50 ? 'bad' : 'ok');
                else st('gear', d.gd === 0 ? 'ok' : d.gd === 1 || d.gd === 2 ? 'blink' : '');
                const f = airFlags(d, info);
                st('stall', f.stall || f.pull ? 'blink' : '');
            },
        };
    };

    // Attitude indicator: the ball rolls and pitches behind a fixed aircraft symbol
    const attitude = cls => {
        const svg = S('svg', { viewBox: '0 0 200 200', class: 'dial inst att ' + cls });
        S('circle', { cx: 100, cy: 100, r: 99, class: 'bezel' }, svg);
        const clipId = 'bh-att-' + (++uid);
        S('circle', { cx: 100, cy: 100, r: 91 }, S('clipPath', { id: clipId }, S('defs', {}, svg)));
        const ball = S('g', { class: 'ball' }, S('g', { 'clip-path': `url(#${clipId})` }, svg));
        S('rect', { x: -100, y: -200, width: 400, height: 300, class: 'sky' }, ball);
        S('rect', { x: -100, y: 100, width: 400, height: 300, class: 'gnd' }, ball);
        S('line', { x1: -100, y1: 100, x2: 300, y2: 100, class: 'hz' }, ball);
        for (let p = -30; p <= 30; p += 5) {
            if (!p) continue;
            const y = 100 - p * 2, w = p % 10 === 0 ? 24 : 10;
            S('line', { x1: 100 - w, y1: y, x2: 100 + w, y2: y, class: 'pl' }, ball);
            if (p % 10 === 0 && Math.abs(p) <= 20) {
                T(ball, 100 - w - 9, y, String(Math.abs(p)), 'pn');
                T(ball, 100 + w + 9, y, String(Math.abs(p)), 'pn');
            }
        }
        ball.style.transformOrigin = '100px 100px';
        for (const a of [-60, -45, -30, -20, -10, 10, 20, 30, 45, 60]) {
            const [x0, y0] = pt(100, 100, 90, a), [x1, y1] = pt(100, 100, a % 30 === 0 ? 79 : 84, a);
            S('line', { x1: x0, y1: y0, x2: x1, y2: y1, class: 'bank' }, svg);
        }
        S('path', { d: 'M100 10l-6 11h12z', class: 'idx' }, svg);
        S('path', { d: 'M52 102H82L90 110L100 100L110 110L118 102H148', class: 'sym' }, svg);
        S('circle', { cx: 100, cy: 100, r: 3, class: 'sym-dot' }, svg);
        S('circle', { cx: 100, cy: 100, r: 91, class: 'glare' }, svg);
        return {
            svg,
            set(d) { ball.style.transform = `rotate(${-(d.rl || 0)}deg) translateY(${clamp(d.p || 0, -40, 40) * 2}px)`; },
        };
    };

    // Heading indicator: the card turns under a fixed aircraft
    const headingDial = cls => {
        const svg = S('svg', { viewBox: '0 0 200 200', class: 'dial inst compass ' + cls });
        S('circle', { cx: 100, cy: 100, r: 99, class: 'bezel' }, svg);
        S('circle', { cx: 100, cy: 100, r: 91, class: 'face' }, svg);
        const card = S('g', { class: 'card' }, svg);
        for (let a = 0; a < 360; a += 5) {
            const major = a % 10 === 0;
            const [x0, y0] = pt(100, 100, 88, a), [x1, y1] = pt(100, 100, major ? 78 : 83, a);
            S('line', { x1: x0, y1: y0, x2: x1, y2: y1, class: major ? 'tk mj' : 'tk' }, card);
            if (a % 30 === 0) {
                const [lx, ly] = pt(100, 100, 66, a);
                const l = T(card, lx, ly, { 0: 'N', 90: 'E', 180: 'S', 270: 'W' }[a] || String(a / 10), a % 90 === 0 ? 'lbl card-l' : 'lbl sm');
                l.setAttribute('transform', `rotate(${a} ${lx.toFixed(2)} ${ly.toFixed(2)})`);
            }
        }
        card.style.transformOrigin = '100px 100px';
        useIcon(svg, 'plane', 100, 100, 56, 'hi-plane');
        S('path', { d: 'M100 8l-6 11h12z', class: 'idx' }, svg);
        S('circle', { cx: 100, cy: 100, r: 91, class: 'glare' }, svg);
        let last = null;
        return {
            svg,
            set(hd) {
                if (hd === last) return;
                last = hd;
                card.style.transform = `rotate(${-hd}deg)`;
            },
        };
    };

    const airAnalogue = info => {
        const root = H('<div class="dash air-an"><div class="aa-row"></div><div class="aa-foot"></div></div>');
        const hdg = headingDial('flat');
        const att = attitude('flat');
        const alt = dial({ cls: 'flat inst', min: 0, max: 10, a0: 0, a1: 360, major: 1, minor: 5, label: v => (v < 10 ? v : null),
            needles: [{ len: 54, tail: 10, w: 4.5, cls: 'short' }, { len: 84, tail: 14, w: 2.4, cls: 'long' }] });
        T(alt.mid, 100, 70, 'ALT', 'cap');
        const altTxt = T(alt.mid, 100, 136, '0', 'cap mono');
        const [maxKt, step] = asiScale(info);
        const asi = dial({ cls: 'flat inst', min: 0, max: maxKt, a0: 0, a1: 330, major: step, minor: 5, label: v => (v < maxKt ? v : null),
            zones: [{ from: maxKt * 0.2, to: maxKt * 0.7, cls: 'eco', r: 85 }, { from: maxKt * 0.88, to: maxKt, cls: 'red', r: 85 }] });
        T(asi.mid, 100, 72, 'AIR SPD', 'cap sm');
        T(asi.mid, 100, 134, 'KNOTS', 'cap sm');
        root.firstElementChild.append(hdg.svg, att.svg, alt.svg, asi.svg);
        const fuelD = miniFuel('flat', 'pump');
        const lamps = airLamps(info);
        root.lastElementChild.append(fuelD.svg, lamps.el);
        return {
            root, sweep: true,
            update(d, sw) {
                hdg.set(d.hd || 0);
                att.set(d);
                const ft = (d.alt || 0) * FT;
                alt.turn(0, (((ft % 10000) + 10000) % 10000) / 10000 * 360);
                alt.turn(1, (((ft % 1000) + 1000) % 1000) / 1000 * 360);
                set(altTxt, fmt(ft));
                asi.set(sw ? maxKt : (d.s || 0) * MS.kt);
                fuelD.set(sw ? 1 : d.f / 100);
                lamps.set(d);
                flag(root, 'dark', !d.on);
            },
        };
    };

    const airDigital = info => {
        const root = H('<div class="dash air-dg"><div class="dg-grid"></div></div>');
        const grid = root.firstElementChild;
        const tile = (label, n, unit) => {
            const el = H(`<div class="dg"><span class="dg-l">${label}</span><span class="dg-v"></span><em>${unit}</em></div>`);
            const sg = seg7(n, 'dg-seg');
            el.querySelector('.dg-v').append(sg.svg);
            grid.append(el);
            return { el, sg };
        };
        const pitch = tile('PITCH', 3, '°'), fuel = tile('FUEL', 3, '%');
        const roll = tile('ROLL', 3, '°'), alt = tile('ALT', 5, 'FT');
        const head = tile('HEAD', 3, '° N'), ias = tile('AIR SPD', 3, 'KT');
        const headU = head.el.querySelector('em');
        const lamps = airLamps(info);
        root.append(lamps.el);
        const signed = v => {
            v = Math.round(v);
            return (v < 0 ? '-' : ' ') + String(Math.min(99, Math.abs(v))).padStart(2, '0');
        };
        return {
            root,
            update(d) {
                pitch.sg.set(signed(d.p || 0));
                roll.sg.set(signed(d.rl || 0));
                fuel.sg.set(Math.round(d.f));
                alt.sg.set(Math.max(0, Math.min(99999, Math.round((d.alt || 0) * FT))));
                head.sg.set(String(d.hd || 0).padStart(3, '0'));
                set(headU, '° ' + compass(d.hd || 0));
                ias.sg.set(Math.min(999, Math.round((d.s || 0) * MS.kt)));
                flag(fuel.el, 'bad', d.f < 15);
                lamps.set(d);
                flag(root, 'dark', !d.on);
            },
        };
    };

    // Primary flight display
    const airDisplay = info => {
        const heli = info.kind === 'heli';
        const root = H(`<div class="dash air-pfd">
            <div class="ai-hdg"><b>000°</b><span>N</span></div>
            <div class="ai-body">
                <div class="ai-tape"><b>0</b><span>KT</span></div>
                <div class="ai-att"><div class="ai-horizon"><div class="ai-sky"></div><div class="ai-gnd"></div><div class="ai-ladder"></div></div>
                    <svg class="ai-plane" viewBox="0 0 120 40"><path d="M10 20H44L52 28L60 20L68 28L76 20H110"/><circle cx="60" cy="20" r="2.5"/></svg>
                    <div class="ai-flags"><i class="stall">STALL</i><i class="pull">PULL UP</i></div>
                </div>
                <div class="ai-tape alt"><b>0</b><span>FT</span><em class="ai-vs">0</em></div>
            </div>
            <div class="ai-foot">
                <span class="ai-chip gear">${icon(heli ? 'rotor' : 'lgear')}<b>—</b></span>
                <span class="ai-chip"><em>AGL</em><b class="agl">0</b></span>
                <span class="ai-chip fuel">${icon('pump')}<b>0%</b></span>
            </div>
        </div>`);
        const q = s => root.querySelector(s);
        const ladder = q('.ai-ladder');
        for (let p = -40; p <= 40; p += 10) {
            if (p === 0) continue;
            ladder.append(H(`<i style="top:calc(50% - ${p * 0.25}rem)"><span>${Math.abs(p)}</span></i>`));
        }
        const hz = q('.ai-horizon'), hdg = q('.ai-hdg b'), hdgC = q('.ai-hdg span');
        const ias = q('.ai-tape b'), alt = q('.ai-tape.alt b'), vs = q('.ai-vs');
        const gearChip = q('.ai-chip.gear'), gearTxt = gearChip.querySelector('b'), agl = q('.agl');
        const fuelChip = q('.ai-chip.fuel'), fuelTxt = fuelChip.querySelector('b');
        const stall = q('.stall'), pull = q('.pull');
        let last = '';
        return {
            root,
            update(d) {
                const k = `${d.rl}|${d.p}`;
                if (k !== last) {
                    last = k;
                    hz.style.transform = `rotate(${-(d.rl || 0)}deg) translateY(${clamp(d.p || 0, -40, 40) * 0.25}rem)`;
                }
                set(hdg, String(d.hd || 0).padStart(3, '0') + '°');
                set(hdgC, compass(d.hd || 0));
                set(ias, Math.round((d.s || 0) * MS.kt));
                set(alt, fmt((d.alt || 0) * FT));
                const fpm = Math.round((d.vs || 0) * 196.85 / 50) * 50;
                set(vs, (fpm > 0 ? '▲ ' : fpm < 0 ? '▼ ' : '') + fmt(Math.abs(fpm)));
                set(agl, fmt((d.agl || 0) * FT));
                if (heli) {
                    set(gearTxt, (d.rot ?? 100) + '%');
                    flag(gearChip, 'warn', d.rot < 50);
                } else {
                    const g = d.gd;
                    set(gearTxt, g === 0 ? 'DOWN' : g === 3 ? 'UP' : g === 1 || g === 2 ? 'TRANSIT' : '—');
                    flag(gearChip, 'warn', g === 1 || g === 2);
                }
                set(fuelTxt, Math.round(d.f) + '%');
                flag(fuelChip, 'warn', d.f < 15);
                const f = airFlags(d, info);
                flag(stall, 'on', f.stall);
                flag(pull, 'on', f.pull);
                flag(root, 'dark', !d.on);
            },
        };
    };

    // ======================================================================
    //  STREET: one round rev dial with the speed in its middle, a red needle, the gear under it
    //  and a small fuel gauge tucked in at its lower left (the Street theme's speedometer)
    // ======================================================================
    const street = (info, ctx) => {
        const u = unitOf(info, ctx), ev = isEV(info), t = tachOf(info);
        const A0 = -140, A1 = 130;
        const maxV = ev ? 100 : t.max;
        const ang = v => A0 + clamp(v / maxV, 0, 1) * (A1 - A0);
        const root = H('<div class="dash street"><svg class="sr-dial" viewBox="0 0 200 200"></svg><svg class="sr-fuel" viewBox="0 0 60 60"></svg></div>');
        const svg = root.firstElementChild;
        S('circle', { cx: 100, cy: 100, r: 96, class: 'sr-disc' }, svg);
        S('circle', { cx: 100, cy: 100, r: 96, class: 'sr-rim' }, svg);
        // Red band from the redline to the top of the scale (EVs: the last 15% of power)
        const redFrom = ev ? 85 : t.red;
        S('path', { d: arc(100, 100, 89, ang(redFrom), A1), class: 'sr-red' }, svg);
        const step = ev ? 25 : t.step;
        const minor = 4;
        for (let i = 0; i <= Math.round(maxV / step) * minor; i++) {
            const v = i * step / minor;
            if (v > maxV + 1e-6) break;
            const major = i % minor === 0;
            const a = ang(v);
            const [x0, y0] = pt(100, 100, 92, a);
            const [x1, y1] = pt(100, 100, major ? 83 : 87.5, a);
            S('line', { x1: x0.toFixed(2), y1: y0.toFixed(2), x2: x1.toFixed(2), y2: y1.toFixed(2), class: major ? 'sr-tk mj' : 'sr-tk' + (v >= redFrom ? ' rd' : '') }, svg);
            if (major && v > 0) T(svg, ...pt(100, 100, 72, a), ev ? v : Math.round(v), 'sr-lbl');
        }
        S('circle', { cx: 100, cy: 100, r: 50, class: 'sr-in' }, svg);
        const needle = S('g', { class: 'sr-needle' }, svg);
        S('path', { d: 'M100 9L102 52L98 52Z', class: 'sr-nd' }, needle);
        T(svg, 100, 80, UNIT[u].toLowerCase(), 'sr-unit');
        const spd = T(svg, 100, 106, '0', 'sr-spd');
        S('circle', { cx: 100, cy: 168, r: 10.5, class: 'sr-gear-bg' }, svg);
        const gear = T(svg, 100, 168.5, 'P', 'sr-gear');
        // Warning lamps along the bottom, inside the rim
        const lamp = (id, x, y) => S('use', { href: '#i-' + id, x: x - 6, y: y - 6, width: 12, height: 12, class: 'sr-lamp' }, svg);
        const lamps = { eng: lamp('warn', 72, 182), li: lamp('lo', 88, 189), cr: lamp('cruise', 112, 189), hb: lamp('park', 128, 182) };
        // Fuel (or battery) gauge
        const fs = root.lastElementChild;
        S('circle', { cx: 30, cy: 30, r: 28, class: 'sr-disc' }, fs);
        S('circle', { cx: 30, cy: 30, r: 28, class: 'sr-rim' }, fs);
        const fuel = arcBar(fs, 30, 30, 22, -130, 130, 'sr-fa');
        S('use', { href: '#i-' + (ev ? 'battery' : 'pump'), x: 23, y: 18, width: 14, height: 14, class: 'sr-fic' }, fs);
        const fpct = T(fs, 30, 42, '0%', 'sr-fpct');
        let lastA = null;
        return {
            root, sweep: true,
            update(d, sw) {
                set(spd, speedOf(d, u));
                flag(spd, 'big', speedOf(d, u) >= 100);
                const v = sw ? maxV : ev ? (d.pw || 0) : rpmOf(d, t);
                const a = ang(v).toFixed(1);
                if (a !== lastA) { lastA = a; needle.style.transform = `rotate(${a}deg)`; }
                flag(root, 'hot', v >= redFrom);
                const g = gearText(d, info);
                set(gear, g);
                flag(root, 'rev', g === 'R');
                const f = sw ? 100 : clamp(d.f || 0, 0, 100);
                fuel.set(f / 100);
                set(fpct, Math.round(f) + '%');
                level(fs, d.f, 25, 12);
                flag(lamps.eng, 'on', d.e < 40);
                flag(lamps.eng, 'bad', d.e < 40);
                flag(lamps.li, 'on', d.li > 0);
                flag(lamps.cr, 'on', !!d.cr);
                flag(lamps.hb, 'on', !!d.hb);
                flag(root, 'dark', !d.on);
            },
        };
    };

    // ======================================================================
    //  RACE: a racing-game rev dial. A glowing arc follows the needle round the scale, the red zone
    //  is hatched and lights up at the redline, the speed sits big in the middle with the gear under
    //  it, warning lamps ride a band at the bottom with the nitrous bar, and a small fuel gauge sits
    //  at its lower left. The needle shakes on the rev limiter and at the car's top speed, harder
    //  when both, and the gear pops on every shift.
    // ======================================================================
    const race = (info, ctx) => {
        const u = unitOf(info, ctx), ev = isEV(info), t = tachOf(info);
        const A0 = -135, A1 = 135;
        const maxV = ev ? 100 : t.max;
        const redFrom = ev ? 85 : t.red;
        const ang = v => A0 + clamp(v / maxV, 0, 1) * (A1 - A0);
        const id = 'rc' + (++uid);
        const root = H('<div class="dash race"><svg class="rc-dial" viewBox="0 0 200 200"></svg><svg class="sr-fuel rc-fuel" viewBox="0 0 60 60"></svg></div>');
        const svg = root.firstElementChild;
        const defs = S('defs', {}, svg);
        const face = S('radialGradient', { id: id + 'f', cx: '50%', cy: '42%', r: '62%' }, defs);
        S('stop', { offset: '0%', 'stop-color': '#23252b', 'stop-opacity': '.92' }, face);
        S('stop', { offset: '100%', 'stop-color': '#07080a', 'stop-opacity': '.9' }, face);
        const hatch = S('pattern', { id: id + 'h', width: 3, height: 3, patternUnits: 'userSpaceOnUse', patternTransform: 'rotate(40)' }, defs);
        S('rect', { width: 1.4, height: 3, fill: '#ff3044' }, hatch);

        S('circle', { cx: 100, cy: 100, r: 97, fill: `url(#${id}f)`, class: 'rc-disc' }, svg);
        S('circle', { cx: 100, cy: 100, r: 97, class: 'rc-rim' }, svg);
        // the glow arc that follows the needle (the white sweep in racing games)
        const sweep = arcBar(svg, 100, 100, 93, A0, A1, 'rc-sw');
        // hatched red zone, brighter on the limiter
        S('path', { d: arc(100, 100, 85, ang(redFrom), A1), class: 'rc-red', stroke: `url(#${id}h)` }, svg);
        S('path', { d: arc(100, 100, 89.5, ang(redFrom), A1), class: 'rc-redline' }, svg);
        const step = ev ? 25 : t.step;
        const minor = 5;
        for (let i = 0; i <= Math.round(maxV / step) * minor; i++) {
            const v = i * step / minor;
            if (v > maxV + 1e-6) break;
            const major = i % minor === 0;
            const a = ang(v);
            const [x0, y0] = pt(100, 100, 89, a);
            const [x1, y1] = pt(100, 100, major ? 79 : 84.5, a);
            S('line', { x1: x0.toFixed(2), y1: y0.toFixed(2), x2: x1.toFixed(2), y2: y1.toFixed(2), class: 'rc-tk' + (major ? ' mj' : '') + (v >= redFrom ? ' rd' : '') }, svg);
            if (major) T(svg, ...pt(100, 100, 67, a), ev ? v : Math.round(v), 'rc-lbl' + (v >= redFrom ? ' rd' : ''));
        }
        T(svg, 100, 146, ev ? 'kW %' : t.lab, 'rc-tl');
        // the middle: speed, unit, gear
        S('circle', { cx: 100, cy: 100, r: 47, class: 'rc-in' }, svg);
        T(svg, 100, 80, UNIT[u].toLowerCase(), 'rc-unit');
        const spd = T(svg, 100, 103, '0', 'rc-spd');
        const gearG = S('g', { class: 'rc-gear' }, svg);
        S('circle', { cx: 100, cy: 130, r: 9.5, class: 'rc-gear-bg' }, gearG);
        const gear = T(gearG, 100, 130.5, 'P', 'rc-gear-t');
        // the needle: turned by its value (outer), shaken by CSS (inner)
        const needle = S('g', { class: 'rc-needle' }, svg);
        const shake = S('g', { class: 'rc-shake' }, needle);
        S('path', { d: 'M100 8L102.4 50L97.6 50Z', class: 'rc-nd' }, shake);
        S('path', { d: 'M100 8L100.7 50L99.3 50Z', class: 'rc-nd-hi' }, shake);
        // the lamp band along the bottom, and the nitrous bar under it
        S('path', { d: arc(100, 100, 89, 152, 208), class: 'rc-band' }, svg);
        const lamp = (ic, a) => { const [x, y] = pt(100, 100, 88.5, a); return S('use', { href: '#i-' + ic, x: (x - 5.5).toFixed(2), y: (y - 5.5).toFixed(2), width: 11, height: 11, class: 'rc-lamp' }, svg); };
        const lamps = { eng: lamp('warn', 157), li: lamp('lo', 171), sb: lamp('belt', 185), hb: lamp('park', 199) };
        S('rect', { x: 84, y: 194.5, width: 32, height: 2.6, rx: 1.3, class: 'rc-nos-t' }, svg);
        const nos = S('rect', { x: 84, y: 194.5, width: 0, height: 2.6, rx: 1.3, class: 'rc-nos' }, svg);
        // fuel (or battery), the Street dial's little gauge
        const fs = root.lastElementChild;
        S('circle', { cx: 30, cy: 30, r: 28, class: 'sr-disc' }, fs);
        S('circle', { cx: 30, cy: 30, r: 28, class: 'sr-rim' }, fs);
        const fuel = arcBar(fs, 30, 30, 22, -130, 130, 'sr-fa');
        S('use', { href: '#i-' + (ev ? 'battery' : 'pump'), x: 23, y: 18, width: 14, height: 14, class: 'sr-fic' }, fs);
        const fpct = T(fs, 30, 42, '0%', 'sr-fpct');

        let lastA = null, lastGear = null, lastNos = null;
        const topMs = (info.max || 45);
        return {
            root, sweep: true,
            update(d, sw) {
                const kmh = speedOf(d, u);
                set(spd, kmh);
                flag(spd, 'big', kmh >= 100);
                const v = sw ? maxV : ev ? (d.pw || 0) : rpmOf(d, t);
                const a = ang(v).toFixed(1);
                if (a !== lastA) { lastA = a; needle.style.transform = `rotate(${a}deg)`; }
                sweep.set(clamp(v / maxV, 0, 1));
                // on the limiter / flat out at the car's top speed: the needle shakes
                const limiter = !sw && d.on && v >= redFrom - (ev ? 3 : t.step * 0.1);
                const flatOut = !sw && (d.s || 0) >= topMs * 0.95 && (d.s || 0) > 8;
                flag(root, 'hot', limiter);
                flag(root, 'shake', limiter || flatOut);
                flag(root, 'hard', limiter && flatOut);
                const g = gearText(d, info);
                if (g !== lastGear) {
                    // the gear pops on a shift (not on the first draw)
                    if (lastGear !== null) { gearG.classList.remove('pop'); void gearG.getBBox(); gearG.classList.add('pop'); }
                    lastGear = g;
                    set(gear, g);
                }
                flag(root, 'rev', g === 'R');
                const n = typeof d.n === 'number' ? clamp(d.n, 0, 100) : 0;
                if (n !== lastNos) { lastNos = n; nos.setAttribute('width', (32 * n / 100).toFixed(2)); }
                flag(root, 'nos', typeof d.n === 'number' && d.n > 0);
                flag(root, 'nosOn', !!d.na);
                const f = sw ? 100 : clamp(d.f || 0, 0, 100);
                fuel.set(f / 100);
                set(fpct, Math.round(f) + '%');
                level(fs, d.f, 25, 12);
                flag(lamps.eng, 'on', d.e < 40);
                flag(lamps.eng, 'bad', d.e < 40);
                flag(lamps.li, 'on', d.li > 0);
                flag(lamps.sb, 'on', d.sb === false);
                flag(lamps.sb, 'bad', d.sb === false && (d.s || 0) > 4);
                flag(lamps.hb, 'on', !!d.hb);
                flag(root, 'dark', !d.on);
            },
        };
    };

    // ======================================================================
    const ROAD = { pro, modern, bold, digital, analogue, classic, minimal, street, race };
    const AIR = { analogue: airAnalogue, digital: airDigital, display: airDisplay };

    let cur = null;
    let ex = null;
    let lastOn = null;

    return {
        ROAD: Object.keys(ROAD),
        AIR: Object.keys(AIR),
        // info: { kind, auto, max, gears, label }   ctx: { units, roadStyle, airStyle }
        // Returns the style it used, or null
        show(host, info, ctx) {
            host.textContent = '';
            cur = null;
            ex = null;
            lastOn = null;
            if (!info || !info.kind) return null;
            const air = info.kind === 'plane' || info.kind === 'heli';
            let style, build;
            if (air) {
                style = AIR[ctx.airStyle] ? ctx.airStyle : AIR[info.auto] ? info.auto : 'analogue';
                build = AIR[style];
            } else if (info.kind === 'cycle') {
                style = 'minimal';
                build = cycle;
            } else {
                style = ROAD[ctx.roadStyle] ? ctx.roadStyle : ROAD[info.auto] ? info.auto : 'pro';
                build = ROAD[style];
            }
            cur = build(info, ctx);
            const wrap = H(`<div class="dash-wrap s-${style}"></div>`);
            wrap.append(cur.root);
            if (!air && info.kind !== 'cycle') {
                ex = extras(info, ctx);
                wrap.append(ex.el);
            }
            host.append(wrap);
            return style;
        },
        update(d) {
            if (!cur) return;
            const now = performance.now();
            // Real clusters sweep their needles when the engine starts
            if (cur.sweep && lastOn === false && d.on) cur.sweepUntil = now + 750;
            lastOn = !!d.on;
            cur.update(d, now < (cur.sweepUntil || 0));
            if (ex) ex.set(d);
        },
    };
})();
