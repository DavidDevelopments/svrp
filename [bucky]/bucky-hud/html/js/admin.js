'use strict';
// ==================== BUCKY HUD - SERVER SETTINGS WINDOW (/hudsettings) ==================== //
// Admin only (the server checks). Same look as the player's HUD menu: tabs down the side, one plain row
// per setting. Every change is saved for the whole server as it is made. Uses app.js's helpers.

const Adm = { tabs: [], tab: 0, sure: null, sureT: null, savedT: null };

function admTab() { return Adm.tabs[Adm.tab]; }

function admDecimals(step) {
    const s = String(step);
    return s.includes('.') ? s.split('.')[1].length : 0;
}

function admRow(t, f) {
    const v = t.values[f.id];
    const head = `<div class="mn-lbl"><b>${esc(f.label)}</b>${f.hint ? `<small>${esc(f.hint)}</small>` : ''}</div>`;
    const id = esc(f.id);
    if (f.type === 'bool') {
        return `<div class="mn-row">${head}<button class="tog ${v ? 'on' : ''}" data-ad="${id}"><i></i></button></div>`;
    }
    if (f.type === 'choice') {
        const many = f.options.length > 4;
        const seg = `<div class="seg${many ? ' ad-wrap' : ''}" data-ad="${id}">${f.options.map(([o, l]) => `<button data-v="${esc(o)}" class="${v === o ? 'on' : ''}">${esc(l)}</button>`).join('')}</div>`;
        return `<div class="mn-row${many ? ' col' : ''}">${head}${seg}</div>`;
    }
    if (f.type === 'number') {
        const sc = f.scale || 1, dp = Math.max(0, admDecimals(f.step) - Math.round(Math.log10(sc)));
        const shown = (+v * sc).toFixed(dp);
        return `<div class="mn-row">${head}<div class="rng"><input type="range" data-ad="${id}" data-sc="${sc}" data-dp="${dp}" data-u="${esc(f.unit || '')}" min="${f.min * sc}" max="${f.max * sc}" step="${f.step * sc}" value="${shown}"><output>${shown}${esc(f.unit || '')}</output></div></div>`;
    }
    if (f.type === 'color') {
        const base = f.swatches || ACCENTS, list = base.includes(v) ? base : base.concat([v]);
        return `<div class="mn-row">${head}<div class="swatches" data-ad="${id}">${list.map(c => `<button data-v="${c}" style="--sw:${c}" class="${v === c ? 'on' : ''}"></button>`).join('')}</div></div>`;
    }
    if (f.type === 'layout') {
        const n = v && typeof v === 'object' ? Object.keys(v).length : 0;
        const what = n ? `${n} part${n === 1 ? '' : 's'} placed` : 'The default spots';
        return `<div class="mn-row"><div class="mn-lbl"><b>${esc(f.label)}</b><small>${what}${f.hint ? ' · ' + esc(f.hint) : ''}</small></div><div style="display:flex;gap:.5rem;"><button class="mn-btn sm" data-adlayout="mine" data-id="${id}">Use mine</button><button class="mn-btn sm" data-adlayout="clear" data-id="${id}">Clear</button></div></div>`;
    }
    return '';
}

function admRender() {
    const m = $('#admin'), t = admTab();
    if (!t) return;
    m.querySelectorAll('aside .nav').forEach((b, i) => flag(b, 'on', i === Adm.tab));
    setText(m.querySelector('header h2'), t.title);
    const sure = a => Adm.sure === a;
    m.querySelector('.ad-acts').innerHTML =
        (t.push ? `<button class="mn-btn${sure('push') ? ' solid' : ''}" data-adact="push">${icon('users')}${sure('push') ? 'Sure? Press again' : 'Give everyone these'}</button>` : '')
        + `<button class="mn-btn${sure('reset') ? ' warn' : ''}" data-adact="reset">${icon('reset')}${sure('reset') ? 'Sure? Press again' : 'Back to config.lua'}</button>`;
    const rows = t.fields.filter(f => !f.when || t.values[f.when] !== false).map(f => admRow(t, f)).join('');
    m.querySelector('.mn-body').innerHTML = (t.note ? `<div class="mn-row"><div class="mn-lbl"><small>${esc(t.note)}</small></div></div>` : '') + rows;
}

function admSaved(text) {
    const el = $('#admin .ad-saved');
    setText(el, text || 'Saved for everyone');
    flag(el, 'on', true);
    clearTimeout(Adm.savedT);
    Adm.savedT = setTimeout(() => flag(el, 'on', false), 1800);
}

function admSet(id, value) {
    const t = admTab();
    t.values[id] = value;
    admRender();
    post('adminSet', { tab: t.id, id, value });
    admSaved();
}

// Destructive buttons ask once more on the same button
function admSure(act, run) {
    if (Adm.sure === act) {
        Adm.sure = null;
        clearTimeout(Adm.sureT);
        run();
    } else {
        Adm.sure = act;
        clearTimeout(Adm.sureT);
        Adm.sureT = setTimeout(() => { Adm.sure = null; admRender(); }, 3000);
    }
    admRender();
}

function admBuild() {
    const m = $('#admin');
    m.innerHTML = `<div class="mn">
        <aside><div class="mn-logo"><i></i></div>${Adm.tabs.map((t, i) => `<button class="nav" data-adtab="${i}">${icon(t.icon || 'sliders')}<span>${esc(t.title)}</span></button>`).join('')}</aside>
        <main>
            <header><div class="ad-title"><h2></h2><small>Server settings · for every player</small></div><div class="mn-actions">
                <span class="ad-saved"></span><span class="ad-acts"></span>
                <button class="mn-x" data-adact="close">${icon('x')}</button>
            </div></header>
            <section class="mn-body"></section>
        </main>
    </div>`;
}

function admClose() {
    $('#admin').classList.remove('on');
    Adm.sure = null;
    post('adminClose');
}

$('#admin').addEventListener('click', e => {
    const tab = e.target.closest('[data-adtab]');
    if (tab) {
        Adm.tab = +tab.dataset.adtab;
        Adm.sure = null;
        return admRender();
    }
    const act = e.target.closest('[data-adact]');
    if (act) {
        const a = act.dataset.adact, t = admTab();
        if (a === 'close') return admClose();
        if (a === 'reset') return admSure('reset', () => { post('adminSet', { tab: t.id, reset: true }); admSaved('Back to config.lua'); });
        if (a === 'push') return admSure('push', () => { post('adminPush'); admSaved('Given to every player'); });
        return;
    }
    // Layout: the admin's own arrangement (Edit layout) becomes the one new players start with
    const lay = e.target.closest('[data-adlayout]');
    if (lay) {
        const mine = lay.dataset.adlayout === 'mine' && state.settings && state.settings.layout;
        return admSet(lay.dataset.id, mine && !Array.isArray(mine) ? JSON.parse(JSON.stringify(mine)) : {});
    }
    const tog = e.target.closest('.tog[data-ad]');
    if (tog) return admSet(tog.dataset.ad, !admTab().values[tog.dataset.ad]);
    const opt = e.target.closest('[data-v]');
    if (opt && opt.parentElement.dataset.ad) admSet(opt.parentElement.dataset.ad, opt.dataset.v);
});

// Sliders show the number as they move and save once let go
$('#admin').addEventListener('input', e => {
    const r = e.target;
    if (r.type === 'range' && r.dataset.ad) r.nextElementSibling.textContent = (+r.value).toFixed(+r.dataset.dp) + r.dataset.u;
});
$('#admin').addEventListener('change', e => {
    const r = e.target;
    if (r.type === 'range' && r.dataset.ad) admSet(r.dataset.ad, +r.value / +r.dataset.sc);
});

addEventListener('keydown', e => {
    if (e.key === 'Escape' && $('#admin').classList.contains('on')) admClose();
});

handlers.admin = d => {
    if (!d.open) return admClose();
    const keep = admTab() && admTab().id;
    Adm.tabs = Array.isArray(d.tabs) ? d.tabs : [];
    // An empty Lua table arrives as []
    Adm.tabs.forEach(t => { t.values = t.values && !Array.isArray(t.values) ? t.values : {}; t.fields = t.fields || []; });
    const again = Adm.tabs.findIndex(t => t.id === keep);
    Adm.tab = again >= 0 ? again : (d.refresh ? Adm.tab : 0);
    if (Adm.tab >= Adm.tabs.length) Adm.tab = 0;
    if (!d.refresh || !$('#admin .mn')) admBuild();
    else if ($('#admin aside').children.length !== Adm.tabs.length + 1) admBuild();
    $('#admin').classList.add('on');
    admRender();
};
