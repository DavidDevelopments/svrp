/* ═══════════════════════════════════════════════════════════════════
   DRACULA LOADINGSCREEN «LIQUID» — engine
   You should not need to edit this file. Everything lives in
   ui/config.js (content) and ui/locales.js (interface strings).
   ═══════════════════════════════════════════════════════════════ */
(function () {
    'use strict';

    var C = window.OXConfig || {};
    var $ = function (s) { return document.querySelector(s); };
    var TEST = /(\?|&)test=1/.test(location.search);
    var EDITOR = /(\?|&)editor=1/.test(location.search); // /loadingeditor (implies TEST)
    var RES = (function () {
        try {
            if (typeof GetParentResourceName === 'function') return GetParentResourceName();
        } catch (e) { /* not injected in loadscreen frames */ }
        return (location.hostname || '').replace(/^cfx-nui-/, '') || 'dr-loadingscreen';
    })();
    var CB = function (name, data) {
        return fetch('https://' + RES + '/' + name, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(data || {}),
        }).catch(function () {});
    };
    /* same, but resolves the JSON body the Lua callback answered with
       (rejects while the callback is not registered yet → callers retry) */
    var CBJ = function (name, data) {
        return fetch('https://' + RES + '/' + name, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(data || {}),
        }).then(function (r) {
            if (!r.ok) throw new Error('nui-cb-' + r.status);
            return r.json();
        });
    };

    /* Local resource files use plain paths, including on retries.
       FiveM handles resource caching; do not append cache-busting queries. */
    function isRemote(src) { return /^(https?:)?\/\//i.test(src) || /^(data|blob):/i.test(src); }
    /* Every URL worth trying for one local file, in order:
         1. exactly what config.js says (relative to ui/index.html)
         2. the same path made absolute against the page */
    function mediaLadder(src) {
        src = String(src);
        if (isRemote(src)) return [src];
        var list = [src];
        try {
            var abs = new URL(src, document.baseURI).href;
            if (list.indexOf(abs) === -1) list.push(abs);
        } catch (e) { /* no URL ctor → the relative path is all we have */ }
        return list;
    }
    /* Existence probe WITHOUT downloading the file (aborts at the headers).
       Resolves 'ok' | 'missing' | 'unknown' — only an explicit 404/403 counts
       as missing; anything odd is 'unknown'.
       ⚠ ADVISORY ONLY: since 1.2.0 nothing waits for this before playing.
       It exists to write an accurate line in the media-check HUD / console. */
    function probeAsset(src) {
        return new Promise(function (resolve) {
            if (!src || isRemote(src)) return resolve('unknown');
            var x, done = false;
            var finish = function (v) {
                if (done) return;
                done = true;
                resolve(v);
                try { x.abort(); } catch (e) {}
            };
            try {
                x = new XMLHttpRequest();
                x.open('GET', String(src), true);
                x.timeout = 2500; // local headers arrive instantly — never hold playback hostage
                x.onreadystatechange = function () {
                    if (x.readyState < 2) return;
                    var s = x.status;
                    finish(s === 404 || s === 403 ? 'missing' : (s >= 200 && s < 400) ? 'ok' : 'unknown');
                };
                x.onerror = function () { finish('unknown'); };
                x.ontimeout = function () { finish('unknown'); };
                x.send();
            } catch (e) { finish('unknown'); }
        });
    }
    function esc(s) {
        return String(s == null ? '' : s).replace(/[&<>"]/g, function (c) {
            return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c];
        });
    }

    /* ── media diagnostics: console always, on-screen HUD in /loadingtest ── */
    var DIAG = { rows: {}, order: [] };
    function diag(key, label, status, detail, ok) {
        var line = '[dr-loadingscreen] ' + label + ' → ' + status + (detail ? ' (' + detail + ')' : '');
        if (ok) console.log(line); else console.warn(line);
        if (!TEST) return;
        var box = $('#media-diag');
        if (!box) return;
        if (!DIAG.rows[key]) DIAG.order.push(key);
        DIAG.rows[key] = { label: label, status: status, detail: detail, ok: ok };
        var allOk = DIAG.order.every(function (k) { return DIAG.rows[k].ok; });
        box.innerHTML = '<div class="md-head">' + esc(L('media.header')) + '</div>' +
            DIAG.order.map(function (k) {
                var r = DIAG.rows[k];
                return '<div class="md-row ' + (r.ok ? 'ok' : 'bad') + '"><i></i><b>' + esc(r.label) + '</b>' +
                    '<span>' + esc(r.status) + (r.detail ? ' · ' + esc(r.detail) : '') + '</span></div>';
            }).join('');
        box.hidden = false;
        // in the editor a fully green report gets out of the way by itself
        clearTimeout(DIAG.hideTimer);
        if (EDITOR && allOk) DIAG.hideTimer = setTimeout(function () { box.hidden = true; }, 12000);
    }

    /* ── i18n ─────────────────────────────────────────────────── */
    var LOCALES = window.OXLocales || {};
    var LANG = LOCALES[C.locale] ? C.locale : 'en';
    function dig(obj, path) {
        var parts = path.split('.'), cur = obj;
        for (var i = 0; i < parts.length; i++) {
            if (cur == null) return undefined;
            cur = cur[parts[i]];
        }
        return cur;
    }
    function L(path, vars) {
        var v;
        if (C.textOverrides && C.textOverrides[path] != null) v = C.textOverrides[path];
        if (v == null) v = dig(LOCALES[LANG], path);
        if (v == null) v = dig(LOCALES.en, path);
        if (v == null) return path;
        if (vars) Object.keys(vars).forEach(function (k) {
            v = String(v).split('{' + k + '}').join(vars[k]);
        });
        return v;
    }
    var DATE_LOCALE = { en: 'en-US', pt: 'pt-PT', es: 'es-ES', fr: 'fr-FR', pl: 'pl-PL' }[LANG] || 'en-US';

    /* ── color utils ──────────────────────────────────────────── */
    function hexToRgb(hex) {
        hex = String(hex || '').replace('#', '');
        if (hex.length === 3) hex = hex.replace(/./g, function (c) { return c + c; });
        var n = parseInt(hex, 16);
        if (isNaN(n) || hex.length !== 6) return { r: 10, g: 132, b: 255 };
        return { r: (n >> 16) & 255, g: (n >> 8) & 255, b: n & 255 };
    }
    function rgba(hex, a) { var c = hexToRgb(hex); return 'rgba(' + c.r + ',' + c.g + ',' + c.b + ',' + a + ')'; }
    function mix(hexA, hexB, t) {
        var a = hexToRgb(hexA), b = hexToRgb(hexB);
        var m = function (x, y) { return Math.round(x + (y - x) * t); };
        return 'rgb(' + m(a.r, b.r) + ',' + m(a.g, b.g) + ',' + m(a.b, b.b) + ')';
    }
    function setColorTiers(el, prefix, hex) {
        el.style.setProperty('--' + prefix, hex);
        el.style.setProperty('--' + prefix + '-strong', rgba(hex, .6));
        el.style.setProperty('--' + prefix + '-mid', rgba(hex, .35));
        el.style.setProperty('--' + prefix + '-soft', rgba(hex, .16));
        el.style.setProperty('--' + prefix + '-dark', mix(hex, '#000000', .55));
    }

    /* ── icons (inline SVG, zero external deps) ──────────────── */
    var STROKE = ' fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"';
    var ICONS = {
        keyboard: '<svg viewBox="0 0 24 24"' + STROKE + '><rect x="2.5" y="6" width="19" height="12" rx="2.5"/><path d="M6 10h.01M9.5 10h.01M13 10h.01M16.5 10h.01M6 13.5h.01M16.5 13.5h.01M8.5 13.5h7"/></svg>',
        updates: '<svg viewBox="0 0 24 24"' + STROKE + '><path d="M12 3l1.9 4.6L18.5 9l-4.6 1.9L12 15.5l-1.9-4.6L5.5 9l4.6-1.4L12 3z"/><path d="M19 14l.9 2.1L22 17l-2.1.9L19 20l-.9-2.1L16 17l2.1-.9L19 14zM5 15l.7 1.8L7.5 17.5l-1.8.7L5 20l-.7-1.8L2.5 17.5l1.8-.7L5 15z"/></svg>',
        staff: '<svg viewBox="0 0 24 24"' + STROKE + '><circle cx="9" cy="8.5" r="3.2"/><path d="M3.5 19.5c.6-3.2 2.8-5 5.5-5s4.9 1.8 5.5 5"/><circle cx="16.8" cy="9.5" r="2.4"/><path d="M16.4 14.6c2.2.2 3.8 1.7 4.3 4.4"/></svg>',
        rules: '<svg viewBox="0 0 24 24"' + STROKE + '><path d="M12 3l7.5 3v5.5c0 4.6-3.2 7.7-7.5 9.5-4.3-1.8-7.5-4.9-7.5-9.5V6L12 3z"/><path d="M9 12l2.2 2.2L15.5 9.7"/></svg>',
        discord: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M20.32 4.37a19.8 19.8 0 0 0-4.89-1.52.07.07 0 0 0-.08.04c-.21.38-.44.87-.6 1.25a18.3 18.3 0 0 0-5.5 0c-.16-.4-.4-.87-.61-1.25a.08.08 0 0 0-.08-.04 19.7 19.7 0 0 0-4.88 1.52.07.07 0 0 0-.03.03C.53 9.05-.32 13.58.1 18.06a.08.08 0 0 0 .03.05 19.9 19.9 0 0 0 6 3.03.08.08 0 0 0 .08-.03c.46-.63.87-1.3 1.22-2a.08.08 0 0 0-.04-.11 13.1 13.1 0 0 1-1.87-.9.08.08 0 0 1-.01-.13l.37-.29a.07.07 0 0 1 .08-.01c3.93 1.8 8.18 1.8 12.06 0a.07.07 0 0 1 .08.01l.37.29a.08.08 0 0 1-.01.13c-.6.35-1.22.64-1.87.89a.08.08 0 0 0-.04.12c.36.7.77 1.36 1.22 2a.08.08 0 0 0 .08.03 19.8 19.8 0 0 0 6.01-3.03.08.08 0 0 0 .03-.05c.5-5.18-.84-9.67-3.55-13.66a.06.06 0 0 0-.03-.03zM8.02 15.33c-1.18 0-2.16-1.08-2.16-2.42 0-1.33.96-2.42 2.16-2.42 1.21 0 2.18 1.1 2.16 2.42 0 1.34-.96 2.42-2.16 2.42zm7.97 0c-1.18 0-2.16-1.08-2.16-2.42 0-1.33.95-2.42 2.16-2.42 1.21 0 2.18 1.1 2.16 2.42 0 1.34-.95 2.42-2.16 2.42z"/></svg>',
        x: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M18.9 2H22l-6.8 7.8L23.2 22h-6.3l-4.9-6.4L6.4 22H3.3l7.3-8.3L1.6 2h6.4l4.4 5.9L18.9 2zm-1.1 18.1h1.7L7.1 3.8H5.3l12.5 16.3z"/></svg>',
        youtube: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M21.58 7.19c-.23-.86-.91-1.54-1.77-1.77C18.25 5 12 5 12 5s-6.25 0-7.81.42c-.86.23-1.54.91-1.77 1.77C2 8.75 2 12 2 12s0 3.25.42 4.81c.23.86.91 1.54 1.77 1.77C5.75 19 12 19 12 19s6.25 0 7.81-.42c.86-.23 1.54-.91 1.77-1.77C22 15.25 22 12 22 12s0-3.25-.42-4.81zM10 15V9l5.2 3L10 15z"/></svg>',
        instagram: '<svg viewBox="0 0 24 24"' + STROKE + '><rect x="3" y="3" width="18" height="18" rx="5"/><circle cx="12" cy="12" r="4"/><path d="M17.2 6.8h.01"/></svg>',
        tiktok: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M16.6 5.82A4.28 4.28 0 0 1 15.54 3h-3.09v12.4a2.59 2.59 0 1 1-2.59-2.59c.27 0 .53.04.78.12v-3.14a5.73 5.73 0 1 0 4.9 5.66V9.72a7.35 7.35 0 0 0 4.3 1.38V8.01a4.3 4.3 0 0 1-3.24-2.19z"/></svg>',
        twitch: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M4.3 3L3 6.4v13.1h4.5V22h2.5l2.5-2.5h3.8L21 14.8V3H4.3zm15 11l-2.9 2.9h-4.5L9.4 19.4v-2.5H5.6V4.7h13.7V14zM16.5 7.5h-1.7v5h1.7v-5zm-4.6 0h-1.7v5h1.7v-5z"/></svg>',
        store: '<svg viewBox="0 0 24 24"' + STROKE + '><path d="M5.5 8.5h13l1 11.5h-15l1-11.5z"/><path d="M8.8 8.5V6.7a3.2 3.2 0 0 1 6.4 0v1.8"/></svg>',
        web: '<svg viewBox="0 0 24 24"' + STROKE + '><circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c2.6 2.5 3.9 5.5 3.9 9S14.6 18.5 12 21c-2.6-2.5-3.9-5.5-3.9-9S9.4 5.5 12 3z"/></svg>',
        check: '<svg viewBox="0 0 24 24"' + STROKE + '><path d="M4.5 12.5l5 5L19.5 7"/></svg>',
        note: '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M9 18.5A2.5 2.5 0 1 1 6.5 16c.17 0 .34.02.5.05V6.2c0-.46.31-.86.76-.97l8-2A1 1 0 0 1 17 4.2v9.85a2.5 2.5 0 1 1-2-2.45V7.28l-6 1.5v9.72z"/></svg>',
    };

    /* ── safe boot helper ─────────────────────────────────────── */
    function safe(name, fn) {
        try { fn(); } catch (e) {
            console.error('[dr-loadingscreen] init "' + name + '" failed:', e);
        }
    }

    /* ══════════════════════════════════════════════════════════
       THEME ENGINE
       ══════════════════════════════════════════════════════════ */
    var PRESETS = {
        'liquid-dark':  { accent: '#0A84FF', light: false, glassTint: 'rgba(16,18,26,.52)',  glassStrong: 'rgba(14,16,24,.74)',  text1: 'rgba(255,255,255,.96)', text2: 'rgba(255,255,255,.55)', border: 'rgba(255,255,255,.14)' },
        'liquid-light': { accent: '#007AFF', light: true,  glassTint: 'rgba(255,255,255,.55)', glassStrong: 'rgba(250,250,253,.8)', text1: 'rgba(16,18,28,.95)',   text2: 'rgba(16,18,28,.55)',   border: 'rgba(255,255,255,.55)' },
        'aurora':       { accent: '#64D2FF', light: false, glassTint: 'rgba(10,20,30,.5)',   glassStrong: 'rgba(8,16,26,.74)',   text1: 'rgba(255,255,255,.96)', text2: 'rgba(200,230,255,.55)', border: 'rgba(140,220,255,.16)' },
        'midnight':     { accent: '#5E5CE6', light: false, glassTint: 'rgba(14,14,30,.55)',  glassStrong: 'rgba(12,12,26,.76)',  text1: 'rgba(255,255,255,.96)', text2: 'rgba(210,210,255,.5)',  border: 'rgba(160,160,255,.15)' },
        'crimson':      { accent: '#FF453A', light: false, glassTint: 'rgba(24,12,14,.55)',  glassStrong: 'rgba(20,10,12,.76)',  text1: 'rgba(255,255,255,.96)', text2: 'rgba(255,214,214,.5)',  border: 'rgba(255,120,120,.14)' },
        'emerald':      { accent: '#30D158', light: false, glassTint: 'rgba(10,22,16,.55)',  glassStrong: 'rgba(8,18,13,.76)',   text1: 'rgba(255,255,255,.96)', text2: 'rgba(206,255,222,.5)',  border: 'rgba(120,255,170,.13)' },
        'gold':         { accent: '#FFD60A', light: false, glassTint: 'rgba(24,20,8,.55)',   glassStrong: 'rgba(20,16,6,.76)',   text1: 'rgba(255,255,255,.96)', text2: 'rgba(255,240,200,.5)',  border: 'rgba(255,220,120,.14)' },
        'violet':       { accent: '#BF5AF2', light: false, glassTint: 'rgba(20,12,26,.55)',  glassStrong: 'rgba(16,10,22,.76)',  text1: 'rgba(255,255,255,.96)', text2: 'rgba(238,214,255,.5)',  border: 'rgba(210,140,255,.15)' },
    };

    /* Global design templates — completely different looks (Config.template) */
    var TEMPLATES = {
        liquid: {},
        nebula: {
            accent: '#00E5FF', accentSoft: 'rgba(0,229,255,.32)',
            text2: 'rgba(190,225,255,.55)',
            glassTint: 'rgba(12,8,28,.62)', glassStrong: 'rgba(9,6,22,.84)',
            border: 'rgba(0,229,255,.24)', radius: 10,
            displayFont: 'Rajdhani',
        },
        onyx: {
            accent: '#D8B25C', accentSoft: 'rgba(216,178,92,.30)',
            text2: 'rgba(235,225,205,.5)',
            glassTint: 'rgba(17,15,12,.80)', glassStrong: 'rgba(11,10,8,.92)',
            border: 'rgba(216,178,92,.28)', radius: 6,
            displayFont: 'Marcellus',
        },
    };

    function loadFontCDN(fam) {
        var link = document.createElement('link');
        link.rel = 'stylesheet';
        link.href = 'https://fonts.googleapis.com/css2?family=' + encodeURIComponent(fam) + ':wght@400;500;600;700;800;900&display=swap';
        document.head.appendChild(link);
    }

    function applyTheme() {
        var t = C.theme || {};
        var p = PRESETS[t.preset] || PRESETS['liquid-dark'];
        var tplName = TEMPLATES[C.template] ? C.template : 'liquid';
        var tpl = TEMPLATES[tplName];
        if (tplName !== 'liquid') document.body.classList.add('tpl-' + tplName);

        var cu = t.custom || {};
        // merge order: preset base → template palette → user custom
        var accent = cu.accent || tpl.accent || p.accent;
        var root = document.documentElement.style;

        root.setProperty('--accent', accent);
        root.setProperty('--accent-soft', cu.accentSoft || tpl.accentSoft || rgba(accent, .35));
        root.setProperty('--accent-strong', rgba(accent, .55));
        root.setProperty('--accent-weak', rgba(accent, .16));
        root.setProperty('--accent-bright', mix(accent, '#ffffff', .45));
        root.setProperty('--text-1', cu.textPrimary || p.text1);
        root.setProperty('--text-2', cu.textSecondary || tpl.text2 || p.text2);
        root.setProperty('--glass-tint', cu.glassTint || tpl.glassTint || p.glassTint);
        root.setProperty('--glass-tint-strong', tpl.glassStrong || p.glassStrong);
        root.setProperty('--glass-border', cu.glassBorder || tpl.border || p.border);

        var g = t.glass || {};
        root.setProperty('--blur', (g.blur != null ? g.blur : 26) + 'px');
        root.setProperty('--sat', g.saturation != null ? g.saturation : 1.55);
        root.setProperty('--radius', (g.radius != null ? g.radius : (tpl.radius != null ? tpl.radius : 22)) + 'px');
        if (g.frosted === false) document.body.classList.add('no-blur');
        if (p.light) document.body.classList.add('theme-light');

        var f = t.font || {};
        if (f.useCDN !== false) {
            var fam = f.family || 'Inter';
            loadFontCDN(fam);
            root.setProperty('--font', "'" + fam + "', -apple-system, 'Segoe UI', Roboto, sans-serif");
            if (tpl.displayFont) {
                loadFontCDN(tpl.displayFont);
                root.setProperty('--font-display', "'" + tpl.displayFont + "', '" + fam + "', serif");
            }
        }

        document.body.classList.add('progress-' + ((C.progress && C.progress.style) || 'liquid'));

        // snapshot for the editor's theme picker "Default" reset
        THEME_BASE = {
            accent: accent,
            light: !!p.light,
            text1: cu.textPrimary || p.text1,
            text2: cu.textSecondary || tpl.text2 || p.text2,
            glassTint: cu.glassTint || tpl.glassTint || p.glassTint,
            glassStrong: tpl.glassStrong || p.glassStrong,
            border: cu.glassBorder || tpl.border || p.border,
        };
    }

    /* ── theme override picked in /loadingeditor (saved in the layout) ── */
    var THEME_BASE = null;

    function applyAccentVars(accent) {
        var root = document.documentElement.style;
        root.setProperty('--accent', accent);
        root.setProperty('--accent-soft', rgba(accent, .35));
        root.setProperty('--accent-strong', rgba(accent, .55));
        root.setProperty('--accent-weak', rgba(accent, .16));
        root.setProperty('--accent-bright', mix(accent, '#ffffff', .45));
    }

    function applyThemeOverride(th) {
        if (!THEME_BASE) return;
        var root = document.documentElement.style;
        var p = th && th.preset && PRESETS[th.preset];
        var src = p || THEME_BASE;
        document.body.classList.toggle('theme-light', !!(p ? p.light : THEME_BASE.light));
        root.setProperty('--text-1', src.text1);
        root.setProperty('--text-2', src.text2);
        root.setProperty('--glass-tint', src.glassTint);
        root.setProperty('--glass-tint-strong', p ? p.glassStrong : THEME_BASE.glassStrong);
        root.setProperty('--glass-border', src.border);
        applyAccentVars((th && th.accent) || (p && p.accent) || THEME_BASE.accent);
    }

    /* ══════════════════════════════════════════════════════════
       IDENTITY / TOPBAR / HERO
       ══════════════════════════════════════════════════════════ */
    function initIdentity() {
        var s = C.server || {};
        if (s.showLogoInTopbar !== false) {
            $('#tb-brand').hidden = false;
            $('#tb-name').textContent = s.brandText || s.name || '';
            if (s.logo) { var tl = $('#tb-logo'); tl.src = s.logo; tl.hidden = false; }
        }
        if (s.logo) { var hl = $('#hero-logo'); hl.src = s.logo; hl.hidden = false; }

        // per-letter staggered reveal of the main name
        var nameEl = $('#hero-name');
        var nm = s.name || '';
        nameEl.textContent = '';
        for (var i = 0; i < nm.length; i++) {
            var sp = document.createElement('span');
            sp.className = 'ltr';
            sp.textContent = nm[i] === ' ' ? ' ' : nm[i];
            sp.style.animationDelay = (120 + i * 38) + 'ms';
            nameEl.appendChild(sp);
        }
        $('#hero-title').classList.add('split');

        var acc = $('#hero-accent');
        acc.textContent = s.nameAccent || '';
        if (s.nameAccent) {
            // reveal after the last letter, then hand over to the gradient sweep
            var d0 = 200 + nm.length * 38;
            acc.style.animation =
                'accentIn .8s cubic-bezier(0.32,0.72,0,1) ' + d0 + 'ms both, ' +
                'accentSweep 6s ease-in-out ' + (d0 + 900) + 'ms infinite alternate';
        }

        if (s.tagline) $('#hero-tagline-text').textContent = s.tagline;
        else $('#hero-tagline').hidden = true;
        $('#status-stage').textContent = L('connecting');
    }

    function initClock() {
        var cfg = C.clock || {};
        if (cfg.enabled === false) return;
        $('#tb-clock').hidden = false;
        function tick() {
            var d = new Date();
            var h = d.getHours(), m = ('0' + d.getMinutes()).slice(-2);
            if (cfg.format24 === false) {
                var ap = h >= 12 ? 'PM' : 'AM';
                h = h % 12 || 12;
                $('#tb-time').textContent = h + ':' + m + ' ' + ap;
            } else {
                $('#tb-time').textContent = ('0' + h).slice(-2) + ':' + m;
            }
            if (cfg.showDate !== false) {
                $('#tb-date').textContent = d.toLocaleDateString(DATE_LOCALE, { weekday: 'short', day: 'numeric', month: 'short' });
            }
        }
        tick();
        setInterval(tick, 1000);
    }

    function initTips() {
        var cfg = C.tips || {};
        var list = cfg.list || [];
        if (cfg.enabled === false || !list.length) return;
        $('#tips').hidden = false;
        $('#tips-label').textContent = L('tipLabel');
        var el = $('#tips-text'), i = 0;
        el.textContent = list[0];
        if (list.length < 2) return;
        setInterval(function () {
            el.classList.add('swap');
            setTimeout(function () {
                i = (i + 1) % list.length;
                el.textContent = list[i];
                el.classList.remove('swap');
            }, 500);
        }, Math.max(3, cfg.interval || 6) * 1000);
    }

    /* ══════════════════════════════════════════════════════════
       BACKGROUND + EFFECTS
       ══════════════════════════════════════════════════════════ */
    var BG = C.background || {};
    function showGradientBg(keep) { // keep: one layer selector left visible ABOVE the gradient
        ['#bg-video', '#bg-image', '#bg-slideshow'].forEach(function (s) { if (s !== keep) $(s).hidden = true; });
        var el = $('#bg-gradient');
        var g = BG.gradient || {};
        var cols = (g.colors && g.colors.length) ? g.colors : ['#05060a', '#0b1530', '#1a0b2e', '#05060a'];
        el.style.setProperty('--g1', cols[0]);
        el.style.setProperty('--g2', cols[1] || cols[0]);
        el.style.setProperty('--g3', cols[2] || cols[1] || cols[0]);
        el.style.setProperty('--g4', cols[3] || cols[0]);
        if (g.animated !== false) el.classList.add('animated');
        el.hidden = false;
    }

    function initBackground() {
        var mode = BG.mode || 'gradient';
        if (BG.parallax !== false) $('#bg-root').classList.add('parallax');

        if (mode === 'youtube') {
            // removed in 1.1.0 — YouTube embeds cannot play inside the real
            // loading screen browser. Local files are the only reliable path.
            diag('bg', 'BACKGROUND', L('media.youtubeGone'), null, false);
            mode = 'gradient';
        }

        if (mode === 'video' && BG.video && BG.video.src) {
            initVideoBg();
        } else if (mode === 'image' && BG.image && BG.image.src) {
            initImageBg();
        } else if (mode === 'slideshow' && BG.slideshow && (BG.slideshow.images || []).length) {
            initSlideshow();
        } else {
            if (mode !== 'gradient') diag('bg', 'BACKGROUND · ' + mode, L('media.noSource'), null, false);
            showGradientBg();
        }

        var ov = BG.overlay || {};
        $('#fx-dim').style.opacity = ov.dim != null ? ov.dim : 0.45;
        if (ov.tint) { var ft = $('#fx-tint'); ft.style.background = ov.tint; ft.hidden = false; }
        if (ov.vignette !== false) $('#fx-vignette').hidden = false;
        if (ov.grain) $('#fx-grain').hidden = false;
    }

    /* Load immediately; reveal only after playback with a decoded frame.
       A decoded first frame is not proof that autoplay started. Keep retrying
       paused playback for the lifetime of the loading screen, including slow
       joins. Only an autoplay-policy rejection should mute optional sound. */
    var videoUserMuted = false; // toggled with the mute key (default SPACE)
    function initVideoBg() {
        var cfg = BG.video || {};
        var src = String(cfg.src);
        var label = 'BACKGROUND VIDEO · ' + src;
        var v = $('#bg-video');
        var urls = mediaLadder(src);
        if (cfg.fallbackSrc && String(cfg.fallbackSrc) !== src) {
            mediaLadder(cfg.fallbackSrc).forEach(function (url) {
                if (urls.indexOf(url) === -1) urls.push(url);
            });
        }
        var step = 0, dead = false, live = false, probed = null, nudgeTimer = null;
        var generation = 0, hideTimer = null, gestureArmed = false;

        var stopNudging = function () { if (nudgeTimer) { clearInterval(nudgeTimer); nudgeTimer = null; } };
        var fallback = function (status, detail) {
            if (dead) return;
            dead = true;
            generation++;
            stopNudging();
            clearTimeout(hideTimer);
            v.classList.remove('live');
            try { v.pause(); } catch (e) {}
            v.removeAttribute('src');
            try { v.load(); } catch (e) {}
            v.hidden = true;
            showGradientBg();
            // the probe knows better than a generic MediaError: if the file
            // really is not in the resource, say so instead of "load error"
            diag('bg', label, probed === 'missing' ? L('media.notFound') : status, detail, false);
        };
        var goLive = function () {
            if (live || dead || v.paused || v.readyState < 2 || !v.videoWidth) return;
            live = true;
            v.classList.add('live');
            // the animated gradient underneath is invisible now → stop painting it
            hideTimer = setTimeout(function () { if (!dead && live) $('#bg-gradient').hidden = true; }, 1200);
            diag('bg', label, L('media.ok'), v.videoWidth + '×' + v.videoHeight + (v.muted ? '' : ' · ' + L('media.withSound')), true);
        };
        var tryPlay = function () {
            if (dead || v.error || (v.ended && !v.loop)) return;
            var attempt = generation;
            var rejected = function (err) {
                if (dead || attempt !== generation || !err || err.name !== 'NotAllowedError') return;
                if (!v.muted) {
                    v.muted = true;
                    tryPlay();
                }
                if (gestureArmed) return;
                gestureArmed = true;
                armGesture(function () {
                    gestureArmed = false;
                    if (dead) return;
                    v.muted = cfg.sound !== true || videoUserMuted;
                    tryPlay();
                }, null);
                if (cfg.sound === true) diag('bg-sound', label, L('media.soundGesture'), null, true);
            };
            try {
                var p = v.play();
                if (p && p.then) p.then(function () {
                    if (attempt === generation) goLive();
                }, rejected);
            } catch (e) { rejected(e); }
        };
        var loadStep = function () {
            generation++;
            live = false;
            clearTimeout(hideTimer);
            v.classList.remove('live');
            showGradientBg('#bg-video');
            v.hidden = false;
            label = 'BACKGROUND VIDEO · ' + urls[step];
            probed = null;
            var attempt = generation;
            // Advisory only. An old probe must not label a fallback as missing.
            probeAsset(urls[step]).then(function (state) {
                if (dead || attempt !== generation) return;
                probed = state;
                if (state === 'missing' && !live) diag('bg', label, L('media.notFound'), null, false);
            });
            v.src = urls[step];
            try { v.load(); } catch (e) {}
            tryPlay();
        };

        v.autoplay = true;
        v.playsInline = true;
        v.preload = 'auto';
        v.defaultMuted = cfg.sound !== true;
        v.muted = cfg.sound !== true;
        v.volume = Math.max(0, Math.min(1, (cfg.volume != null ? cfg.volume : 50) / 100));
        v.loop = cfg.loop !== false;
        v.onerror = function () {
            if (dead) return;
            var code = (v.error && v.error.code) || 0;
            // Try the remaining URLs/encoding before reporting a terminal error.
            if (step + 1 < urls.length) {
                step++;
                loadStep();
                return;
            }
            fallback(code === 3 || code === 4 ? L('media.cantPlay') : L('media.loadError'), 'MediaError ' + code);
        };
        ['loadeddata', 'canplay'].forEach(function (event) {
            v.addEventListener(event, function () { if (v.paused) tryPlay(); });
        });
        v.addEventListener('playing', goLive);

        loadStep(); // ← nothing waits: the file starts downloading on frame 1

        // No fixed startup deadline: resource downloads can take over 30 s.
        // Do not reload a buffering video or restart a clip with loop:false.
        nudgeTimer = setInterval(function () {
            if (dead) { stopNudging(); return; }
            if (v.paused && v.src && !v.error) tryPlay();
        }, 1500);
        document.addEventListener('visibilitychange', function () {
            if (!document.hidden && v.paused) tryPlay();
        });
        window.addEventListener('pagehide', function () {
            dead = true;
            generation++;
            stopNudging();
            clearTimeout(hideTimer);
            try { v.pause(); } catch (e) {}
        });
    }

    /* Loads one local image, walking the same URL ladder as the video.
       `ok(url, img)` gets the URL that actually decoded. */
    function loadImage(src, ok, fail) {
        var urls = mediaLadder(src), i = 0;
        var probe = new Image();
        probe.onload = function () { ok(urls[i], probe); };
        probe.onerror = function () {
            if (++i < urls.length) { probe.src = urls[i]; return; }
            fail();
        };
        probe.src = urls[0];
    }

    function initImageBg() {
        var src = String(BG.image.src);
        var label = 'BACKGROUND IMAGE · ' + src;
        var im = $('#bg-image');
        loadImage(src, function (url, probe) {
            im.style.backgroundImage = 'url("' + url + '")';
            im.hidden = false;
            diag('bg', label, L('media.ok'), probe.naturalWidth + '×' + probe.naturalHeight, true);
        }, function () { // missing / typo'd / undecodable file
            showGradientBg();
            probeAsset(src).then(function (state) {
                diag('bg', label, state === 'missing' ? L('media.notFound') : L('media.loadError'), null, false);
            });
        });
    }

    function initSlideshow() {
        var cfg = BG.slideshow;
        var wrap = $('#bg-slideshow');
        var slides = cfg.images.map(function (src, i) {
            src = String(src);
            var d = document.createElement('div');
            d.className = 'slide' + (cfg.kenburns !== false ? ' kenburns' : '');
            wrap.appendChild(d);
            var label = 'SLIDE ' + (i + 1) + ' · ' + src;
            loadImage(src, function (url) {
                d.style.backgroundImage = 'url("' + url + '")';
                diag('slide' + i, label, L('media.ok'), null, true);
            }, function () {
                if (i === 0) showGradientBg(); // first slide broken → don't sit on black
                probeAsset(src).then(function (state) {
                    diag('slide' + i, label, state === 'missing' ? L('media.notFound') : L('media.loadError'), null, false);
                });
            });
            return d;
        });
        wrap.hidden = false;
        var i = 0;
        slides[0].classList.add('active');
        if (slides.length < 2) return;
        setInterval(function () {
            slides[i].classList.remove('active');
            i = (i + 1) % slides.length;
            var s = slides[i];
            if (cfg.kenburns !== false) { s.style.animation = 'none'; void s.offsetWidth; s.style.animation = ''; }
            s.classList.add('active');
        }, Math.max(3, cfg.interval || 8) * 1000);
    }

    var FX = { paused: false }; // heavy FX pause while the modal is open (perf)

    function initEffects() {
        var fx = C.effects || {};
        if (fx.aurora !== false) $('#fx-aurora').hidden = false;
        if (fx.frame !== false) $('#fx-frame').hidden = false;
        var pc = fx.particles || {};
        if (pc.enabled !== false) initParticles(pc);
        if (BG.parallax !== false) initParallax();
    }

    function initParticles(pc) {
        var cv = $('#fx-particles'), ctx = cv.getContext('2d');
        cv.hidden = false;
        var W, H, parts = [];
        var N = Math.min(160, pc.count || 45), SPD = pc.speed || 0.35;
        function resize() { W = cv.width = innerWidth; H = cv.height = innerHeight; }
        resize();
        addEventListener('resize', resize);
        for (var i = 0; i < N; i++) {
            parts.push({
                x: Math.random() * innerWidth, y: Math.random() * innerHeight,
                r: 0.6 + Math.random() * 1.9, s: 0.25 + Math.random() * 0.9,
                p: Math.random() * Math.PI * 2, a: 0.08 + Math.random() * 0.3,
            });
        }
        (function frame(t) {
            if (FX.paused) { requestAnimationFrame(frame); return; }
            ctx.clearRect(0, 0, W, H);
            ctx.fillStyle = '#ffffff';
            for (var i = 0; i < parts.length; i++) {
                var p = parts[i];
                p.y -= p.s * SPD;
                p.x += Math.sin(t / 2600 + p.p) * 0.18;
                if (p.y < -6) { p.y = H + 6; p.x = Math.random() * W; }
                ctx.globalAlpha = p.a * (0.6 + 0.4 * Math.sin(t / 900 + p.p));
                ctx.beginPath();
                ctx.arc(p.x, p.y, p.r, 0, 7);
                ctx.fill();
            }
            ctx.globalAlpha = 1;
            requestAnimationFrame(frame);
        })(0);
    }

    function initParallax() {
        var root = $('#bg-root'), aurora = $('#fx-aurora');
        var tx = 0, ty = 0, cx = 0, cy = 0;
        addEventListener('mousemove', function (e) {
            tx = (e.clientX / innerWidth - 0.5) * 2;
            ty = (e.clientY / innerHeight - 0.5) * 2;
        });
        (function frame() {
            if (FX.paused) { requestAnimationFrame(frame); return; }
            cx += (tx - cx) * 0.045;
            cy += (ty - cy) * 0.045;
            var layers = root.querySelectorAll('.bg-layer');
            for (var i = 0; i < layers.length; i++) {
                layers[i].style.transform = 'translate(' + (-cx * 1.3) + '%,' + (-cy * 1.0) + '%)';
            }
            aurora.style.transform = 'translate(' + (cx * 1.6) + '%,' + (cy * 1.2) + '%)';
            requestAnimationFrame(frame);
        })();
    }

    /* ══════════════════════════════════════════════════════════
       SOUND FX (WebAudio — no files)
       ══════════════════════════════════════════════════════════ */
    var sfx = (function () {
        var cfg = (C.effects || {}).sfx || {};
        var enabled = cfg.enabled !== false;
        var vol = cfg.volume != null ? cfg.volume : 0.5;
        var ctx = null;
        function ac() {
            if (!enabled) return null;
            if (!ctx) { try { ctx = new (window.AudioContext || window.webkitAudioContext)(); } catch (e) { enabled = false; } }
            if (ctx && ctx.state === 'suspended') ctx.resume();
            return ctx;
        }
        function blip(freq, dur, type, gain) {
            var a = ac(); if (!a) return;
            var o = a.createOscillator(), g = a.createGain();
            o.type = type || 'sine';
            o.frequency.value = freq;
            g.gain.setValueAtTime(0.0001, a.currentTime);
            g.gain.exponentialRampToValueAtTime((gain || 0.14) * vol, a.currentTime + 0.008);
            g.gain.exponentialRampToValueAtTime(0.0001, a.currentTime + dur);
            o.connect(g).connect(a.destination);
            o.start();
            o.stop(a.currentTime + dur + 0.02);
        }
        return {
            hover: function () { blip(2300, 0.05, 'sine', 0.05); },
            click: function () { blip(1250, 0.09, 'triangle', 0.16); setTimeout(function () { blip(1750, 0.07, 'sine', 0.1); }, 45); },
            open:  function () { blip(420, 0.16, 'sine', 0.12); setTimeout(function () { blip(840, 0.2, 'sine', 0.1); }, 60); },
            enter: function () { blip(520, 0.3, 'sine', 0.2); setTimeout(function () { blip(780, 0.34, 'sine', 0.16); }, 110); setTimeout(function () { blip(1040, 0.4, 'sine', 0.12); }, 230); },
        };
    })();

    document.addEventListener('mouseover', function (e) {
        if (e.target.closest && e.target.closest('.dock-item, .social-btn, .pl-btn, #enter-btn, #modal-close, .kb-cat, .kb-key.bound')) sfx.hover();
    });
    document.addEventListener('click', function (e) {
        if (e.target.closest && e.target.closest('.dock-item, .social-btn, .pl-btn, #modal-close, .kb-cat')) sfx.click();
    });

    /* ══════════════════════════════════════════════════════════
       AUTOPLAY GESTURE GATE — when the browser refuses autoplay
       (unmuted media), everything waiting runs on the first click/key
       ══════════════════════════════════════════════════════════ */
    var gesture = { armed: false, queue: [] };
    function armGesture(fn, msg) {
        gesture.queue.push(fn);
        if (msg) toast(msg, 'note');
        if (gesture.armed) return;
        gesture.armed = true;
        var kick = function () {
            document.removeEventListener('pointerdown', kick);
            document.removeEventListener('keydown', kick);
            gesture.armed = false;
            gesture.queue.splice(0).forEach(function (f) { try { f(); } catch (e) {} });
        };
        document.addEventListener('pointerdown', kick);
        document.addEventListener('keydown', kick);
    }

    /* ══════════════════════════════════════════════════════════
       MUSIC PLAYER — local audio files only ({ file: 'assets/x.mp3' })
       ══════════════════════════════════════════════════════════ */
    var music = {
        cfg: C.music || {}, tracks: [], order: [], pos: 0,
        playing: false, started: false, errStreak: 0, vizTimer: null,
        cur: 0, dur: 0, vol: 35, audio: null, engine: null,
    };

    function buildOrder() {
        var n = music.tracks.length;
        music.order = [];
        for (var i = 0; i < n; i++) music.order.push(i);
        if (music.cfg.shuffle) {
            for (var j = music.order.length - 1; j > 0; j--) {
                var k = Math.floor(Math.random() * (j + 1));
                var tmp = music.order[j]; music.order[j] = music.order[k]; music.order[k] = tmp;
            }
        }
    }

    function currentTrack() { return music.tracks[music.order[music.pos]]; }

    function initMusic() {
        if (music.cfg.enabled === false) return;
        var listed = music.cfg.playlist || [];
        var raw = listed.filter(function (t) { return t && typeof t.file === 'string' && t.file.trim(); });
        if (!raw.length) {
            if (listed.length) diag('music', 'MUSIC', L('media.noFiles'), null, false);
            return;
        }
        music.tracks = raw;
        initMusicUI(); // synchronous → the editor sees the player immediately

        // v1.2.0: playback starts NOW. It used to wait for a probe of every
        // file, which meant one bad answer from the resource scheme handler
        // silenced the music on real loading screens (same root cause as the
        // background video). A file that truly is not there fails on its own
        // `error` event and is skipped — silently, players see no toast.
        if (music.cfg.autoplay !== false) playIndex(0);

        // advisory pass: mark typo'd files as broken so the player skips
        // straight over them, and write an exact line in the media check
        Promise.all(raw.map(function (t) { return probeAsset(t.file); })).then(function (states) {
            var missing = 0;
            raw.forEach(function (t, i) {
                var gone = states[i] === 'missing';
                if (gone) { t._broken = true; missing++; }
                diag('music:' + t.file, 'MUSIC · ' + t.file, gone ? L('media.notFound') : L('media.ok'), null, !gone);
            });
            if (!missing) return;
            if (missing === raw.length) { // nothing at all → no player card
                try { if (music.audio) music.audio.pause(); } catch (e) {}
                music.playing = false;
                $('#player').hidden = true;
                if (EDITOR) edSyncTargets();
                return;
            }
            var cur = currentTrack();
            if (cur && cur._broken) nextTrack(1, false); // jump off a file that is not there
        });
    }

    function engineSetVolume(v) {
        music.vol = v;
        if (music.audio) music.audio.volume = Math.min(1, Math.max(0, v / 100));
    }

    function setArt(t) {
        var art = $('#pl-art');
        if (!art) return;
        if (t && t.cover) {
            var want = String(t.cover);
            art.style.backgroundImage = 'url("' + want + '")';
            art.classList.add('has-thumb');
            // artwork is cosmetic: if the plain path fails, quietly try the
            // other rungs, and drop the thumb style if none of them decode
            loadImage(want, function (url) {
                if (currentTrack() === t) art.style.backgroundImage = 'url("' + url + '")';
            }, function () {
                if (currentTrack() === t) { art.style.backgroundImage = ''; art.classList.remove('has-thumb'); }
            });
        } else {
            art.style.backgroundImage = '';
            art.classList.remove('has-thumb');
        }
    }

    function ensureAudio() {
        if (music.audio) return music.audio;
        var a = new Audio();
        a.preload = 'auto';
        a.addEventListener('ended', function () { nextTrack(1, false); });
        a.addEventListener('error', onAudioError);
        a.addEventListener('timeupdate', function () {
            music.cur = a.currentTime || 0;
            music.dur = isFinite(a.duration) ? (a.duration || 0) : 0;
        });
        a.addEventListener('playing', function () {
            music.started = true;
            music.errStreak = 0;
            if (!music.playing) { music.playing = true; updateTrackUI(true); }
        });
        music.audio = a;
        return a;
    }

    function onAudioError() {
        var t = currentTrack();
        if (!t || !music.audio) return;
        // try the plain and absolute resource paths before reporting failure
        if (t._urls && t._step + 1 < t._urls.length) {
            t._step++;
            music.audio.src = t._urls[t._step];
            try { music.audio.play().catch(function () {}); } catch (e) {}
            return;
        }
        var code = (music.audio.error && music.audio.error.code) || 0;
        t._broken = true;
        diag('music:' + t.file, 'MUSIC · ' + t.file, code === 4 ? L('media.cantPlay') : L('media.loadError'), 'MediaError ' + code, false);
        musicTrackFailed();
    }

    function musicTrackFailed() {
        music.errStreak++;
        if (TEST) toast(L('music.trackError'), 'note'); // players never see media errors
        if (music.errStreak < music.tracks.length) nextTrack(1, false);
        else { music.playing = false; updateTrackUI(false); }
    }

    function initMusicUI() {
        buildOrder();
        var p = $('#player');
        p.hidden = false;
        var vol = music.cfg.volume != null ? music.cfg.volume : 35;
        music.vol = vol;
        var slider = $('#pl-vol');
        slider.value = vol;
        slider.style.setProperty('--vol', vol + '%');
        slider.addEventListener('input', function () {
            slider.style.setProperty('--vol', slider.value + '%');
            engineSetVolume(Number(slider.value));
        });
        $('#pl-play').addEventListener('click', togglePlay);
        $('#pl-next').addEventListener('click', function () { nextTrack(1, true); });
        $('#pl-prev').addEventListener('click', function () { nextTrack(-1, true); });
        // live track progress + elapsed/total times (CarPlay-style row)
        var fmtTime = function (s) {
            s = Math.max(0, Math.floor(s || 0));
            return Math.floor(s / 60) + ':' + ('0' + (s % 60)).slice(-2);
        };
        setInterval(function () {
            var fill = $('#pl-progress-fill');
            if (!fill) return;
            var d = music.dur, c = music.cur; // fed by infoDelivery / audio timeupdate
            fill.style.width = d > 0 ? Math.min(100, (c / d) * 100) + '%' : '0%';
            $('#pl-time-cur').textContent = fmtTime(c);
            $('#pl-time-dur').textContent = d > 0 ? fmtTime(d) : '0:00';
        }, 500);

        // expand / collapse (CarPlay full card vs. simple capsule)
        var exp = $('#pl-expand');
        try { if (localStorage.getItem('ox_pl_expanded') === '1') p.classList.add('expanded'); } catch (e) {}
        exp.addEventListener('click', function () {
            var on = p.classList.toggle('expanded');
            try { localStorage.setItem('ox_pl_expanded', on ? '1' : '0'); } catch (e) {}
            sfx.click();
        });

        setArt(currentTrack());

        var sh = $('#pl-shuffle');
        if (music.cfg.shuffle) sh.classList.add('on');
        sh.addEventListener('click', function () {
            var playingIdx = music.order[music.pos]; // keep pointing at the same track
            music.cfg.shuffle = !music.cfg.shuffle;
            sh.classList.toggle('on', music.cfg.shuffle);
            buildOrder();
            var at = music.order.indexOf(playingIdx);
            if (at !== -1) music.pos = at;
        });
        updateTrackUI(false);
    }

    function updateTrackUI(playing) {
        var t = currentTrack() || {};
        // no title → the filename without extension ('assets/city_anthem.mp3' → 'city_anthem')
        var title = t.title || (t.file ? String(t.file).split('/').pop().replace(/\.[^.]+$/, '') : '…');
        $('#pl-title').textContent = title;
        $('#pl-artist').textContent = t.artist || '';
        $('#pl-state').textContent = playing ? L('music.nowPlaying') : L('music.paused');
        // SVG elements have NO .hidden property (HTMLElement-only) → use display
        $('#pl-icon-play').style.display = playing ? 'none' : '';
        $('#pl-icon-pause').style.display = playing ? '' : 'none';
        $('#player').classList.toggle('playing', !!playing); // vinyl variant spin hook
        $('#pl-viz').hidden = !(playing && music.cfg.visualizer !== false);
        if (playing && music.cfg.visualizer !== false && !music.vizTimer) {
            var bars = document.querySelectorAll('#pl-viz i');
            music.vizTimer = setInterval(function () {
                for (var i = 0; i < bars.length; i++) bars[i].style.height = (18 + Math.random() * 78) + '%';
            }, 120);
        } else if (!playing && music.vizTimer) {
            clearInterval(music.vizTimer);
            music.vizTimer = null;
        }
    }

    function playIndex(pos) {
        var n = music.tracks.length;
        if (!n) return;
        music.pos = ((pos % n) + n) % n;
        music.cur = 0;
        music.dur = 0;
        var t = currentTrack();
        var a = ensureAudio();
        music.engine = 'audio';
        if (!t._urls) { t._urls = mediaLadder(t.file); t._step = 0; }
        a.src = t._urls[t._step];
        a.volume = Math.min(1, Math.max(0, music.vol / 100));
        var p;
        try { p = a.play(); } catch (e) { p = null; }
        if (p && p.catch) p.catch(function () {
            // autoplay refused → starts on the first click/key
            armGesture(function () { try { a.play().catch(function () {}); } catch (e) {} }, L('music.clickToStart'));
        });
        setArt(t);
        music.playing = true; // optimistic — 'playing' / 'error' events confirm or correct it
        updateTrackUI(true);
    }

    function nextTrack(dir, manual) {
        var n = music.tracks.length;
        if (!n) return;
        var end = music.pos + dir >= n;
        if (end && !manual && music.cfg.loopPlaylist === false) {
            music.playing = false;
            updateTrackUI(false);
            return;
        }
        // skip tracks that already failed to decode
        var pos = music.pos + dir, hops = 0;
        while (hops < n && music.tracks[music.order[((pos % n) + n) % n]]._broken) { pos += dir; hops++; }
        if (hops >= n) { music.playing = false; updateTrackUI(false); return; }
        playIndex(pos);
    }

    function togglePlay() {
        if (!music.engine || !music.audio) { playIndex(music.pos); return; }
        if (music.playing) music.audio.pause();
        else { try { music.audio.play().catch(function () {}); } catch (e) {} }
        // optimistic flip — a real state event will confirm/correct it
        music.playing = !music.playing;
        updateTrackUI(music.playing);
    }

    /* ══════════════════════════════════════════════════════════
       DOCK + MODAL + TABS
       ══════════════════════════════════════════════════════════ */
    var builtTabs = {};
    var activeTab = null;

    function initDock() {
        var mods = C.modules || {};
        if (mods.enabled === false) return; // master switch: no dock at all
        var order = mods.order || ['keyboard', 'updates', 'staff', 'rules'];
        var dock = $('#dock');
        var any = false;
        order.forEach(function (id) {
            if (mods[id] === false) return;
            if (!ICONS[id]) return;
            any = true;
            var b = document.createElement('button');
            b.className = 'dock-item';
            b.innerHTML = ICONS[id] + '<span class="dock-tip">' + L('tabs.' + id) + '</span><span class="dot"></span>';
            b.addEventListener('click', function () { openModal(id); });
            b.dataset.tab = id;
            dock.appendChild(b);
        });
        if (any) dock.hidden = false;
    }

    function openModal(id, force) {
        if (EDITOR && !force) return; // editor: only the panel chips may open modals
        sfx.open();
        activeTab = id;
        FX.paused = true; // particles + parallax off while the sheet is up (perf)
        document.body.classList.add('modal-open');
        $('#modal-root').hidden = false;
        $('#modal-title').textContent = L(id + '.title');
        $('#modal-sub').textContent = L(id + '.subtitle');
        ['keyboard', 'updates', 'staff', 'rules'].forEach(function (t) {
            $('#tab-' + t).hidden = t !== id;
        });
        var items = document.querySelectorAll('.dock-item');
        for (var i = 0; i < items.length; i++) items[i].classList.toggle('active', items[i].dataset.tab === id);
        if (!builtTabs[id]) {
            builtTabs[id] = true;
            if (id === 'keyboard') buildKeyboard();
            if (id === 'updates') buildUpdates();
            if (id === 'staff') buildStaff();
            if (id === 'rules') buildRules();
        }
        if (id === 'keyboard') requestAnimationFrame(sizeKeyboard);
    }

    function closeModal() {
        $('#modal-root').hidden = true;
        activeTab = null;
        FX.paused = false;
        document.body.classList.remove('modal-open');
        var items = document.querySelectorAll('.dock-item');
        for (var i = 0; i < items.length; i++) items[i].classList.remove('active');
    }

    function initModal() {
        $('#modal-close').title = L('close');
        $('#modal-close').addEventListener('click', closeModal);
        $('#modal-backdrop').addEventListener('click', closeModal);
    }

    /* ── keyboard tab ─────────────────────────────────────────── */
    var kb = { binds: {}, cats: {}, filterCat: null, query: '' };
    var AUTO_CAT_COLORS = ['#0A84FF', '#30D158', '#FF9F0A', '#FF453A', '#BF5AF2', '#64D2FF', '#FFD60A'];

    function kbPrepareData() {
        var cfg = C.keyboard || {};
        (cfg.categories || []).forEach(function (c, i) {
            kb.cats[c.id] = { label: c.label || c.id, color: c.color || AUTO_CAT_COLORS[i % AUTO_CAT_COLORS.length] };
        });
        var autoIdx = Object.keys(kb.cats).length;
        (cfg.binds || []).forEach(function (b) {
            if (!b.key || !b.action) return;
            var cat = b.category || 'general';
            if (!kb.cats[cat]) {
                kb.cats[cat] = { label: cat, color: AUTO_CAT_COLORS[autoIdx % AUTO_CAT_COLORS.length] };
                autoIdx++;
            }
            kb.binds[String(b.key).toUpperCase()] = { action: b.action, cat: cat };
        });
    }

    function kbKeyEl(item) {
        var el = document.createElement('div');
        var w = item.w || 1;
        el.className = 'kb-key';
        el.style.width = 'calc(var(--kunit) * ' + w + ' - 6px)';
        el.textContent = item.label != null ? item.label : item.id;
        el.dataset.kid = item.id;
        var bind = kb.binds[item.id];
        if (bind) {
            el.classList.add('bound');
            setColorTiers(el, 'kc', kb.cats[bind.cat].color);
        }
        return el;
    }

    function buildKeyboard() {
        kbPrepareData();
        var layout = window.OXKeyboardLayout;
        var board = $('#kb-board');

        for (var r = 0; r < layout.main.length; r++) {
            var row = document.createElement('div');
            row.className = 'kb-row';
            layout.main[r].forEach(function (item) {
                if (item.sp) {
                    var gap = document.createElement('div');
                    gap.className = 'kb-gap';
                    gap.style.width = 'calc(var(--kunit) * ' + item.sp + ' - 6px)';
                    row.appendChild(gap);
                } else {
                    row.appendChild(kbKeyEl(item));
                }
            });
            // nav cluster column (aligned per-row)
            var navGap = document.createElement('div');
            navGap.className = 'kb-gap';
            navGap.style.width = 'calc(var(--kunit) * 0.5 - 6px)';
            row.appendChild(navGap);
            (layout.nav[r] || []).forEach(function (item) {
                if (item.sp) {
                    var g2 = document.createElement('div');
                    g2.className = 'kb-gap';
                    g2.style.width = 'calc(var(--kunit) * ' + item.sp + ' - 6px)';
                    row.appendChild(g2);
                } else {
                    row.appendChild(kbKeyEl(item));
                }
            });
            row.style.minHeight = '44px';
            board.appendChild(row);
        }

        // mouse
        var kcfg = C.keyboard || {};
        if (kcfg.showMouse !== false) {
            $('#kb-mouse').hidden = false;
            $('#kb-mouse-label').textContent = L('keyboard.mouse');
            var mbtns = document.querySelectorAll('#kb-mouse-fig .m-btn');
            for (var i = 0; i < mbtns.length; i++) {
                var bind = kb.binds[mbtns[i].dataset.kid];
                if (bind) {
                    mbtns[i].classList.add('bound');
                    setColorTiers(mbtns[i], 'kc', kb.cats[bind.cat].color);
                }
            }
        }

        // toolbar
        $('#kb-search').placeholder = L('keyboard.search');
        $('#kb-search').addEventListener('input', function (e) {
            kb.query = e.target.value.toLowerCase().trim();
            kbApplyFilter();
        });
        var cats = $('#kb-cats');
        var allBtn = document.createElement('button');
        allBtn.className = 'kb-cat active';
        allBtn.innerHTML = '<span class="swatch" style="--cat: var(--accent)"></span>' + L('keyboard.all');
        allBtn.addEventListener('click', function () { kb.filterCat = null; kbSyncCatBtns(allBtn); kbApplyFilter(); });
        cats.appendChild(allBtn);
        Object.keys(kb.cats).forEach(function (cid) {
            var c = kb.cats[cid];
            var b = document.createElement('button');
            b.className = 'kb-cat';
            b.style.setProperty('--cat', c.color);
            b.innerHTML = '<span class="swatch"></span>' + c.label;
            b.addEventListener('click', function () { kb.filterCat = cid; kbSyncCatBtns(b); kbApplyFilter(); });
            cats.appendChild(b);
        });

        // legend
        $('#kb-legend-label').textContent = L('keyboard.legend');
        buildLegend();

        // tooltip
        var tip = $('#kb-tooltip');
        document.addEventListener('mousemove', function (e) {
            if (activeTab !== 'keyboard') { tip.hidden = true; return; }
            var keyEl = e.target.closest && e.target.closest('.kb-key.bound, .m-btn.bound');
            if (!keyEl) { tip.hidden = true; return; }
            var bind = kb.binds[keyEl.dataset.kid];
            if (!bind) { tip.hidden = true; return; }
            var cat = kb.cats[bind.cat];
            tip.innerHTML = '<span class="tt-cat">' + cat.label + '</span>' + bind.action;
            setColorTiers(tip, 'kc', cat.color);
            var r = keyEl.getBoundingClientRect();
            tip.style.left = (r.left + r.width / 2) + 'px';
            if (r.top < 100) { // near the viewport top → flip below the key
                tip.style.top = (r.bottom) + 'px';
                tip.style.transform = 'translate(-50%, 12px)';
            } else {
                tip.style.top = r.top + 'px';
                tip.style.transform = '';
            }
            tip.hidden = false;
        });

        addEventListener('resize', sizeKeyboard);
    }

    function kbSyncCatBtns(active) {
        var btns = document.querySelectorAll('.kb-cat');
        for (var i = 0; i < btns.length; i++) btns[i].classList.toggle('active', btns[i] === active);
    }

    function buildLegend() {
        var legend = $('#kb-legend');
        legend.innerHTML = '';
        var count = 0;
        Object.keys(kb.cats).forEach(function (cid) {
            Object.keys(kb.binds).forEach(function (key) {
                var b = kb.binds[key];
                if (b.cat !== cid) return;
                if (kb.filterCat && b.cat !== kb.filterCat) return;
                if (kb.query && b.action.toLowerCase().indexOf(kb.query) === -1 && key.toLowerCase().indexOf(kb.query) === -1) return;
                count++;
                var row = document.createElement('div');
                row.className = 'legend-row';
                setColorTiers(row, 'kc', kb.cats[cid].color);
                row.innerHTML = '<kbd>' + key + '</kbd><span>' + b.action + '</span>';
                legend.appendChild(row);
            });
        });
        if (!count) legend.innerHTML = '<div class="kb-noresults">' + L('keyboard.noResults') + '</div>';
    }

    function kbApplyFilter() {
        var keys = document.querySelectorAll('.kb-key, #kb-mouse-fig .m-btn');
        var filtering = !!(kb.filterCat || kb.query);
        for (var i = 0; i < keys.length; i++) {
            var el = keys[i];
            var bind = kb.binds[el.dataset.kid];
            var match = false;
            if (bind) {
                match = true;
                if (kb.filterCat && bind.cat !== kb.filterCat) match = false;
                if (match && kb.query &&
                    bind.action.toLowerCase().indexOf(kb.query) === -1 &&
                    String(el.dataset.kid).toLowerCase().indexOf(kb.query) === -1) match = false;
            }
            el.classList.toggle('dim', filtering && !match);
        }
        buildLegend();
    }

    function sizeKeyboard() {
        var board = $('#kb-board');
        if (!board || $('#tab-keyboard').hidden) return;
        var totalUnits = 18.5; // 15 main + 0.5 gap + 3 nav
        var kunit = (board.clientWidth + 6) / totalUnits;
        board.style.setProperty('--kunit', kunit + 'px');
    }

    /* ── updates tab ──────────────────────────────────────────── */
    var TAG_COLORS = {
        added: '#30D158', improved: '#0A84FF', fixed: '#64D2FF',
        removed: '#FF453A', balance: '#FF9F0A', security: '#BF5AF2',
    };

    function buildUpdates() {
        var wrap = $('#tab-updates');
        (C.updates || []).forEach(function (u, idx) {
            var entry = document.createElement('article');
            entry.className = 'upd-entry';
            var head = '<div class="upd-head">' +
                '<span class="upd-version">v' + (u.version || '?') + '</span>' +
                (idx === 0 ? '<span class="upd-latest">' + L('updates.latest') + '</span>' : '') +
                '<span class="upd-date">' + (u.date || '') + '</span></div>' +
                (u.title ? '<h3 class="upd-title">' + u.title + '</h3>' : '') +
                (u.banner ? '<img class="upd-banner" src="' + u.banner + '" alt="">' : '');
            var body = (u.changes || []).map(function (ch) {
                var color = TAG_COLORS[ch.type] || '#8E8E93';
                return '<div class="upd-change">' +
                    '<span class="upd-tag" style="--tag:' + color + ';--tag-strong:' + rgba(color, .5) + ';--tag-soft:' + rgba(color, .16) + '">' +
                    L('updates.types.' + ch.type) + '</span><p>' + ch.text + '</p></div>';
            }).join('');
            entry.innerHTML = head + body;
            wrap.appendChild(entry);
        });
    }

    /* ── staff tab (showcase cards) ───────────────────────────── */
    function buildStaff() {
        var wrap = $('#tab-staff');
        var serverLogo = (C.server && C.server.logo) || '';
        (C.staff || []).forEach(function (s) {
            var card = document.createElement('div');
            card.className = 'staff-card';
            setColorTiers(card, 'sc', s.color || '#0A84FF');
            var logo = s.logo || serverLogo;
            var imgSrc = s.image || s.avatar; // `avatar` kept for backwards compat
            var photo = imgSrc
                ? '<div class="staff-photo"><img src="' + imgSrc + '" alt=""></div>'
                : '<div class="staff-photo"><div class="staff-initials">' +
                  ((s.name || s.role || '?').slice(0, 1).toUpperCase()) + '</div></div>';
            card.innerHTML =
                '<div class="staff-head"><div class="staff-id">' +
                '<span class="staff-role">' + (s.role || 'Staff role') + '</span>' +
                '<span class="staff-name">' + (s.name || 'Staff name') + '</span></div>' +
                (logo ? '<img class="staff-logo" src="' + logo + '" alt="">' : '') +
                '</div>' +
                photo + '<p class="staff-description"></p>';
            card.querySelector('.staff-description').textContent = s.description || 'Description';
            wrap.appendChild(card);
        });
    }

    /* ── rules tab ────────────────────────────────────────────── */
    function buildRules() {
        var wrap = $('#tab-rules');
        (C.rules || []).forEach(function (r, i) {
            var row = document.createElement('div');
            row.className = 'rule-row';
            row.innerHTML = '<div class="rule-num">' + (i + 1) + '</div>' +
                '<div class="rule-body"><h3>' + (r.title || '') + '</h3><p>' + (r.text || '') + '</p></div>';
            wrap.appendChild(row);
        });
    }

    /* ══════════════════════════════════════════════════════════
       SOCIALS + TOASTS
       ══════════════════════════════════════════════════════════ */
    function initSocials() {
        var list = C.socials || [];
        if (!list.length) return;
        var wrap = $('#socials');
        list.forEach(function (s) {
            var b = document.createElement('button');
            b.className = 'social-btn glass';
            b.innerHTML = (ICONS[s.icon] || ICONS.web) +
                '<span class="social-tip">' + (s.label || '') + '</span>';
            b.addEventListener('click', function () {
                if (s.copy) copyText(s.copy);
            });
            wrap.appendChild(b);
        });
        wrap.hidden = false;
    }

    function copyText(text) {
        var done = function () { toast(L('socials.copied'), 'check'); };
        if (navigator.clipboard && navigator.clipboard.writeText) {
            navigator.clipboard.writeText(text).then(done).catch(function () { legacyCopy(text); done(); });
        } else {
            legacyCopy(text);
            done();
        }
    }
    function legacyCopy(text) {
        var ta = document.createElement('textarea');
        ta.value = text;
        ta.style.cssText = 'position:fixed;left:-9999px;';
        document.body.appendChild(ta);
        ta.select();
        try { document.execCommand('copy'); } catch (e) {}
        document.body.removeChild(ta);
    }

    function toast(msg, icon) {
        var t = document.createElement('div');
        t.className = 'toast';
        t.innerHTML = (ICONS[icon] || '') + '<span>' + msg + '</span>';
        $('#toast-root').appendChild(t);
        setTimeout(function () { t.classList.add('out'); }, 2600);
        setTimeout(function () { t.remove(); }, 3100);
    }

    /* ══════════════════════════════════════════════════════════
       PROGRESS + READY + ENTER
       ══════════════════════════════════════════════════════════ */
    var prog = {
        target: 0, shown: 0, ready: false, left: false,
        nearDoneSince: 0, lastEvent: Date.now(),
        stages: L('stages'),
    };
    var EL = {}; // cached progress elements (queried every tick otherwise)

    function setStage(txt) {
        if (EL.stageTxt === txt) return;
        EL.stageTxt = txt;
        EL.stage.textContent = txt;
        EL.stage.classList.remove('swap');
        void EL.stage.offsetWidth; // restart the swap animation
        EL.stage.classList.add('swap');
    }

    function renderProgress(v) {
        prog.shown = Math.min(100, v);
        var pctText = Math.floor(prog.shown) + '%';
        EL.pct.textContent = pctText;
        EL.fill.style.width = prog.shown + '%';
        EL.ring.style.setProperty('--p', prog.shown);
        EL.ringPct.textContent = pctText;
        var pcfg = C.progress || {};
        if (pcfg.showStages !== false && Array.isArray(prog.stages) && prog.stages.length) {
            if (!prog.ready) {
                if (prog.shown >= 99.4) {
                    setStage(L('finalizing')); // pinned at ~100%, waiting for the session
                } else {
                    var idx = Math.min(prog.stages.length - 1, Math.floor(prog.shown / 100 * prog.stages.length));
                    setStage(prog.stages[idx]);
                }
            }
        }
    }

    function setShown(v) { renderProgress(Math.max(prog.shown, v)); } // monotonic in real loads

    function initProgress() {
        EL.pct = $('#progress-pct');
        EL.fill = $('#progress-fill');
        EL.ring = $('#ring');
        EL.ringPct = $('#ring-pct');
        EL.stage = $('#status-stage');
        EL.statusPct = $('#status-pct');
        var pcfg = C.progress || {};
        if (pcfg.style === 'ring') $('#ring-wrap').hidden = false;
        if (pcfg.showPercent === false) {
            $('#progress-pct').style.visibility = 'hidden';
            $('#ring-pct').style.visibility = 'hidden';
        }
        if (pcfg.showPercent !== false && pcfg.style === 'minimal') $('#status-pct').hidden = false;
        if (pcfg.showLogLine) $('#progress-log').hidden = false;

        if (EDITOR) return; // the editor drives its own looping fill

        // smoothing loop + fallbacks
        setInterval(function () {
            if (prog.left) return;
            var t = prog.target;
            if (!prog.ready) {
                // gentle idle creep so the bar never looks frozen
                prog.target = Math.min(prog.target + 0.012, Math.max(prog.target, 8));
                // stalled-at-the-end rescue: engine stopped emitting progress
                // events above 90% → creep to 100 so the soft-ready can fire
                if (prog.target > 90 && Date.now() - prog.lastEvent > 10000) {
                    prog.target = Math.min(100, prog.target + 0.06);
                }
                t = prog.target;
            } else {
                t = 100;
            }
            // snap the asymptote so the counter actually reads 100%
            if (prog.ready && (100 - prog.shown) < 0.8) setShown(100);
            else setShown(prog.shown + (t - prog.shown) * 0.06);
            EL.statusPct.textContent = Math.floor(prog.shown) + '%';

            // soft-ready fallback: pinned at ~100% but no signal
            if (!prog.ready && prog.target >= 99.5) {
                if (!prog.nearDoneSince) prog.nearDoneSince = Date.now();
                var softAfter = ((C.advanced && C.advanced.softReadyAfter) || 8) * 1000;
                if (Date.now() - prog.nearDoneSince > softAfter) onReady();
            } else if (prog.target < 99.5) {
                prog.nearDoneSince = 0;
            }
        }, 90);

        // UI-side absolute ceiling
        var maxT = ((C.advanced && C.advanced.maxLoadingTime) || 600) * 1000;
        setTimeout(function () { if (!prog.ready) onReady(); }, maxT);
    }

    function onReady() {
        if (prog.ready) return;
        prog.ready = true;
        document.body.classList.add('load-done');
        setStage(L('ready'));
        var mode = (C.enter && C.enter.mode) || 'button';
        if (mode === 'auto') {
            setTimeout(leave, (C.enter && C.enter.autoDelay) || 1500);
            return;
        }
        $('#status-loading').hidden = true;
        if (mode === 'keypress') {
            var key = ((C.enter && C.enter.key) || 'SPACE').toUpperCase();
            $('#enter-keyhint-text').innerHTML = L('pressToEnter', { key: '<kbd>' + key + '</kbd>' });
            $('#enter-keyhint').hidden = false;
        } else {
            $('#enter-label').textContent = L('enter');
            $('#enter-btn').hidden = false;
        }
    }

    function keyMatches(e, want) {
        want = String(want || 'SPACE').toUpperCase();
        var code = e.code || '';
        if (want === 'SPACE') return code === 'Space';
        if (want === 'ENTER') return code === 'Enter';
        if (/^F\d{1,2}$/.test(want)) return code === want;
        if (/^[A-Z]$/.test(want)) return code === 'Key' + want;
        if (/^\d$/.test(want)) return code === 'Digit' + want;
        return code.toUpperCase() === want;
    }

    function leave() {
        // preview & editor never leave through the load flow — the test
        // holds at 100% and only ESC closes it
        if (TEST || EDITOR) return;
        if (prog.left) return;
        prog.left = true;
        sfx.enter();
        document.body.classList.add('leaving');
        // fade the music out with the visuals
        var v0 = music.vol, steps = 14, i = 0;
        var fade = setInterval(function () {
            i++;
            engineSetVolume(Math.max(0, Math.round(v0 * (1 - i / steps))));
            if (i >= steps) clearInterval(fade);
        }, 55);
        // Retry until the client acknowledges — the callback may not be
        // registered yet if client.lua is still booting (soft-ready path),
        // and a lost one-shot fetch would strand the player until the
        // Lua watchdog. ShutdownLoadingScreenNui is idempotent, so
        // repeating is safe.
        setTimeout(function sendDone() {
            var name = TEST ? 'testClose' : 'loadingDone';
            fetch('https://' + RES + '/' + name, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: '{}',
            }).then(function (r) {
                if (!r.ok) throw new Error('nui-cb-' + r.status);
            }).catch(function () {
                setTimeout(sendDone, 2000);
            });
        }, 950);
    }

    /* ── game events (real mode) ──────────────────────────────── */
    function initGameEvents() {
        window.addEventListener('message', function (e) {
            var d = e.data || {};
            if (d.eventName === 'loadProgress' && typeof d.loadFraction === 'number') {
                prog.target = Math.max(prog.target, d.loadFraction * 100);
                prog.lastEvent = Date.now();
            } else if (d.eventName === 'loadingReady') {
                prog.target = 100;
                onReady();
            } else if (d.eventName === 'onLogLine' && d.message) {
                $('#progress-log').textContent = d.message;
            } else if (d.eventName === 'layout') {
                onRemoteLayout(d.layout || null); // saved layout pushed by client.lua
            }
        });
    }

    /* ── simulated load (/loadingtest & /loadingeditor) ───────── */
    function initTestMode() {
        document.body.classList.add('test-mode');

        var dur = Math.max(4, (C.test && C.test.duration) || 18) * 1000;
        var t0 = Date.now();
        var fakeLogs = [
            'Mounting resource packs…',
            'streaming @maps/downtown_props.ytyp',
            'Initializing session with policy…',
            'streaming @vehicles/oxlyn_pack.rpf',
            'Registering archetypes (4,812)…',
            'Populating traffic & scenarios…',
            'Warming shader cache…',
        ];
        var li = 0;
        var logTimer = setInterval(function () {
            $('#progress-log').textContent = fakeLogs[li % fakeLogs.length];
            li++;
        }, 1400);

        if (EDITOR) {
            // endless looping fill so the layout can be tuned calmly
            setInterval(function () {
                var f = ((Date.now() - t0) % dur) / dur;
                renderProgress(f * 100);
                EL.statusPct.textContent = Math.floor(f * 100) + '%';
            }, 100);
            return;
        }

        var sim = setInterval(function () {
            var f = Math.min(1, (Date.now() - t0) / dur);
            // organic pacing: fast start, brief plateau, sprint finish
            var eased = f < 0.75 ? f * 0.82 / 0.75 : 0.82 + (f - 0.75) * 0.18 / 0.25;
            prog.target = Math.max(prog.target, eased * 100);
            if (f >= 1) {
                clearInterval(sim);
                clearInterval(logTimer);
                prog.target = 100;
                onReady(); // holds at 100% / READY — only ESC closes the preview
            }
        }, 100);
    }

    /* ══════════════════════════════════════════════════════════
       LAYOUT ENGINE + /loadingeditor
       Saved layouts move/scale whole UI blocks. Offsets are stored
       in vw/vh so they hold on every resolution.
       ══════════════════════════════════════════════════════════ */
    var EDITABLE = {
        brand: '#tb-brand', clock: '#tb-clock', heroCore: '#hero-core',
        tips: '#tips', player: '#player', dock: '#dock', socials: '#socials',
        progress: '#progress-zone', ring: '#ring-wrap',
    };
    // modal panels: design-only (variant, no position/scale)
    var PANELS = {
        updates: '#tab-updates', keyboard: '#tab-keyboard',
        staff: '#tab-staff', rules: '#tab-rules',
    };
    var DESIGNABLE = {};
    Object.keys(EDITABLE).forEach(function (k) { DESIGNABLE[k] = EDITABLE[k]; });
    Object.keys(PANELS).forEach(function (k) { DESIGNABLE[k] = PANELS[k]; });

    /* Per-element design variants (first entry = factory default) */
    var VARIANTS = {
        heroCore: ['grand', 'compact', 'left'],
        brand:    ['pill', 'clean'],
        clock:    ['pill', 'minimal'],
        tips:     ['pill', 'clean', 'card'],
        player:   ['glass', 'vinyl', 'compact'],
        dock:     ['icons', 'labels', 'compact'],
        socials:  ['circles', 'pills', 'row'],
        progress: ['liquid', 'slim', 'bold', 'segmented'],
        updates:  ['timeline', 'cards', 'terminal'],
        keyboard: ['glass', 'carbon', 'neon'],
        staff:    ['showcase', 'roster'],
        rules:    ['list', 'cards'],
    };

    // base transforms that MUST be preserved when composing offsets
    var BASE_T = { dock: 'translateX(-50%) ', ring: 'translateX(-50%) ' };
    var layout = { version: 1, items: {} };

    function applyItem(k) {
        var el = $(DESIGNABLE[k]);
        if (!el) return;
        var it = layout.items[k];
        // design variant → v-<name> class (default = no class)
        var cls = el.className.split(/\s+/).filter(function (c) { return c.indexOf('v-') !== 0 && c !== ''; });
        if (it && it.v && VARIANTS[k] && VARIANTS[k].indexOf(it.v) > 0) cls.push('v-' + it.v);
        el.className = cls.join(' ');
        if (!EDITABLE[k]) return; // panels have no position
        if (!it) { el.style.transform = ''; return; }
        el.style.animation = 'none'; // entrance keyframes (fill:both) would override the transform
        el.style.transform = (BASE_T[k] || '') +
            'translate(' + (it.x || 0) + 'vw,' + (it.y || 0) + 'vh) scale(' + (it.s != null ? it.s : 1) + ')';
    }

    function applyLayout(l) {
        if (!l || typeof l !== 'object' || typeof l.items !== 'object') return;
        // Lua json.encode turns an EMPTY items table into [] — if that Array
        // became our working map, every future save would serialize to {}
        // (JSON.stringify drops string keys on arrays) and silently wipe edits.
        var items = (l.items && !Array.isArray(l.items)) ? l.items : {};
        var theme = (l.theme && typeof l.theme === 'object' && !Array.isArray(l.theme)) ? l.theme : null;
        layout = { version: 1, items: items };
        if (theme) layout.theme = theme;
        Object.keys(DESIGNABLE).forEach(applyItem);
        applyThemeOverride(theme);
        if (EDITOR) { try { edSyncThemeUI(); edSelect(ed.sel); } catch (e) {} }
    }

    /* ── getting the saved layout ─────────────────────────────────
       Two independent channels, whichever answers first wins:
         • PUSH — client.lua forwards the server's layout as soon as it
           has it (real loading screen: SendLoadingScreenMessage;
           preview/editor: through the ui_page shell as 'oxlyn:init').
         • POLL — we ask client.lua ourselves ('getLayout' NUI callback)
           every 1.5 s until it answers with known=true. Covers the case
           where the push happened before this page was listening, or
           client.lua was not running yet when we booted. */
    var LAYOUT_STATE = { received: false, polls: 0 };
    function emptyLayout() { return { version: 1, items: {} }; }

    function onRemoteLayout(l) {
        LAYOUT_STATE.received = true;
        if (EDITOR && ed.dirty && !ed.awaiting) return; // never clobber unsaved edits
        applyLayout(l || emptyLayout());
        if (ed.awaiting) { // the server's broadcast IS the save/reset confirmation
            var what = ed.awaiting;
            ed.awaiting = null;
            ed.dirty = false;
            clearTimeout(ed.ackTimer);
            toast(L(what === 'reset' ? 'editor.resetDone' : 'editor.saved'), 'check');
        }
    }

    function pollLayout() {
        if (LAYOUT_STATE.received || LAYOUT_STATE.polls >= 40) return;
        LAYOUT_STATE.polls++;
        CBJ('getLayout').then(function (r) {
            if (LAYOUT_STATE.received) return;
            if (r && r.known) onRemoteLayout(r.layout || null);
            else setTimeout(pollLayout, 1500);
        }).catch(function () { setTimeout(pollLayout, 1500); });
    }

    // layout handed over by the ui_page shell (/loadingtest & /loadingeditor)
    window.addEventListener('message', function (e) {
        var d = e.data || {};
        if (d.action !== 'oxlyn:init') return;
        if (d.known) onRemoteLayout(d.layout || null);
        else if (d.layout) onRemoteLayout(d.layout);
    });

    var ed = { sel: null, drag: null, dirty: false, awaiting: null, ackTimer: null };

    function edItem(k) {
        if (!layout.items[k]) layout.items[k] = { x: 0, y: 0, s: 1 };
        return layout.items[k];
    }

    function edAwait(what) {
        ed.awaiting = what;
        clearTimeout(ed.ackTimer);
        ed.ackTimer = setTimeout(edFail, 6000); // no broadcast came back → say so
    }
    function edFail() {
        if (!ed.awaiting) return;
        ed.awaiting = null;
        clearTimeout(ed.ackTimer);
        toast(L('editor.saveFailed'), 'note');
    }

    function edSelect(k) {
        ed.sel = k;
        var els = document.querySelectorAll('[data-edit]');
        for (var i = 0; i < els.length; i++) {
            els[i].classList.toggle('ed-selected', !!k && els[i].dataset.edit === k);
        }
        var chips = document.querySelectorAll('.ed-chip');
        for (var j = 0; j < chips.length; j++) {
            chips[j].classList.toggle('active', !!k && chips[j].dataset.k === k);
        }
        $('#ed-sel-name').textContent = k ? L('editor.el.' + k) : L('editor.none');
        // panels have no position/scale — hide those controls for them
        var positional = !!(k && EDITABLE[k]);
        $('#ed-scale').style.display = positional ? '' : 'none';
        $('#ed-reset').style.display = k ? '' : 'none';
        edSyncScale();
        buildVariantChips(k);
    }

    function buildVariantChips(k) {
        var wrap = $('#ed-variants');
        var list = k && VARIANTS[k];
        if (!list) { wrap.hidden = true; return; }
        wrap.hidden = false;
        $('#ed-variants-label').textContent = L('editor.design');
        var host = $('#ed-variant-list');
        host.innerHTML = '';
        var current = (layout.items[k] && layout.items[k].v) || list[0];
        list.forEach(function (v) {
            var b = document.createElement('button');
            b.className = 'ed-var' + (v === current ? ' active' : '');
            b.textContent = v;
            b.addEventListener('click', function () { setVariant(k, v); });
            host.appendChild(b);
        });
    }

    function setVariant(k, v) {
        var it = edItem(k);
        if (v === VARIANTS[k][0]) delete it.v; // factory default
        else it.v = v;
        ed.dirty = true;
        applyItem(k);
        buildVariantChips(k);
        sfx.click();
    }

    /* ── editor theme picker (presets + custom accent) ────────── */
    var PRESET_ORDER = ['liquid-dark', 'liquid-light', 'aurora', 'midnight', 'crimson', 'emerald', 'gold', 'violet'];

    function setThemeOverride(patch) {
        if (patch) {
            layout.theme = Object.assign({}, layout.theme || {}, patch);
            if (patch.preset) delete layout.theme.accent; // preset click = clean palette
        } else {
            delete layout.theme;
        }
        ed.dirty = true;
        applyThemeOverride(layout.theme || null);
        edSyncThemeUI();
        sfx.click();
    }

    function edSyncThemeUI() {
        var th = layout.theme || {};
        var sws = document.querySelectorAll('.ed-swatch');
        for (var i = 0; i < sws.length; i++) {
            sws[i].classList.toggle('active', !!th.preset && sws[i].dataset.preset === th.preset && !th.accent);
        }
        var input = $('#ed-theme-custom');
        var cur = th.accent || (th.preset && PRESETS[th.preset] && PRESETS[th.preset].accent) || (THEME_BASE && THEME_BASE.accent) || '#0A84FF';
        try { input.value = cur; } catch (e) {}
        input.classList.toggle('active', !!th.accent);
    }

    function buildThemeRow() {
        $('#ed-theme-label').textContent = L('editor.theme');
        $('#ed-theme-reset').textContent = L('editor.themeReset');
        var host = $('#ed-theme-swatches');
        PRESET_ORDER.forEach(function (name) {
            var p = PRESETS[name];
            if (!p) return;
            var b = document.createElement('button');
            b.className = 'ed-swatch';
            b.dataset.preset = name;
            b.title = name;
            b.style.background = p.accent;
            if (p.light) b.classList.add('light');
            b.addEventListener('click', function () { setThemeOverride({ preset: name }); });
            host.appendChild(b);
        });
        $('#ed-theme-custom').addEventListener('input', function (e) {
            setThemeOverride({ accent: e.target.value });
        });
        $('#ed-theme-reset').addEventListener('click', function () { setThemeOverride(null); });
        edSyncThemeUI();
    }

    function edSyncScale() {
        var s = (ed.sel && layout.items[ed.sel]) ? (layout.items[ed.sel].s || 1) : 1;
        $('#ed-s-val').textContent = Math.round(s * 100) + '%';
    }

    function edSetScale(k, s) {
        edItem(k).s = Math.min(2.5, Math.max(0.4, s));
        ed.dirty = true;
        applyItem(k);
        edSyncScale();
    }

    /* tag every movable element that is actually on screen + rebuild the
       picker chips (called again when the music player appears/disappears
       after its files were probed) */
    function edSyncTargets() {
        Object.keys(EDITABLE).forEach(function (k) {
            var el = $(EDITABLE[k]);
            if (!el) return;
            if (el.hidden) delete el.dataset.edit; else el.dataset.edit = k;
        });
        var chipHost = $('#ed-elements');
        chipHost.innerHTML = '';
        var chipOrder = ['heroCore', 'brand', 'clock', 'tips', 'player', 'dock', 'socials',
            'progress', 'ring', 'updates', 'keyboard', 'staff', 'rules'];
        chipOrder.forEach(function (k) {
            if (!DESIGNABLE[k]) return;
            var el = $(DESIGNABLE[k]);
            if (EDITABLE[k] && (!el || el.hidden)) return; // hidden movable element
            var chip = document.createElement('button');
            chip.className = 'ed-chip' + (ed.sel === k ? ' active' : '');
            chip.dataset.k = k;
            chip.textContent = L('editor.el.' + k);
            chip.addEventListener('click', function () {
                edSelect(k);
                if (PANELS[k]) openModal(k, true); // show the panel being styled
                else if (activeTab) closeModal();
            });
            chipHost.appendChild(chip);
        });
        if (ed.sel && EDITABLE[ed.sel] && !$(EDITABLE[ed.sel]).dataset.edit) edSelect(null);
    }

    function initEditor() {
        document.body.classList.add('editor-on');
        var panel = $('#editor-panel');
        panel.hidden = false;
        $('#ed-title').textContent = L('editor.title');
        $('#ed-hint').textContent = L('editor.hint');
        $('#ed-sel-name').textContent = L('editor.none');
        $('#ed-reset').textContent = L('editor.reset');
        $('#ed-reset-all').textContent = L('editor.resetAll');
        $('#ed-save').textContent = L('editor.save');
        $('#ed-exit').textContent = L('editor.exit');

        // movable elements get tagged + the picker chips (elements + the four modal panels)
        edSyncTargets();

        document.addEventListener('pointerdown', function (e) {
            if (e.target.closest && e.target.closest('#editor-panel')) return;
            var t = e.target.closest && e.target.closest('[data-edit]');
            if (!t) return;
            e.preventDefault();
            var k = t.dataset.edit;
            edSelect(k);
            var it = edItem(k);
            ed.drag = { k: k, sx: e.clientX, sy: e.clientY, ox: it.x || 0, oy: it.y || 0 };
        }, true);

        document.addEventListener('pointermove', function (e) {
            if (!ed.drag) return;
            var it = edItem(ed.drag.k);
            it.x = ed.drag.ox + (e.clientX - ed.drag.sx) / innerWidth * 100;
            it.y = ed.drag.oy + (e.clientY - ed.drag.sy) / innerHeight * 100;
            ed.dirty = true;
            applyItem(ed.drag.k);
        });
        document.addEventListener('pointerup', function () { ed.drag = null; });

        document.addEventListener('wheel', function (e) {
            // never hijack the wheel inside the editor panel or an open modal
            // (panels must keep native scrolling while being styled)
            if (e.target.closest && (e.target.closest('#editor-panel') || e.target.closest('#modal'))) return;
            var t = e.target.closest && e.target.closest('[data-edit]');
            // scale only positional elements — panel selections have no size
            var k = (t && t.dataset.edit) || (EDITABLE[ed.sel] ? ed.sel : null);
            if (!k) return;
            e.preventDefault();
            edSetScale(k, (edItem(k).s || 1) + (e.deltaY > 0 ? -0.05 : 0.05));
        }, { passive: false });

        $('#ed-s-minus').addEventListener('click', function () {
            if (ed.sel) edSetScale(ed.sel, (edItem(ed.sel).s || 1) - 0.05);
        });
        $('#ed-s-plus').addEventListener('click', function () {
            if (ed.sel) edSetScale(ed.sel, (edItem(ed.sel).s || 1) + 0.05);
        });
        $('#ed-reset').addEventListener('click', function () {
            if (!ed.sel) return;
            delete layout.items[ed.sel];
            ed.dirty = true;
            applyItem(ed.sel);
            edSyncScale();
            buildVariantChips(ed.sel);
        });
        $('#ed-reset-all').addEventListener('click', function () {
            layout.items = {};
            delete layout.theme;
            Object.keys(DESIGNABLE).forEach(applyItem); // panels too — clears v-* classes
            applyThemeOverride(null);
            edSyncThemeUI();
            edSelect(null);
            // the server wipes the stored layout and broadcasts the empty one —
            // that broadcast is the confirmation toast
            edAwait('reset');
            CBJ('resetLayout').catch(edFail);
        });
        $('#ed-save').addEventListener('click', function () {
            // confirmed only when the server's broadcast comes back (see onRemoteLayout)
            edAwait('save');
            CBJ('saveLayout', { layout: layout }).then(function (r) {
                if (!r || r.ok === false) edFail();
            }).catch(edFail);
        });
        $('#ed-exit').addEventListener('click', function () { CB('testClose'); });

        buildThemeRow();

        // the editor panel itself is draggable by its header (move it out
        // of the way of whatever you're editing)
        var head = $('#ed-head');
        head.style.cursor = 'grab';
        head.addEventListener('pointerdown', function (e) {
            e.preventDefault();
            e.stopPropagation();
            var pn = $('#editor-panel');
            pn.style.animation = 'none'; // edIn's fill:both would override inline transform
            var r = pn.getBoundingClientRect();
            var ox = e.clientX - r.left, oy = e.clientY - r.top;
            var move = function (ev) {
                pn.style.left = Math.max(6, Math.min(innerWidth - r.width - 6, ev.clientX - ox)) + 'px';
                pn.style.top = Math.max(6, Math.min(innerHeight - 80, ev.clientY - oy)) + 'px';
                pn.style.transform = 'none';
            };
            var up = function () {
                document.removeEventListener('pointermove', move);
                document.removeEventListener('pointerup', up);
            };
            document.addEventListener('pointermove', move);
            document.addEventListener('pointerup', up);
        });

        edSelect(null); // normalize the panel state (hides scale/design rows)
    }

    /* ── global keys ──────────────────────────────────────────── */
    /* SPACE (or background.video.muteKey) / the top-bar button mutes the background video */
    function videoMuteEnabled() {
        var cfg = (BG && BG.video) || {};
        var v = $('#bg-video');
        return !!(v && !v.hidden && cfg.sound === true && cfg.muteKey !== false);
    }
    function syncMuteIcon() {
        var btn = $('#tb-mute'), v = $('#bg-video');
        if (!btn || !v) return;
        btn.hidden = !videoMuteEnabled();
        $('#tb-mute-on').style.display = v.muted ? 'none' : '';
        $('#tb-mute-off').style.display = v.muted ? '' : 'none';
        btn.classList.toggle('is-muted', v.muted);
    }
    function flipVideoMute() {
        if (!videoMuteEnabled()) return;
        var v = $('#bg-video');
        videoUserMuted = !v.muted;
        v.muted = videoUserMuted;
        if (!videoUserMuted && v.paused) { try { v.play().catch(function () {}); } catch (err) {} }
        syncMuteIcon();
        toast(L(videoUserMuted ? 'videoMuted' : 'videoUnmuted'), 'note');
    }
    function toggleVideoMute(e) {
        var cfg = (BG && BG.video) || {};
        if (e.repeat || !keyMatches(e, cfg.muteKey || 'SPACE')) return;
        var t = e.target;
        if (t && (t.tagName === 'INPUT' || t.tagName === 'TEXTAREA' || t.isContentEditable)) return;
        if (!videoMuteEnabled()) return;
        e.preventDefault(); // stop SPACE from also "clicking" a focused button
        flipVideoMute();
    }
    function initMuteButton() {
        var btn = $('#tb-mute'), v = $('#bg-video');
        if (!btn || !v) return;
        var cfg = (BG && BG.video) || {};
        $('#tb-mute-key').textContent = String(cfg.muteKey || 'SPACE').toUpperCase();
        btn.addEventListener('click', function (e) { e.currentTarget.blur(); flipVideoMute(); });
        // autoplay rules / fallbacks change mute or visibility on their own → keep the icon honest
        ['volumechange', 'playing', 'emptied', 'error'].forEach(function (ev) { v.addEventListener(ev, syncMuteIcon); });
        syncMuteIcon();
    }

    function initKeys() {
        document.addEventListener('keydown', function (e) {
            if (e.code === 'Escape') {
                if (activeTab) { closeModal(); return; }
                if (TEST) CB('testClose');
                return;
            }
            if (prog.ready && !prog.left && (C.enter && C.enter.mode) === 'keypress' && !activeTab) {
                if (keyMatches(e, C.enter.key)) { leave(); return; }
            }
            toggleVideoMute(e);
        });
        $('#enter-btn').addEventListener('click', leave);
    }

    /* ══════════════════════════════════════════════════════════
       BOOT
       ══════════════════════════════════════════════════════════ */
    safe('theme', applyTheme);
    safe('identity', initIdentity);
    safe('clock', initClock);
    safe('tips', initTips);
    safe('background', initBackground);
    safe('muteButton', initMuteButton);
    safe('effects', initEffects);
    safe('music', initMusic);
    safe('dock', initDock);
    safe('modal', initModal);
    safe('socials', initSocials);
    safe('progress', initProgress);
    safe('keys', initKeys);
    if (TEST) safe('test-mode', initTestMode);
    else safe('game-events', initGameEvents);
    if (EDITOR) safe('editor', initEditor);
    safe('layout', pollLayout); // saved editor layout (colors, positions, designs)
})();
