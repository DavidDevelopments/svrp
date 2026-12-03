// ==================== BUCKY FUEL - JERRY CAN OVERLAY ==================== //
// Non-interactive 2D overlay (no NUI focus) on the right side of the screen for the jerry
// can: filling it at a pump, and pouring it into a vehicle. Lua sends the start message,
// the animation runs on its own clock for `duration` ms, and `canFillEnd` reports how it ended.
//   canFill    { current, capacity, needed, price, duration, brand }             pump -> can
//   canPour    { canFuel, capacity, vehFuel, litres, duration, vehicle, plate }  can -> vehicle
//   canFillEnd { ok, litres, total, left, cancelled, label, message }

(() => {
    const host = document.createElement('div');
    host.id = 'bf-can';
    host.style.cssText = 'position:fixed;inset:0;pointer-events:none;z-index:200;display:none';
    document.body.appendChild(host);
    const root = host.attachShadow({ mode: 'open' });

    const CSS = `
    :host{--enamel:#9e1f1a;--enamel-dk:#6e1411;--cream:#efe5cc;--cream-dk:#d8cba9;--amber:#ffb627;--amber-dk:#d97706}
    *{box-sizing:border-box;margin:0;padding:0}
    .wrap{position:absolute;right:44px;top:50%;transform:translateY(-50%);display:none}
    .wrap.show{display:block}
    .card{width:300px;display:flex;flex-direction:column;align-items:center;font-family:'Oswald','Inter',sans-serif;
        animation:cardIn .45s cubic-bezier(.22,1,.36,1);filter:drop-shadow(0 26px 40px rgba(0,0,0,.6))}
    .wrap.out .card{animation:cardOut .3s ease-in forwards}
    @keyframes cardIn{from{opacity:0;transform:translateX(70px)}}
    @keyframes cardOut{to{opacity:0;transform:translateX(70px)}}

    .body{width:100%;border-radius:18px 18px 10px 10px;padding:12px 14px 14px;display:flex;flex-direction:column;gap:10px;
        background:linear-gradient(90deg,var(--enamel-dk) 0%,var(--enamel) 14%,#b8261f 50%,var(--enamel) 86%,var(--enamel-dk) 100%);
        border:3px solid #c7c7c7;box-shadow:inset 0 2px 0 rgba(255,255,255,.25),inset 0 -3px 0 rgba(0,0,0,.25)}
    .plate{display:flex;align-items:center;justify-content:center;gap:8px;padding:5px 12px;border-radius:6px;
        background:linear-gradient(180deg,#f4f4f4,#9a9a9a);box-shadow:inset 0 1px 0 #fff,0 1px 2px rgba(0,0,0,.4)}
    .plate span{font-family:'Bebas Neue',sans-serif;font-size:17px;letter-spacing:.14em;color:#2b2b2b;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
    .plate i{width:8px;height:8px;border-radius:50%;background:#3a3a3a;flex-shrink:0}
    .card.run .plate i{background:#22c55e;box-shadow:0 0 8px #22c55e;animation:blink 1s steps(2) infinite}
    @keyframes blink{50%{opacity:.35}}

    .scene{position:relative;border-radius:12px;border:3px solid #bdbdbd;overflow:hidden;
        background:radial-gradient(circle at 50% 70%,#2a2118 0%,#141210 60%,#0b0a09 100%);box-shadow:inset 0 3px 10px rgba(0,0,0,.7)}
    .scene svg{display:block;width:100%;height:auto}
    .stamp{position:absolute;left:50%;top:50%;transform:translate(-50%,-50%) rotate(-8deg) scale(.6);opacity:0;
        font-family:'Bebas Neue',sans-serif;font-size:34px;letter-spacing:.12em;padding:2px 14px;border-radius:6px;border:3px solid;white-space:nowrap;
        transition:opacity .25s,transform .35s cubic-bezier(.3,1.6,.5,1)}
    .card.ok .stamp{color:#4ade80;border-color:#4ade80;background:rgba(6,40,20,.8);opacity:1;transform:translate(-50%,-50%) rotate(-8deg) scale(1)}
    .card.fail .stamp{color:#f87171;border-color:#f87171;background:rgba(50,8,8,.8);opacity:1;transform:translate(-50%,-50%) rotate(-8deg) scale(1)}

    /* flowing fuel */
    .stream{stroke-dasharray:7 5;animation:flow .35s linear infinite}
    @keyframes flow{to{stroke-dashoffset:-12}}
    .wave-x{animation:wave 1.6s linear infinite}
    .wave-x.back{animation-duration:2.4s;animation-direction:reverse}
    @keyframes wave{to{transform:translateX(-40px)}}
    .liq{transition:transform .12s linear}
    .bub{animation:bub 1.6s ease-in infinite;opacity:0}
    @keyframes bub{0%{opacity:0;transform:translateY(0)}15%{opacity:.8}100%{opacity:0;transform:translateY(-46px)}}
    .drop{animation:drop .6s ease-out infinite;opacity:0}
    @keyframes drop{0%{opacity:.9;transform:translate(0,0)}100%{opacity:0;transform:translate(var(--dx),-8px)}}
    .card:not(.run) .pouring,.card.tipping .pouring{display:none}
    .card:not(.run) .bub,.card:not(.run) .wave-x{animation-play-state:paused}
    .nozzle{transition:transform .5s cubic-bezier(.3,1.4,.5,1)}
    .card:not(.run) .nozzle{transform:translate(18px,-14px) rotate(8deg)}

    .readout{display:grid;grid-template-columns:1fr 1fr;gap:8px}
    .ro{background:var(--cream);border-radius:9px;padding:6px 10px 5px;border:3px solid #bdbdbd;box-shadow:inset 0 3px 8px rgba(0,0,0,.22)}
    .ro label{display:block;font-family:'Bebas Neue',sans-serif;font-size:12px;letter-spacing:.2em;color:#6a5236}
    .ro .v{display:flex;align-items:baseline;gap:4px}
    .ro b{font-family:'Oswald',sans-serif;font-weight:600;font-size:26px;line-height:1.05;color:#1b1b1b;font-variant-numeric:tabular-nums}
    .ro small{font-family:'Bebas Neue',sans-serif;font-size:14px;letter-spacing:.06em;color:#6a5236}

    .bar{position:relative;height:26px;border-radius:13px;background:#141414;border:3px solid #bdbdbd;box-shadow:inset 0 3px 6px rgba(0,0,0,.7);overflow:hidden}
    .bar i{position:absolute;left:0;top:0;bottom:0;width:0;border-radius:10px;
        background:repeating-linear-gradient(-45deg,var(--amber) 0 10px,var(--amber-dk) 10px 20px);background-size:28px 28px;
        box-shadow:0 0 12px rgba(255,182,39,.55);animation:stripes .6s linear infinite}
    @keyframes stripes{to{background-position:28px 0}}
    .card:not(.run) .bar i{animation:none}
    .card.ok .bar i{background:linear-gradient(180deg,#4ade80,#16a34a);box-shadow:0 0 12px rgba(74,222,128,.5)}
    .card.fail .bar i{background:linear-gradient(180deg,#f87171,#b91c1c);box-shadow:none}
    .bar span{position:absolute;inset:0;display:flex;align-items:center;justify-content:center;
        font-family:'Bebas Neue',sans-serif;font-size:15px;letter-spacing:.18em;color:#fff;text-shadow:0 1px 2px #000}

    .hint{display:flex;align-items:center;justify-content:center;gap:8px;font-family:'Bebas Neue',sans-serif;font-size:14px;
        letter-spacing:.14em;color:#ffe3a3;background:rgba(0,0,0,.25);border-radius:6px;padding:4px}
    .hint kbd{font-family:'Oswald',sans-serif;font-weight:600;font-size:12px;color:#2b2b2b;min-width:22px;padding:1px 6px;border-radius:4px;
        background:linear-gradient(180deg,#fff,#c9c9c9);box-shadow:0 2px 0 #6d6d6d}
    .base{width:90%;height:12px;border-radius:0 0 8px 8px;background:linear-gradient(180deg,#5a5a5a,#2a2a2a)}
    `;

    root.innerHTML = `<style>${CSS}</style><div class="wrap" id="wrap"></div>`;
    const wrap = root.getElementById('wrap');
    const $ = s => root.querySelector(s);

    // Jerry can outline (can coordinates; interior is x 58..192, y 108..232)
    const CAN_BODY = 'M64 100 H186 Q200 100 200 114 V226 Q200 240 186 240 H64 Q50 240 50 226 V114 Q50 100 64 100Z';
    // Fuel surface: a wavy top edge with the liquid body `depth` units below it
    const waveD = (amp, depth = 140) => {
        let d = 'M0 0';
        for (let x = 0; x < 280; x += 20) d += ` q10 ${-amp} 20 0`;
        return d + ` V${depth} H0Z`;
    };
    const esc = s => String(s ?? '').replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
    const money = n => '$' + Math.ceil(n).toLocaleString('en-US');
    const easeOut = k => 1 - Math.pow(1 - k, 3);

    // ==================== FILL: pump nozzle -> upright can ==================== //
    // Liquid inside the can spans y = LIQ_BOTTOM (empty) .. LIQ_BOTTOM - LIQ_H (full)
    const LIQ_BOTTOM = 232, LIQ_H = 124;

    function ticks(cap) {
        let out = '';
        const step = cap / 5;
        for (let i = 1; i < 5; i++) {
            const y = LIQ_BOTTOM - (i / 5) * LIQ_H;
            out += `<line x1="180" x2="192" y1="${y}" y2="${y}" stroke="rgba(255,255,255,.35)" stroke-width="1.5"/>
                    <text x="176" y="${y + 3.5}" text-anchor="end" font-family="Oswald" font-size="9" fill="rgba(255,255,255,.45)">${Math.round(step * i)}L</text>`;
        }
        return out;
    }

    function fillSvg(cap) {
        const bubbles = [[80, 0], [104, .5], [130, 1.1], [152, .3], [118, .8]]
            .map(([x, delay]) => `<circle class="bub" cx="${x}" cy="226" r="${2 + (x % 3)}" fill="rgba(255,240,200,.55)" style="animation-delay:${delay}s"/>`).join('');
        return `
        <svg viewBox="0 0 260 250" xmlns="http://www.w3.org/2000/svg">
            <defs>
                <linearGradient id="cf-red" x1="0" x2="1">
                    <stop offset="0" stop-color="#7a1712"/><stop offset=".35" stop-color="#c62d24"/><stop offset=".7" stop-color="#a8231c"/><stop offset="1" stop-color="#6e1411"/>
                </linearGradient>
                <linearGradient id="cf-fuel" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="0" stop-color="#ffd35a"/><stop offset=".4" stop-color="#f5a623"/><stop offset="1" stop-color="#b8650c"/>
                </linearGradient>
                <linearGradient id="cf-chrome" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="0" stop-color="#fafafa"/><stop offset="1" stop-color="#8a8a8a"/>
                </linearGradient>
                <clipPath id="cf-inside"><rect x="58" y="108" width="134" height="124" rx="8"/></clipPath>
                <mask id="cf-holes">
                    <rect x="100" y="60" width="100" height="50" fill="#fff"/>
                    <rect x="120" y="81" width="14" height="14" rx="4" fill="#000"/>
                    <rect x="146" y="81" width="14" height="14" rx="4" fill="#000"/>
                    <rect x="172" y="81" width="14" height="14" rx="4" fill="#000"/>
                </mask>
            </defs>

            <!-- floor shadow -->
            <ellipse cx="125" cy="243" rx="86" ry="6" fill="rgba(0,0,0,.55)"/>

            <!-- handle + spout (behind the body top edge) -->
            <rect x="112" y="74" width="80" height="30" rx="9" fill="url(#cf-red)" mask="url(#cf-holes)" stroke="#5a100d" stroke-width="2"/>
            <path d="M58 106 L70 68 L94 74 L86 106 Z" fill="url(#cf-red)" stroke="#5a100d" stroke-width="2"/>
            <rect x="68" y="63" width="28" height="9" rx="3" transform="rotate(14 82 67)" fill="url(#cf-chrome)" stroke="#555" stroke-width="1"/>

            <!-- body: dark interior, liquid, embossed X, rim -->
            <path d="${CAN_BODY}" fill="#2a0c0a"/>
            <g clip-path="url(#cf-inside)">
                <g class="liq" id="cf-liq">
                    <g class="wave-x back"><path d="${waveD(4)}" fill="#c9780f" opacity=".7"/></g>
                    <g class="wave-x"><path d="${waveD(5)}" fill="url(#cf-fuel)"/></g>
                </g>
                <g class="pouring">${bubbles}</g>
                <path d="M60 110 L190 230 M190 110 L60 230" stroke="rgba(0,0,0,.28)" stroke-width="10"/>
                <path d="M62 108 L192 228 M192 108 L62 228" stroke="rgba(255,255,255,.07)" stroke-width="3"/>
                ${ticks(cap)}
                <rect x="62" y="112" width="10" height="116" rx="5" fill="rgba(255,255,255,.07)"/>
            </g>
            <path d="${CAN_BODY}" fill="none" stroke="url(#cf-red)" stroke-width="9"/>
            <path d="M56 116 V224" stroke="rgba(255,255,255,.22)" stroke-width="2" stroke-linecap="round"/>

            <!-- fuel stream into the spout -->
            <g class="pouring">
                <line x1="84" y1="42" x2="82" y2="68" stroke="rgba(255,190,60,.25)" stroke-width="10" stroke-linecap="round"/>
                <line class="stream" x1="84" y1="42" x2="82" y2="68" stroke="#ffc23d" stroke-width="5" stroke-linecap="round"/>
                <circle class="drop" cx="80" cy="66" r="2" fill="#ffc23d" style="--dx:-7px"/>
                <circle class="drop" cx="85" cy="66" r="1.6" fill="#ffc23d" style="--dx:6px;animation-delay:.3s"/>
            </g>

            <!-- pump nozzle + hose -->
            <g class="nozzle">
                <path d="M156 13 C 190 10 215 -6 264 6" fill="none" stroke="#161616" stroke-width="11" stroke-linecap="round"/>
                <path d="M156 11 C 190 8 215 -8 264 4" fill="none" stroke="#3b3b3b" stroke-width="3" stroke-linecap="round"/>
                <line x1="85" y1="40" x2="100" y2="14" stroke="url(#cf-chrome)" stroke-width="7" stroke-linecap="round"/>
                <rect x="94" y="4" width="64" height="19" rx="6" fill="#262626" stroke="#0e0e0e" stroke-width="1.5"/>
                <rect x="98" y="7" width="40" height="4" rx="2" fill="rgba(255,255,255,.12)"/>
                <path d="M110 23 Q114 38 134 34" fill="none" stroke="#444" stroke-width="4" stroke-linecap="round"/>
                <path d="M118 23 L124 32" stroke="#9e1f1a" stroke-width="4" stroke-linecap="round"/>
            </g>
        </svg>`;
    }

    function fillMarkup(d) {
        const brand = (d.brand && (d.brand.short || d.brand.name)) || 'FUEL';
        return `
        <div class="card run" id="card">
            <div class="body">
                <div class="plate"><i></i><span>${esc(brand)} · JERRY CAN</span></div>
                <div class="scene">${fillSvg(st.cap)}<div class="stamp" id="stamp"></div></div>
                <div class="readout">
                    <div class="ro"><label>In can</label><div class="v"><b id="cf-lit">0.0</b><small>/ ${st.cap} L</small></div></div>
                    <div class="ro"><label>Sale</label><div class="v"><b id="cf-cost">$0</b><small>$${st.price.toFixed(2)}/L</small></div></div>
                </div>
                <div class="bar"><i id="cf-fill"></i><span id="cf-pct">PUMPING 0%</span></div>
                <div class="hint" id="cf-hint"><kbd>X</kbd> STOP PUMPING</div>
            </div>
            <div class="base"></div>
        </div>`;
    }

    function renderFill(p) {
        const pumped = st.need * p;
        const total = st.cur + pumped;
        const level = st.cap > 0 ? Math.min(1, total / st.cap) : 0;
        $('#cf-lit').textContent = total.toFixed(1);
        $('#cf-cost').textContent = money(pumped * st.price);
        $('#cf-fill').style.width = (p * 100).toFixed(1) + '%';
        if (!st.done) $('#cf-pct').textContent = `PUMPING ${Math.floor(p * 100)}%`;
        $('#cf-liq').style.transform = `translateY(${LIQ_BOTTOM - level * LIQ_H}px)`;
    }

    function endFill(d) {
        const litres = d.litres != null ? +d.litres : st.need;
        renderFill(st.need > 0 ? Math.min(1, litres / st.need) : 1);
        const card = $('#card');
        card.classList.remove('run');
        card.classList.add(d.ok ? 'ok' : 'fail');
        const full = d.ok && (d.total != null ? +d.total >= st.cap : !d.cancelled);
        $('#stamp').textContent = d.ok ? (full ? 'CAN FULL' : `+${litres} L`) : (d.label || 'DECLINED');
        $('#cf-pct').textContent = d.ok ? `${litres} L · ${money(litres * st.price)}` : (d.label || 'NOT CHARGED');
        $('#cf-hint').textContent = d.ok ? 'CAN READY · DRIVE SAFE' : 'NOTHING WAS CHARGED';
    }

    // ==================== POUR: tipped can -> vehicle fuel tank ==================== //
    // The can is drawn in its own coordinates, mirrored (spout on the right) and scaled, then
    // tipped about its spout tip, like a real pour: the spout stays over the funnel while the
    // body rises behind it. Its fuel is drawn level in scene coordinates and clipped to the
    // can's rotated interior, so the surface stays flat while the can tips further.
    // `lift` raises the can off the funnel (before and after pouring).
    const POUR = { px: 146, py: 134, s: 0.62, funnel: [152, 146] };
    const SPOUT = [80, 62], SPOUT_DIR = [10, -39];     // spout tip and direction, can coordinates
    const REST = { rot: 60, lift: 30 }, TIP_IN_MS = 500;
    const CAN_INSIDE = [[58, 108], [192, 108], [58, 232], [192, 232]];
    // Vehicle tank liquid spans y = TANK_BOTTOM (empty) .. TANK_BOTTOM - TANK_H (full)
    const TANK_BOTTOM = 229, TANK_H = 54;
    // A full can only needs a slight tilt; an almost empty one is tipped right over
    const tiltFor = level => 85 + (1 - level) * 40;
    const canT = (rot, lift) => `translate(${POUR.px} ${(POUR.py - lift).toFixed(2)}) rotate(${rot.toFixed(2)}) scale(${POUR.s}) translate(${SPOUT[0]} ${-SPOUT[1]}) scale(-1 1)`;

    function canPt(x, y, rot, lift) {
        const a = rot * Math.PI / 180, c = Math.cos(a), s = Math.sin(a);
        const X = POUR.s * (SPOUT[0] - x), Y = POUR.s * (y - SPOUT[1]);
        return [POUR.px + X * c - Y * s, POUR.py - lift + X * s + Y * c];
    }

    // Fuel leaves the spout along its direction, slowly, and then falls: a real ballistic arc
    // (sampled as a polyline) that ends inside the funnel.
    function streamPath(rot) {
        const a = rot * Math.PI / 180, c = Math.cos(a), s = Math.sin(a);
        const vx0 = -SPOUT_DIR[0], vy0 = SPOUT_DIR[1];           // mirrored like the can
        let dx = vx0 * c - vy0 * s, dy = vx0 * s + vy0 * c;
        const n = Math.hypot(dx, dy); dx /= n; dy /= n;
        const [sx, sy] = canPt(SPOUT[0], SPOUT[1], rot, 0);
        const speed = 10, gravity = 120, endY = POUR.funnel[1] + 8;
        let d = `M${sx.toFixed(1)} ${sy.toFixed(1)}`;
        for (let t = 0.03; t < 3; t += 0.03) {
            const x = sx + dx * speed * t, y = sy + dy * speed * t + 0.5 * gravity * t * t;
            d += ` L${x.toFixed(1)} ${Math.min(y, endY).toFixed(1)}`;
            if (y >= endY) break;
        }
        return d;
    }

    function pourSvg() {
        const tankTicks = [[0, 'E'], [.25, ''], [.5, '½'], [.75, ''], [1, 'F']].map(([t, lbl]) => {
            const y = 226 - t * 47;
            return `<line x1="${lbl ? 224 : 228}" x2="234" y1="${y}" y2="${y}" stroke="rgba(255,255,255,.4)" stroke-width="1.5"/>` +
                (lbl ? `<text x="221" y="${y + 3.2}" text-anchor="end" font-family="Oswald" font-size="9" fill="rgba(255,255,255,.5)">${lbl}</text>` : '');
        }).join('');
        const bubbles = [[152, 0], [166, .6], [184, 1.1], [140, .35]]
            .map(([x, delay]) => `<circle class="bub" cx="${x}" cy="222" r="${2 + (x % 2)}" fill="rgba(255,240,200,.55)" style="animation-delay:${delay}s"/>`).join('');
        const [fx, fy] = POUR.funnel;
        return `
        <svg viewBox="0 0 260 250" xmlns="http://www.w3.org/2000/svg">
            <defs>
                <linearGradient id="pc-red" x1="0" x2="1">
                    <stop offset="0" stop-color="#7a1712"/><stop offset=".35" stop-color="#c62d24"/><stop offset=".7" stop-color="#a8231c"/><stop offset="1" stop-color="#6e1411"/>
                </linearGradient>
                <linearGradient id="pc-fuel" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="0" stop-color="#ffd35a"/><stop offset=".4" stop-color="#f5a623"/><stop offset="1" stop-color="#b8650c"/>
                </linearGradient>
                <linearGradient id="pc-chrome" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="0" stop-color="#fafafa"/><stop offset="1" stop-color="#8a8a8a"/>
                </linearGradient>
                <linearGradient id="pc-steel" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="0" stop-color="#9aa1ab"/><stop offset=".5" stop-color="#5d636d"/><stop offset="1" stop-color="#2e333a"/>
                </linearGradient>
                <linearGradient id="pc-funnel" x1="0" x2="1">
                    <stop offset="0" stop-color="#b8860b"/><stop offset=".45" stop-color="#ffd24a"/><stop offset="1" stop-color="#a87408"/>
                </linearGradient>
                <clipPath id="pc-inside"><rect id="pc-clip" x="58" y="108" width="134" height="124" rx="8"/></clipPath>
                <clipPath id="pc-inside-local"><rect x="58" y="108" width="134" height="124" rx="8"/></clipPath>
                <clipPath id="pc-tank-inside"><rect x="101" y="175" width="138" height="54" rx="11"/></clipPath>
                <mask id="pc-holes">
                    <rect x="100" y="60" width="100" height="50" fill="#fff"/>
                    <rect x="120" y="81" width="14" height="14" rx="4" fill="#000"/>
                    <rect x="146" y="81" width="14" height="14" rx="4" fill="#000"/>
                    <rect x="172" y="81" width="14" height="14" rx="4" fill="#000"/>
                </mask>
            </defs>

            <!-- vehicle fuel tank (cutaway) -->
            <ellipse cx="170" cy="244" rx="82" ry="5" fill="rgba(0,0,0,.55)"/>
            <rect x="92" y="166" width="156" height="72" rx="18" fill="#15181d"/>
            <g clip-path="url(#pc-tank-inside)">
                <g class="liq" id="pc-tank-liq">
                    <g class="wave-x back"><path d="${waveD(3, 80)}" fill="#c9780f" opacity=".7"/></g>
                    <g class="wave-x"><path d="${waveD(4, 80)}" fill="url(#pc-fuel)"/></g>
                </g>
                <g class="pouring">${bubbles}</g>
                ${tankTicks}
                <rect x="106" y="178" width="112" height="4" rx="2" fill="rgba(255,255,255,.06)"/>
            </g>
            <rect x="92" y="166" width="156" height="72" rx="18" fill="none" stroke="url(#pc-steel)" stroke-width="8"/>
            <rect x="178" y="161" width="8" height="82" rx="2" fill="#3d424a" stroke="#1f2227"/>
            <rect x="218" y="161" width="8" height="82" rx="2" fill="#3d424a" stroke="#1f2227"/>
            <!-- filler neck with a funnel: back rim, then the stream, then the funnel's front -->
            <rect x="${fx - 6}" y="158" width="12" height="12" fill="url(#pc-steel)"/>
            <ellipse cx="${fx}" cy="${fy}" rx="17" ry="5" fill="#120d05" stroke="#8a6508" stroke-width="2"/>
            <g class="pouring">
                <path id="pc-stream-glow" d="" fill="none" stroke="rgba(255,190,60,.22)" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/>
                <path id="pc-stream" class="stream" d="" fill="none" stroke="#ffc23d" stroke-width="4.5" stroke-linecap="round" stroke-linejoin="round"/>
                <circle class="drop" cx="${fx - 3}" cy="${fy + 1}" r="1.8" fill="#ffc23d" style="--dx:-8px"/>
                <circle class="drop" cx="${fx + 2}" cy="${fy + 1}" r="1.5" fill="#ffc23d" style="--dx:7px;animation-delay:.3s"/>
            </g>
            <path d="M${fx - 17} ${fy} Q${fx} ${fy + 7} ${fx + 17} ${fy} L${fx + 5} ${fy + 16} L${fx - 5} ${fy + 16} Z" fill="url(#pc-funnel)" stroke="#6b4a06" stroke-width="1"/>
            <path d="M${fx - 17} ${fy} Q${fx} ${fy + 7} ${fx + 17} ${fy}" fill="none" stroke="#ffe8a0" stroke-width="2"/>

            <!-- jerry can, tipped: pc-a, pc-b and pc-clip share one transform (set every frame) -->
            <g id="pc-a">
                <rect x="112" y="74" width="80" height="30" rx="9" fill="url(#pc-red)" mask="url(#pc-holes)" stroke="#5a100d" stroke-width="2"/>
                <path d="M58 106 L70 68 L94 74 L86 106 Z" fill="url(#pc-red)" stroke="#5a100d" stroke-width="2"/>
                <rect x="68" y="63" width="28" height="9" rx="3" transform="rotate(14 82 67)" fill="url(#pc-chrome)" stroke="#555" stroke-width="1"/>
                <path d="${CAN_BODY}" fill="#2a0c0a"/>
            </g>
            <g clip-path="url(#pc-inside)">
                <g class="liq" id="pc-can-liq">
                    <g class="wave-x back"><path d="${waveD(4, 200)}" fill="#c9780f" opacity=".7"/></g>
                    <g class="wave-x"><path d="${waveD(5, 200)}" fill="url(#pc-fuel)"/></g>
                </g>
            </g>
            <g id="pc-b">
                <g clip-path="url(#pc-inside-local)">
                    <path d="M60 110 L190 230 M190 110 L60 230" stroke="rgba(0,0,0,.28)" stroke-width="10"/>
                    <path d="M62 108 L192 228 M192 108 L62 228" stroke="rgba(255,255,255,.07)" stroke-width="3"/>
                </g>
                <path d="${CAN_BODY}" fill="none" stroke="url(#pc-red)" stroke-width="9"/>
                <path d="M56 116 V224" stroke="rgba(255,255,255,.22)" stroke-width="2" stroke-linecap="round"/>
            </g>
        </svg>`;
    }

    function pourMarkup(d) {
        const title = [d.vehicle, d.plate].filter(Boolean).join(' · ') || 'VEHICLE';
        return `
        <div class="card run tipping" id="card">
            <div class="body">
                <div class="plate"><i></i><span>${esc(title)}</span></div>
                <div class="scene">${pourSvg()}<div class="stamp" id="stamp"></div></div>
                <div class="readout">
                    <div class="ro"><label>Jerry can</label><div class="v"><b id="cf-can">0.0</b><small>/ ${st.cap} L</small></div></div>
                    <div class="ro"><label>Vehicle tank</label><div class="v"><b id="cf-veh">0</b><small>%</small></div></div>
                </div>
                <div class="bar"><i id="cf-fill"></i><span id="cf-pct">POURING 0%</span></div>
                <div class="hint" id="cf-hint"><kbd>X</kbd> STOP POURING</div>
            </div>
            <div class="base"></div>
        </div>`;
    }

    // Poses the can (tipped `rot` degrees, raised `lift`) with its fuel at `level` (0..1)
    function applyCan(rot, level, lift = 0) {
        const t = canT(rot, lift);
        $('#pc-a').setAttribute('transform', t);
        $('#pc-b').setAttribute('transform', t);
        $('#pc-clip').setAttribute('transform', t);
        const ys = CAN_INSIDE.map(([x, y]) => canPt(x, y, rot, lift)[1]);
        const top = Math.min(...ys), bottom = Math.max(...ys);
        $('#pc-can-liq').style.transform = `translateY(${(bottom - level * (bottom - top)).toFixed(2)}px)`;
        if (lift < 0.5) {
            const d = streamPath(rot);
            $('#pc-stream').setAttribute('d', d);
            $('#pc-stream-glow').setAttribute('d', d);
        }
        st.rot = rot;
        st.lift = lift;
    }

    function renderPour(p, now = performance.now()) {
        const poured = st.litres * p;
        const can = Math.max(0, st.can0 - poured);
        const veh = Math.min(100, st.veh0 + poured);
        st.level = st.cap > 0 ? can / st.cap : 0;
        $('#cf-can').textContent = can.toFixed(1);
        $('#cf-veh').textContent = Math.round(veh);
        $('#cf-fill').style.width = (p * 100).toFixed(1) + '%';
        $('#pc-tank-liq').style.transform = `translateY(${(TANK_BOTTOM - veh / 100 * TANK_H).toFixed(2)}px)`;
        if (st.done) { applyCan(st.rot, st.level, st.lift); return; }
        // Lower the can onto the funnel and tip it over the first moment, then keep tipping as it empties
        const k = easeOut(Math.min(1, (now - st.t0) / TIP_IN_MS));
        const intro = Math.min(1, (now - st.t0) / TIP_IN_MS);
        applyCan(REST.rot + (tiltFor(st.level) - REST.rot) * k, st.level, REST.lift * (1 - k));
        $('#card').classList.toggle('tipping', intro < 1);
        $('#cf-pct').textContent = `POURING ${Math.floor(p * 100)}%`;
    }

    // After pouring the can is tipped back and lifted off the funnel
    function tiltBack() {
        const from = st.rot, fromLift = st.lift, level = st.level, t0 = performance.now();
        const step = now => {
            if (!st || st.type !== 'pour') return;
            const k = Math.min(1, (now - t0) / 600), e = easeOut(k);
            applyCan(from + (REST.rot - from) * e, level, fromLift + (REST.lift - fromLift) * e);
            if (k < 1) tiltRaf = requestAnimationFrame(step);
        };
        tiltRaf = requestAnimationFrame(step);
    }

    function endPour(d) {
        const used = Math.max(0, Math.floor(+d.litres || 0));
        renderPour(st.litres > 0 ? Math.min(1, used / st.litres) : 1);
        const left = d.left != null ? +d.left : Math.max(0, Math.round(st.can0 - used));
        const full = st.veh0 + used >= 99.5;
        const card = $('#card');
        card.classList.remove('run', 'tipping');
        card.classList.add(d.ok ? 'ok' : 'fail');
        $('#stamp').textContent = !d.ok ? (d.label || 'STOPPED') : full ? 'TANK FULL' : left <= 0 ? 'CAN EMPTY' : `+${used} L`;
        $('#cf-pct').textContent = d.ok ? `${used} L POURED` : 'NOTHING POURED';
        $('#cf-hint').textContent = d.ok ? `JERRY CAN: ${left} / ${st.cap} L LEFT` : (d.message || 'NO FUEL WAS USED');
        tiltBack();
    }

    // ==================== LIFECYCLE ==================== //
    let st = null, raf = 0, tiltRaf = 0, timers = [];
    const clearTimers = () => { timers.forEach(clearTimeout); timers = []; };

    function open(html) {
        clearTimers();
        cancelAnimationFrame(raf);
        cancelAnimationFrame(tiltRaf);
        wrap.innerHTML = html;
        wrap.className = 'wrap show';
        host.style.display = 'block';
        document.body.style.display = 'block';
    }

    function tick(now) {
        if (!st || st.done) return;
        const p = Math.min(1, (now - st.t0) / st.dur);
        if (st.type === 'pour') renderPour(p, now); else renderFill(p);
        if (p < 1) raf = requestAnimationFrame(tick);
    }

    function showFill(d) {
        st = {
            type: 'fill',
            cur: +d.current || 0,
            cap: +d.capacity || 50,
            need: +d.needed || 0,
            price: +d.price || 0,
            dur: Math.max(500, +d.duration || 3000),
            t0: performance.now(),
            done: false,
        };
        open(fillMarkup(d));
        renderFill(0);
        raf = requestAnimationFrame(tick);
    }

    function showPour(d) {
        st = {
            type: 'pour',
            can0: +d.canFuel || 0,
            cap: +d.capacity || 50,
            veh0: +d.vehFuel || 0,
            litres: +d.litres || 0,
            dur: Math.max(500, +d.duration || 3000),
            t0: performance.now(),
            done: false,
            rot: REST.rot,
            lift: REST.lift,
            level: 0,
        };
        open(pourMarkup(d));
        renderPour(0, st.t0);
        raf = requestAnimationFrame(tick);
    }

    function end(d) {
        if (!st || st.done) return;
        st.done = true;
        cancelAnimationFrame(raf);
        if (st.type === 'pour') endPour(d); else endFill(d);
        timers.push(setTimeout(hide, 1800));
    }

    function hide() {
        wrap.classList.add('out');
        timers.push(setTimeout(() => {
            cancelAnimationFrame(tiltRaf);
            wrap.className = 'wrap';
            wrap.innerHTML = '';
            host.style.display = 'none';
            st = null;
            if (!(window.BuckyDash && BuckyDash.isOpen())) document.body.style.display = 'none';
        }, 300));
    }

    window.addEventListener('message', e => {
        const { action, data } = e.data || {};
        if (action === 'canFill') showFill(data || {});
        else if (action === 'canPour') showPour(data || {});
        else if (action === 'canFillEnd') end(data || {});
    });

    window.BuckyCan = { isShown: () => host.style.display === 'block' };
})();
