const RES = typeof GetParentResourceName === 'function' ? GetParentResourceName() : 'vision-rental';
const $ = (s) => document.querySelector(s);

const CAR_ICON = '<svg viewBox="0 0 24 24"><path d="M5 11l1.5-4.5A2 2 0 0 1 8.4 5h7.2a2 2 0 0 1 1.9 1.5L19 11m-14 0h14m-14 0a2 2 0 0 0-2 2v3h2m14-5a2 2 0 0 1 2 2v3h-2M5 16v2m14-2v2M7.5 14h.01M16.5 14h.01"/></svg>';
const esc = (s) => String(s ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));

async function post(name, data = {}) {
    try {
        const r = await fetch(`https://${RES}/${name}`, { method: 'POST', headers: { 'Content-Type': 'application/json; charset=UTF-8' }, body: JSON.stringify(data) });
        return await r.json();
    } catch (e) { return { ok: false, msg: 'Request failed' }; }
}

const money = (n, cur = '$') => cur + Math.round(Number(n) || 0).toLocaleString('en-US');
const imgFor = (v) => (v.image ? v.image : `https://docs.fivem.net/vehicles/${encodeURIComponent(v.model)}.webp`);
const imgTag = (v) => `<img src="${esc(imgFor(v))}" onerror="this.outerHTML='<div class=&quot;noimg&quot;>${CAR_ICON.replace(/"/g, '&quot;')}</div>'">`;
const dist = (a, b) => Math.hypot(a.x - b.x, a.y - b.y, a.z - b.z);

/* ================= toasts / modal ================= */
function toast(msg, type = 'info') {
    const titles = { success: 'Success', error: 'Error', warning: 'Warning', info: 'Rental' };
    const el = document.createElement('div');
    el.className = `toast ${type}`;
    el.innerHTML = `<div><div class="t-title">${titles[type] || 'Rental'}</div>${esc(msg)}</div>`;
    $('#toasts').appendChild(el);
    setTimeout(() => { el.classList.add('out'); setTimeout(() => el.remove(), 300); }, 4500);
}

function confirmModal(title, text, okLabel = 'Delete') {
    return new Promise((resolve) => {
        $('#m-title').textContent = title;
        $('#m-text').textContent = text;
        $('#m-ok').textContent = okLabel;
        $('#modal').classList.remove('hidden');
        const done = (v) => { $('#modal').classList.add('hidden'); $('#m-ok').onclick = $('#m-cancel').onclick = null; resolve(v); };
        $('#m-ok').onclick = () => done(true);
        $('#m-cancel').onclick = () => done(false);
    });
}

function closeAll(notify = true) {
    $('#creator').classList.add('hidden');
    $('#modal').classList.add('hidden');
    if (notify) post('close');
}

document.querySelectorAll('[data-close]').forEach((b) => b.addEventListener('click', () => closeAll()));
document.addEventListener('keyup', (e) => {
    if (e.key !== 'Escape') return;
    if (!$('#modal').classList.contains('hidden')) { $('#m-cancel').click(); return; }
    if (!$('#creator').classList.contains('hidden')) closeAll();
});

/* =====================================================
   CREATOR
   ===================================================== */
const C = { stations: [], categories: [], colors: [], tabletTypes: [], defaults: {}, currency: '$', maxDist: 20, modelMode: false, selected: null, tab: 'details', draft: null, vehDraft: null, busy: false };

function newDraft() {
    const d = C.defaults;
    return { id: null, name: '', capsule: null, tablet: null, side: d.side || 'left', tabletType: d.tabletType, clerkPed: d.clerkPed, color: d.color, blipSprite: d.blipSprite, blipColor: d.blipColor, showBlip: true, enabled: true };
}

function openCreator(d) {
    C.stations = d.stations || [];
    C.categories = d.categories || [];
    C.colors = d.colors || [];
    C.tabletTypes = d.tabletTypes || [];
    C.defaults = d.defaults || {};
    C.currency = d.currency || '$';
    C.maxDist = d.maxTabletDistance || 20;
    C.modelMode = !!d.modelMode;
    if (C.selected !== null && C.selected !== 'new' && !C.stations.find((l) => l.id === C.selected)) C.selected = null;
    if (C.selected === null && C.stations.length) selectStation(C.stations[0].id, false);
    renderCreator();
    $('#creator').classList.remove('hidden');
}

function selectStation(id, render = true) {
    C.selected = id;
    C.vehDraft = null;
    if (id === 'new') { C.draft = newDraft(); C.tab = 'details'; }
    else {
        const l = C.stations.find((x) => x.id === id);
        C.draft = l ? JSON.parse(JSON.stringify(l)) : newDraft();
        delete C.draft.vehicles;
    }
    if (render) renderCreator();
}

function renderCreator() {
    $('#c-count-loc').textContent = C.stations.length;
    $('#c-count-veh').textContent = C.stations.reduce((a, l) => a + (l.vehicles || []).length, 0);
    $('#c-locs').innerHTML = (C.selected === 'new' ? `
        <div class="loc-item active"><div class="li-top"><span class="li-name">New station</span><span class="status off"></span></div><div class="li-sub">Unsaved</div></div>` : '') +
        C.stations.map((l) => `
        <div class="loc-item ${C.selected === l.id ? 'active' : ''}" data-id="${l.id}">
            <div class="li-top"><span class="li-name"><span style="color:${esc(l.color)}">●</span> ${esc(l.name)}</span><span class="status ${l.enabled ? '' : 'off'}"></span></div>
            <div class="li-sub">#${l.id} · ${(l.vehicles || []).length} vehicles · ${C.modelMode ? 'Capsule · ' + (l.side === 'right' ? 'Right' : 'Left') : (l.tabletType === 'booth' ? 'Booth' : 'Tablet')}</div>
        </div>`).join('') +
        (!C.stations.length && C.selected !== 'new' ? '<div class="hint" style="text-align:center;padding:20px">No stations yet</div>' : '');
    $('#c-locs').querySelectorAll('.loc-item[data-id]').forEach((el) => el.onclick = () => selectStation(Number(el.dataset.id)));
    renderEditor();
}

function posBox(key, label, btn, extra = '') {
    const c = C.draft[key];
    return `
        <div class="field full">
            <label>${label}</label>
            <div class="pos-box ${c ? 'set' : ''}">
                <span class="pos-val">${c ? `X ${c.x.toFixed(2)} · Y ${c.y.toFixed(2)} · Z ${c.z.toFixed(2)} · H ${c.w.toFixed(1)}` : 'Not placed'} ${extra}</span>
                <button class="btn sm" data-place="${key}">${btn}</button>
            </div>
        </div>`;
}

function renderEditor() {
    const ed = $('#c-editor');
    if (C.selected === null) {
        ed.innerHTML = `<div class="empty"><div>${CAR_ICON}<b>No station selected</b>Create a new capsule station to get started.</div></div>`;
        return;
    }
    const isNew = C.selected === 'new';
    const st = C.stations.find((l) => l.id === C.selected);
    const vCount = st ? (st.vehicles || []).length : 0;
    ed.innerHTML = `
        <div class="tabs">
            <div class="tab ${C.tab === 'details' ? 'active' : ''}" data-tab="details">Station</div>
            <div class="tab ${C.tab === 'vehicles' ? 'active' : ''} ${isNew ? 'disabled' : ''}" data-tab="vehicles">Vehicles (${vCount})</div>
        </div>
        <div class="editor-scroll" id="c-scroll"></div>
        <div class="actions" id="c-actions"></div>`;
    ed.querySelectorAll('.tab').forEach((t) => t.onclick = () => { C.tab = t.dataset.tab; C.vehDraft = null; renderEditor(); });
    if (C.tab === 'vehicles' && !isNew) renderVehicles(st); else renderDetails(isNew);
}

function renderDetails(isNew) {
    const d = C.draft;
    let distInfo = '';
    if (d.capsule && d.tablet) {
        const m = dist(d.capsule, d.tablet);
        distInfo = `<span class="${m <= C.maxDist ? 'dist-ok' : 'dist-bad'}">· ${m.toFixed(1)}m from capsule</span>`;
    }
    $('#c-scroll').innerHTML = `
        <div class="form-grid">
            <div class="field full"><label>Station Name</label><input class="input" id="f-name" value="${esc(d.name)}" placeholder="e.g. Pillbox Capsule Rentals" maxlength="64"></div>
            ${C.modelMode ? `
            ${posBox('capsule', 'Capsule + Kiosk (live preview me dekh ke place karo)', d.capsule ? 'Move Capsule' : 'Place Capsule')}
            <div class="field full"><label>Kiosk Side <span class="hint">(customer kiosk ki taraf dekhe to capsule kis taraf)</span></label>
                <div class="seg">
                    <div class="opt ${d.side !== 'right' ? 'active' : ''}" data-side="left">Capsule on Left</div>
                    <div class="opt ${d.side === 'right' ? 'active' : ''}" data-side="right">Capsule on Right</div>
                </div>
            </div>` : `
            ${posBox('capsule', 'Capsule Bay (flat ground, centre of the platform)', 'Place Capsule')}
            <div class="field full"><label>Tablet Type</label>
                <div class="seg">${C.tabletTypes.map((t) => `<div class="opt ${d.tabletType === t.id ? 'active' : ''}" data-ttype="${esc(t.id)}">${esc(t.label)}</div>`).join('')}</div>
            </div>
            ${posBox('tablet', `Tablet Position (within ${C.maxDist}m, clear of the bay)`, 'Place Tablet', distInfo)}
            ${d.tabletType === 'booth' ? `<div class="field full"><label>Clerk Ped Model</label><input class="input" id="f-clerk" value="${esc(d.clerkPed)}"></div>` : ''}`}
            <div class="field full"><label>Light Strip Colour</label>
                <div class="swatches">${C.colors.map((c) => `<div class="swatch ${d.color === c ? 'active' : ''}" data-color="${esc(c)}" style="background:${esc(c)};color:${esc(c)}"></div>`).join('')}
                    <input class="input" id="f-color" value="${esc(d.color)}" style="width:110px" maxlength="7">
                </div>
            </div>
            <div class="field"><label>Blip Sprite</label><input class="input" id="f-sprite" type="number" value="${esc(d.blipSprite)}"></div>
            <div class="field"><label>Blip Color</label><input class="input" id="f-bcolor" type="number" value="${esc(d.blipColor)}"></div>
            <div class="field full">
                <div class="toggle-row">
                    <div class="toggle ${d.showBlip ? 'on' : ''}" data-toggle="showBlip"><span>Show Map Blip</span><div class="switch"></div></div>
                    <div class="toggle ${d.enabled ? 'on' : ''}" data-toggle="enabled"><span>Station Enabled</span><div class="switch"></div></div>
                </div>
            </div>
            ${C.modelMode
                ? `<div class="hint full"><b>Place Capsule</b> dabao — character ruk jayega aur upar se camera milega, capsule + kiosk ka transparent preview dikhega.<br><b>W/A/S/D</b> move (<b>SHIFT</b> tez, <b>CTRL</b> dheere) · <b>Mouse</b> camera ghumao · <b>Wheel</b> / <b>←/→</b> rotate (<b>CTRL</b> = 1°) · <b>R</b> seedha (90° snap) · <b>PgUp/PgDn</b> height · <b>G</b> kiosk side · <b>F</b> wapas apne paas · <b>E</b> place · <b>BACKSPACE</b> cancel. Zameen pe outline green = jagah sahi. Arrow = gaadi nikalne ki direction. Kiosk (tablet) capsule ke saath automatic lagta hai.</div>`
                : `<div class="hint full">Capsule: gaadi me baith ke bay ke beech me jao (gaadi jis direction face karegi wahi heading milegi) aur <b>E</b> dabao. Tedhi zameen reject hogi.<br>Tablet: wahan khade ho jahan customer khada hoga, tablet ki taraf dekho aur <b>E</b> dabao — screen tumhare 0.9m aage lagegi.</div>`}
        </div>`;

    const bind = (id, key, num) => { const el = $(id); if (el) el.addEventListener('input', (e) => { C.draft[key] = num ? Number(e.target.value) : e.target.value; }); };
    bind('#f-name', 'name'); bind('#f-clerk', 'clerkPed');
    $('#c-scroll').querySelectorAll('[data-side]').forEach((s) => s.onclick = () => { C.draft.side = s.dataset.side; renderDetails(isNew); }); bind('#f-sprite', 'blipSprite', true); bind('#f-bcolor', 'blipColor', true);
    $('#f-color').addEventListener('change', (e) => { if (/^#[0-9a-fA-F]{6}$/.test(e.target.value)) { C.draft.color = e.target.value; renderDetails(isNew); } });

    $('#c-scroll').querySelectorAll('[data-color]').forEach((s) => s.onclick = () => { C.draft.color = s.dataset.color; renderDetails(isNew); });
    $('#c-scroll').querySelectorAll('[data-ttype]').forEach((s) => s.onclick = () => { C.draft.tabletType = s.dataset.ttype; renderDetails(isNew); });
    $('#c-scroll').querySelectorAll('[data-toggle]').forEach((t) => t.onclick = () => { const k = t.dataset.toggle; C.draft[k] = !C.draft[k]; t.classList.toggle('on', C.draft[k]); });
    $('#c-scroll').querySelectorAll('[data-place]').forEach((b) => b.onclick = () => {
        if (b.dataset.place === 'tablet' && !C.draft.capsule) return toast('Place the capsule first', 'error');
        post('startPlacement', { type: b.dataset.place, tabletType: C.draft.tabletType, capsule: C.draft.capsule, color: C.draft.color, side: C.draft.side });
    });

    $('#c-actions').innerHTML = `
        ${!isNew ? '<button class="btn danger" id="a-del">Delete Station</button><button class="btn" id="a-tp">Teleport</button>' : '<button class="btn" id="a-cancel">Cancel</button>'}
        <div class="spacer"></div>
        <button class="btn primary" id="a-save">${isNew ? 'Create Station' : 'Save Changes'}</button>`;
    $('#a-save').onclick = saveStation;
    if (isNew) {
        $('#a-cancel').onclick = () => { C.selected = C.stations.length ? C.stations[0].id : null; if (C.selected !== null) selectStation(C.selected, false); renderCreator(); };
    } else {
        $('#a-tp').onclick = () => { const c = C.modelMode ? C.draft.capsule : (C.draft.tablet || C.draft.capsule); if (c) { post('teleport', { coords: c }); closeAll(false); } };
        $('#a-del').onclick = async () => {
            if (!(await confirmModal('Delete station?', `"${C.draft.name}" aur uski saari vehicles delete ho jayengi. Ye undo nahi hoga.`))) return;
            const res = await post('deleteStation', { id: C.draft.id });
            if (!res.ok) return toast(res.msg, 'error');
            C.stations = res.stations || C.stations;
            C.selected = null;
            if (C.stations.length) selectStation(C.stations[0].id, false);
            toast('Station deleted', 'success');
            renderCreator();
        };
    }
}

async function saveStation() {
    if (C.busy) return;
    const d = C.draft;
    if (!d.name || !d.name.trim()) return toast('Station name required', 'error');
    if (!d.capsule) return toast('Place the capsule first', 'error');
    if (!C.modelMode && !d.tablet) return toast('Place the tablet first', 'error');
    C.busy = true;
    const payload = { ...d };
    if (!payload.id) delete payload.id;
    const res = await post('saveStation', payload);
    C.busy = false;
    if (!res.ok) return toast(res.msg || 'Save failed', 'error');
    C.stations = res.stations || C.stations;
    const wasNew = C.selected === 'new';
    selectStation(res.id, false);
    if (wasNew) C.tab = 'vehicles';
    toast(wasNew ? 'Station created — ab vehicles add karo' : 'Station saved', 'success');
    renderCreator();
}

/* ---------- vehicles tab ---------- */
function renderVehicles(st) {
    const vehs = st.vehicles || [];
    const vd = C.vehDraft;
    $('#c-scroll').innerHTML = `
        <div class="veh-head">
            <h3>${esc(st.name)} · Vehicles</h3>
            ${vd ? '' : '<button class="btn primary sm" id="v-add">+ Add Vehicle</button>'}
        </div>
        ${vd ? vehicleForm(vd) : ''}
        ${vehs.length ? vehs.map((v) => `
            <div class="vrow">
                <div class="thumb">${imgTag(v)}</div>
                <div><div class="n">${esc(v.label)}</div><div class="m">${esc(v.model)}</div></div>
                <div><div class="k">Category</div><div class="v">${esc(v.category)}</div></div>
                <div><div class="k">Price (base)</div><div class="v">${money(v.price, C.currency)}</div></div>
                <div><div class="k">Deposit</div><div class="v">${money(v.deposit, C.currency)}</div></div>
                <div class="btns">
                    <button class="btn sm" data-edit="${v.id}">Edit</button>
                    <button class="btn sm danger" data-del="${v.id}">Delete</button>
                </div>
            </div>`).join('') : (vd ? '' : `<div class="empty">${CAR_ICON}<div><b>No vehicles</b>"Add Vehicle" se gaadi add karo.</div></div>`)}`;

    $('#c-actions').innerHTML = '<div class="hint">Base price = pehle duration ka price. Baaki durations config.lua ke multiplier se banenge.</div>';

    const add = $('#v-add');
    if (add) add.onclick = () => { C.vehDraft = { id: null, stationId: st.id, model: '', label: '', category: C.categories[0] || 'Other', price: 250, deposit: 500, image: '' }; renderVehicles(st); };
    $('#c-scroll').querySelectorAll('[data-edit]').forEach((b) => b.onclick = () => {
        C.vehDraft = { ...vehs.find((x) => x.id === Number(b.dataset.edit)) };
        renderVehicles(st);
        $('#c-scroll').scrollTop = 0;
    });
    $('#c-scroll').querySelectorAll('[data-del]').forEach((b) => b.onclick = async () => {
        const v = vehs.find((x) => x.id === Number(b.dataset.del));
        if (!(await confirmModal('Delete vehicle?', `"${v.label}" is station se hat jayegi.`))) return;
        const res = await post('deleteVehicle', { id: v.id });
        if (!res.ok) return toast(res.msg, 'error');
        C.stations = res.stations || C.stations;
        toast('Vehicle deleted', 'success');
        renderCreator();
    });
    if (vd) bindVehicleForm(st);
}

function vehicleForm(v) {
    return `
        <div class="veh-form">
            <div class="form-grid">
                <div class="field"><label>Spawn Model</label><input class="input" id="v-model" value="${esc(v.model)}" placeholder="e.g. sultan"></div>
                <div class="field"><label>Display Name</label><input class="input" id="v-label" value="${esc(v.label)}" placeholder="Auto from model if empty"></div>
                <div class="field"><label>Category</label>
                    <select class="input" id="v-cat">${[...new Set([...C.categories, v.category])].map((c) => `<option ${c === v.category ? 'selected' : ''}>${esc(c)}</option>`).join('')}</select>
                </div>
                <div class="field"><label>Base Price (${esc(C.currency)})</label><input class="input" id="v-price" type="number" min="0" value="${esc(v.price)}"></div>
                <div class="field"><label>Deposit (${esc(C.currency)})</label><input class="input" id="v-dep" type="number" min="0" value="${esc(v.deposit)}"></div>
                <div class="field"><label>Image URL <span class="hint">(optional)</span></label><input class="input" id="v-img" value="${esc(v.image)}" placeholder="https://..."></div>
            </div>
            <div class="foot">
                <button class="btn ghost" id="v-cancel">Cancel</button>
                <button class="btn primary" id="v-save">${v.id ? 'Save Vehicle' : 'Add Vehicle'}</button>
            </div>
        </div>`;
}

function bindVehicleForm(st) {
    const vd = C.vehDraft;
    const bind = (id, key, num) => $(id).addEventListener('input', (e) => { vd[key] = num ? Number(e.target.value) : e.target.value; });
    bind('#v-model', 'model'); bind('#v-label', 'label'); bind('#v-price', 'price', true); bind('#v-dep', 'deposit', true); bind('#v-img', 'image');
    $('#v-cat').addEventListener('change', (e) => { vd.category = e.target.value; });
    $('#v-cancel').onclick = () => { C.vehDraft = null; renderVehicles(st); };
    $('#v-save').onclick = async () => {
        if (C.busy) return;
        if (!vd.model || !vd.model.trim()) return toast('Vehicle model required', 'error');
        C.busy = true;
        const payload = { ...vd, model: vd.model.trim().toLowerCase(), stationId: st.id };
        if (!payload.id) delete payload.id;
        const res = await post('saveVehicle', payload);
        C.busy = false;
        if (!res.ok) return toast(res.msg || 'Save failed', 'error');
        C.stations = res.stations || C.stations;
        C.vehDraft = null;
        toast(vd.id ? 'Vehicle updated' : 'Vehicle added', 'success');
        renderCreator();
    };
}

$('#c-new-loc').onclick = () => selectStation('new');
$('#c-nearest').onclick = async () => {
    const res = await post('nearestStation');
    if (!res.id) return toast('No stations found', 'error');
    C.tab = 'details';
    selectStation(res.id);
    toast(`Selected nearest station (${Math.round(res.dist)}m away)`, 'info');
};

/* =====================================================
   HUD: timer
   ===================================================== */
let timerInt = null;
function startTimer(d) {
    clearInterval(timerInt);
    const el = $('#timer');
    if (!d.show) { el.classList.add('hidden'); return; }
    el.classList.remove('low', 'pending', 'lost');
    $('#t-label').textContent = d.label || 'Rental';
    $('#t-plate').textContent = d.plate || '';
    if (d.mode === 'pending') {
        el.classList.add('pending');
        $('#t-time').textContent = 'Pickup ready';
    } else if (d.mode === 'lost') {
        el.classList.add('lost');
        $('#t-time').textContent = 'Lost — recover at tablet';
    } else {
        const end = Date.now() + d.seconds * 1000;
        const tick = () => {
            const left = Math.max(0, Math.round((end - Date.now()) / 1000));
            const h = Math.floor(left / 3600), m = Math.floor((left % 3600) / 60), s = left % 60;
            $('#t-time').textContent = (h ? h + ':' + String(m).padStart(2, '0') : m) + ':' + String(s).padStart(2, '0');
            el.classList.toggle('low', left <= 300);
            if (left <= 0) clearInterval(timerInt);
        };
        tick();
        timerInt = setInterval(tick, 1000);
    }
    el.classList.remove('hidden');
}

/* =====================================================
   MESSAGES
   ===================================================== */
window.addEventListener('message', (e) => {
    const { action, data } = e.data || {};
    switch (action) {
        case 'openCreator': openCreator(data); break;
        case 'closeAll': closeAll(false); break;
        case 'hideCreator': $('#creator').classList.add('hidden'); break;
        case 'placementDone':
            if (!data.cancelled && C.draft) {
                const { side, ...coords } = data.coords;
                C.draft[data.type] = coords;
                if (side) C.draft.side = side;
                toast(data.type === 'capsule' ? 'Capsule placed' : 'Tablet placed', 'success');
            }
            C.tab = 'details';
            renderCreator();
            $('#creator').classList.remove('hidden');
            break;
        case 'notify': toast(data.msg, data.type); break;
        case 'prompt':
            if (data.show) { $('#prompt .key').textContent = data.key; $('#prompt .text').textContent = data.text; $('#prompt').classList.remove('hidden'); }
            else $('#prompt').classList.add('hidden');
            break;
        case 'rentalTimer': startTimer(data); break;
    }
});
