/* LSB Terminal — Renewed-Banking NUI
   in : setVisible {status, accounts, finance?, loading, atm, atmCards?} | setLoading | notify | updateLocale
   out: deposit | withdraw | transfer -> accounts[] | false
        loanApply | loanPay | loanPayoff | cardIssue | cardApply | cardToggle | cardPin | cardReplace | cardCancel | cardPay
            -> { ok, msg, accounts, finance }
        atmAuth | cashAdvance | atmForeignWithdraw -> { ok, msg, accounts?, card?, foreign? }
        closeInterface
*/
(() => {
    'use strict';

    const RES = typeof GetParentResourceName === 'function' ? GetParentResourceName() : 'Renewed-Banking';
    const IN_GAME = !!window.invokeNative;

    let L = {
        bank_name: 'Los Santos Banking', personal: 'Personal', org: 'Organization',
        deposit_but: 'Deposit', withdraw_but: 'Withdraw', transfer_but: 'Transfer',
        trans_not_found: 'No transactions found', transfer: 'Business or Citizen ID', comment: 'Comment',
        weeks: '%s weeks ago', aweek: 'A week ago', days: '%s days ago', aday: 'A day ago',
        hours: '%s hours ago', ahour: 'A hour ago', mins: '%s minutes ago', amin: 'A minute ago', secs: 'A few seconds ago',
    };
    let currency = 'USD';

    const S = {
        visible: false, atm: false, busy: false,
        view: 'overview',
        accounts: [], sel: null, finance: null,
        q: '',
        mm: { kind: 'withdraw', amount: '', to: '', note: '' },
        cardSel: null, newCard: { kind: 'debit', account: null }, pinEdit: null,
        loan: { amount: 5000, term: null },
        atmStage: 'insert', atmCards: [], atmCard: null, atmForeign: false, pin: '', pinMsg: '', pinErr: false, atmAmt: '',
    };

    const app = document.getElementById('app');
    const boot = document.getElementById('boot');
    const toasts = document.getElementById('toasts');
    const $ = (sel, root = document) => root.querySelector(sel);

    /* ---------------- format ---------------- */
    const esc = (s) => String(s ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
    function money(n, cents = false) {
        const v = Number(n) || 0;
        try { return v.toLocaleString('en-US', { style: 'currency', currency, minimumFractionDigits: cents ? 2 : 0, maximumFractionDigits: cents ? 2 : 0 }); }
        catch { return '$' + Math.round(v).toLocaleString('en-US'); }
    }
    function bigMoney(n) {
        const s = money(n, true);
        const i = s.lastIndexOf('.');
        return i > 0 ? `${esc(s.slice(0, i))}<span class="c">${esc(s.slice(i))}</span>` : esc(s);
    }
    const curSym = () => { try { return (0).toLocaleString('en-US', { style: 'currency', currency, maximumFractionDigits: 0 }).replace(/[\d\s.,]/g, '') || '$'; } catch { return '$'; } };
    const pct = (r) => `${(Number(r) * 100).toFixed(1).replace(/\.0$/, '')}%`;
    const MON = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    const nowS = () => Math.floor(Date.now() / 1000);
    function date(t) { const d = new Date(t * 1000); return `${String(d.getDate()).padStart(2, '0')} ${MON[d.getMonth()]}`; }
    function mmyy(t) { const d = new Date(t * 1000); return `${String(d.getMonth() + 1).padStart(2, '0')}/${String(d.getFullYear()).slice(2)}`; }
    function ago(t) {
        const s = nowS() - Number(t), m = Math.floor(s / 60), h = Math.floor(m / 60), d = Math.floor(h / 24), w = Math.floor(d / 7);
        if (w > 1) return L.weeks.replace('%s', w); if (w === 1) return L.aweek;
        if (d > 1) return L.days.replace('%s', d); if (d === 1) return L.aday;
        if (h > 1) return L.hours.replace('%s', h); if (h === 1) return L.ahour;
        if (m > 1) return L.mins.replace('%s', m); if (m === 1) return L.amin;
        return L.secs;
    }
    function until(t) {
        let s = Number(t) - nowS();
        const late = s < 0; s = Math.abs(s);
        const d = Math.floor(s / 86400), h = Math.floor((s % 86400) / 3600), m = Math.floor((s % 3600) / 60);
        const txt = d > 0 ? `${d}d ${h}h` : h > 0 ? `${h}h ${m}m` : `${m}m`;
        return late ? `${txt} overdue` : `in ${txt}`;
    }
    const isFrozen = (a) => !!a && (a.frozen === true || a.frozen === 1 || a.isFrozen === true || a.isFrozen === 1);
    const acc = () => S.accounts.find((a) => a.id === S.sel) || S.accounts[0];
    const me = () => S.accounts[0];
    const num = (v) => { const n = Number(String(v).replace(/[^\d.]/g, '')); return Number.isFinite(n) ? Math.floor(n) : 0; };

    /* ---------------- io ---------------- */
    async function post(name, data = {}) {
        if (!IN_GAME) return mock(name, data);
        try {
            const r = await fetch(`https://${RES}/${name}`, { method: 'POST', headers: { 'Content-Type': 'application/json; charset=UTF-8' }, body: JSON.stringify(data) });
            return await r.json();
        } catch { return false; }
    }

    function toast(msg, kind = '') {
        if (!msg) return;
        const t = document.createElement('div');
        t.className = `toast ${kind}`;
        t.innerHTML = `<div class="th">${esc(L.bank_name)}</div>${esc(msg)}`;
        toasts.appendChild(t);
        while (toasts.children.length > 4) toasts.firstElementChild.remove();
        setTimeout(() => { t.classList.add('out'); setTimeout(() => t.remove(), 260); }, 4000);
    }

    function fit() {
        const f = $('.frame');
        if (!f) return;
        const w = f.offsetWidth, h = f.offsetHeight;
        const s = Math.min(window.innerWidth / (w + 80), window.innerHeight / (h + 80), 1.4);
        f.style.setProperty('--s', s.toFixed(3));
    }
    window.addEventListener('resize', fit);

    /* ---------------- shared pieces ---------------- */
    const glyph = '<span class="glyph"><i></i><i></i><i></i></span>';
    function topbar(crumb, closeLabel = 'close') {
        return `<header class="topbar">
            <div class="logo">${glyph}${esc(L.bank_name)}</div>
            <div class="crumb">${crumb}</div>
            <div class="spacer"></div>
            <div class="live">secure</div>
            <div class="num" id="clock">--:--:--</div>
            <button class="close-btn" data-act="close">${esc(closeLabel)} <kbd>esc</kbd></button>
        </header>`;
    }

    function cardHTML(c, mini = false) {
        const pan = mini ? `•••• ${esc(c.last4)}` : `•••• &nbsp;•••• &nbsp;•••• &nbsp;${esc(c.last4)}`;
        const stamp = c.status === 'frozen' ? '<div class="stamp">frozen</div>'
            : c.status === 'locked' ? '<div class="stamp locked">pin locked</div>' : '';
        return `<div class="card ${c.type === 'credit' ? 'credit' : ''} ${mini ? 'mini' : ''}">
            <div class="shine"></div>
            <div class="row1"><div><div class="brand">LSB</div><div class="kind">${esc(c.type)}</div></div><div class="wave"></div></div>
            <div class="chip"></div>
            <div class="pan">${pan}</div>
            <div class="row3"><div><small>card holder</small>${esc(c.holder)}</div><div><small>since</small>${esc(mmyy(c.created || nowS()))}</div></div>
            ${stamp}
        </div>`;
    }

    function txRow(t) {
        const out = t.trans_type === 'withdraw';
        const who = out ? t.receiver : t.issuer;
        return `<div class="tx">
            <div class="dir ${out ? 'out' : 'in'}">${out ? '−' : '+'}</div>
            <div><div class="t1">${esc(t.message || t.title)}</div><div class="t2">${out ? 'to' : 'from'} ${esc(who)} · <span class="mono">${esc(String(t.trans_id).slice(0, 13))}</span></div></div>
            <div class="when">${esc(date(t.time))} · ${esc(ago(t.time))}</div>
            <div class="amt ${out ? 'down' : 'up'}">${out ? '−' : '+'}${esc(money(t.amount, true))}</div>
        </div>`;
    }

    function pinInputs(id) {
        return `<div class="pin" id="${id}">${[0, 1, 2, 3].map((i) => `<input inputmode="numeric" maxlength="1" data-pin="${i}" />`).join('')}</div>`;
    }
    const readPin = (id) => [...document.querySelectorAll(`#${id} input`)].map((i) => i.value).join('');

    function holdBtn(act, label, hint = 'hold', disabled = false, extra = '') {
        return `<button class="hold" data-hold="${act}" ${extra} ${disabled ? 'disabled' : ''}><span>${esc(label)}</span><span class="hint">${esc(hint)}</span></button>`;
    }

    /* ============================================================
       TERMINAL (teller)
       ============================================================ */
    const NAV = [
        ['overview', 'Overview'], ['move', 'Move money'], ['cards', 'Cards'], ['loans', 'Loans'], ['credit', 'Credit score'],
    ];
    const hasFin = () => !!S.finance;

    function rail() {
        const fin = S.finance;
        const lateLoans = fin ? fin.loans.filter((l) => l.late || l.status === 'defaulted').length : 0;
        const nav = NAV.filter(([k]) => hasFin() || k === 'overview' || k === 'move').map(([k, label], i) => {
            let badge = '';
            if (k === 'loans' && lateLoans) badge = `<span class="badge">${lateLoans} due</span>`;
            if (k === 'cards' && fin) badge = `<span class="badge faint">${fin.cards.length || ''}</span>`;
            if (k === 'credit' && fin) badge = `<span class="badge faint">${fin.score}</span>`;
            return `<button class="${S.view === k ? 'on' : ''}" data-act="nav" data-v="${k}"><span class="n">0${i + 1}</span><span>${label}</span>${badge}</button>`;
        }).join('');
        const accs = S.accounts.map((a) => `<button class="acc ${a.id === S.sel ? 'on' : ''}" data-act="acc" data-v="${esc(a.id)}">
            <div class="a1"><span>${esc(a.name)}</span><span class="num">${esc(money(a.amount))}</span></div>
            <div class="a2"><span>${esc(a.type)}</span><span class="${isFrozen(a) ? 'frz' : ''}">${isFrozen(a) ? 'frozen' : esc(String(a.id).slice(0, 14))}</span></div>
        </button>`).join('');
        return `<aside class="rail">
            <nav class="nav">${nav}</nav>
            <div class="rail-h"><span>accounts</span><span>${S.accounts.length}</span></div>
            <div class="accs">${accs}</div>
            <div class="pocket"><span class="l">cash on hand</span><span class="num">${esc(money(me() && me().cash))}</span></div>
        </aside>`;
    }

    function renderTerminal() {
        const label = NAV.find(([k]) => k === S.view)[1];
        app.innerHTML = `<div class="veil"></div><div class="frame"><div class="shell">
            ${topbar(`terminal / <b>${esc(label)}</b>`)}
            ${rail()}
            <main class="main" id="main">${VIEWS[S.view]()}${S.busy ? '<div class="busy"><span class="boot-bar"><i></i></span></div>' : ''}</main>
        </div></div>`;
        afterRender();
        fit();
        tickClock();
    }

    /* ---------------- overview ---------------- */
    function flowData(a) {
        const days = 30, end = new Date(); end.setHours(23, 59, 59, 999);
        const endS = Math.floor(end.getTime() / 1000);
        const buckets = Array.from({ length: days }, () => ({ in: 0, out: 0 }));
        let tin = 0, tout = 0;
        for (const t of a.transactions || []) {
            const idx = days - 1 - Math.floor((endS - t.time) / 86400);
            if (idx < 0 || idx >= days) continue;
            if (t.trans_type === 'withdraw') { buckets[idx].out += t.amount; tout += t.amount; } else { buckets[idx].in += t.amount; tin += t.amount; }
        }
        return { buckets, tin, tout };
    }

    function flowSvg(buckets) {
        const W = 760, H = 150, mid = 75, bw = W / buckets.length;
        const peak = Math.max(1, ...buckets.map((b) => Math.max(b.in, b.out)));
        let bars = '';
        buckets.forEach((b, i) => {
            const x = i * bw + 3, w = bw - 6;
            const hi = (b.in / peak) * (mid - 8), ho = (b.out / peak) * (mid - 8);
            if (b.in) bars += `<rect x="${x}" y="${mid - 1 - hi}" width="${w}" height="${hi}" fill="#7fd1a8" opacity=".85"><title>+${money(b.in)}</title></rect>`;
            if (b.out) bars += `<rect x="${x}" y="${mid + 1}" width="${w}" height="${ho}" fill="#9d6bff" opacity=".85"><title>−${money(b.out)}</title></rect>`;
            if (!b.in && !b.out) bars += `<rect x="${x + w / 2 - 1}" y="${mid - 1}" width="2" height="2" fill="#2d323a"/>`;
        });
        return `<svg viewBox="0 0 ${W} ${H}" preserveAspectRatio="none"><line x1="0" x2="${W}" y1="${mid}" y2="${mid}" stroke="#2d323a"/>${bars}</svg>`;
    }

    function overview() {
        const a = acc();
        if (!a) return '<div class="view"><div class="empty">No account.</div></div>';
        const f = flowData(a);
        const fin = S.finance;
        const q = S.q.toLowerCase();
        const list = (a.transactions || []).filter((t) => !q || [t.message, t.trans_id, t.receiver, t.issuer, t.title].some((v) => String(v ?? '').toLowerCase().includes(q))).slice(0, 60);
        const primary = fin && fin.cards.find((c) => c.status !== 'blocked');

        const side = fin ? `<div class="grid" style="grid-template-rows:auto auto">
            <div class="panel cm">
                <div class="panel-h"><span class="kicker">your credit</span><button class="txt-btn" data-act="nav" data-v="credit">open →</button></div>
                <div class="mid" style="margin-top:0;font-size:38px">${fin.score}</div>
                <div class="sub">${esc(fin.band)} · <span class="mono">${fin.min}–${fin.max}</span></div>
                <div class="meter"><i style="width:${((fin.score - fin.min) / (fin.max - fin.min)) * 100}%"></i></div>
            </div>
            <div class="panel cm">
                <div class="panel-h"><span class="kicker">cards</span><button class="txt-btn" data-act="nav" data-v="cards">manage →</button></div>
                ${primary ? `<div style="display:flex;gap:14px;align-items:center">${cardHTML(primary, true)}<div><div>${primary.type === 'credit' ? 'Credit' : 'Debit'} •••• ${esc(primary.last4)}</div><div class="sub">${primary.type === 'credit' ? esc(money(primary.available)) + ' available' : esc(primary.accountName || '')}</div></div></div>` : '<div class="dim">No cards yet. <button class="txt-btn" data-act="nav" data-v="cards">Get one →</button></div>'}
            </div>
        </div>` : '';

        return `<div class="view">
            <div class="panel cm hero" style="padding:0">
                <div>
                    <div class="kicker">${esc(a.type)} · available</div>
                    <div class="big">${bigMoney(a.amount)}</div>
                    <div class="sub">${esc(a.name)} <span class="mono">· ${esc(a.id)}</span> ${isFrozen(a) ? '<span class="pill frozen" style="margin-left:6px">frozen</span>' : ''}</div>
                </div>
                <div><div class="kicker">in · 30 days</div><div class="mid up">+${esc(money(f.tin))}</div><div class="sub">${(a.transactions || []).filter((t) => t.trans_type !== 'withdraw').length} deposits on file</div></div>
                <div><div class="kicker">out · 30 days</div><div class="mid down">−${esc(money(f.tout))}</div><div class="sub">net <span class="num ${f.tin - f.tout >= 0 ? 'up' : 'down'}">${f.tin - f.tout >= 0 ? '+' : '−'}${esc(money(Math.abs(f.tin - f.tout)))}</span></div></div>
            </div>
            <div class="grid" style="grid-template-columns:${fin ? '1fr 300px' : '1fr'};margin-top:14px">
                <div class="panel cm flow">
                    <div class="panel-h"><span class="kicker">cash flow · last 30 days</span><div class="legend"><span><i style="background:#7fd1a8"></i>in</span><span><i style="background:#9d6bff"></i>out</span></div></div>
                    ${flowSvg(f.buckets)}
                    <div class="range-ends" style="margin-top:6px"><span>30d ago</span><span>today</span></div>
                </div>
                ${side}
            </div>
            <div class="panel cm" style="margin-top:14px">
                <div class="panel-h">
                    <span class="kicker">activity</span>
                    <div class="toolbar">
                        <label class="search"><span class="faint">/</span><input id="q" placeholder="Search message, id, name" value="${esc(S.q)}" spellcheck="false"></label>
                        <button class="txt-btn" data-act="export">copy csv</button>
                    </div>
                </div>
                <div id="txList">${list.length ? list.map(txRow).join('') : `<div class="empty">${esc(L.trans_not_found)}</div>`}</div>
            </div>
        </div>`;
    }

    /* ---------------- move money ---------------- */
    function moveMoney() {
        const a = acc();
        const m = S.mm;
        if (S.atm && m.kind === 'deposit') m.kind = 'withdraw';
        const kinds = [['deposit', L.deposit_but], ['withdraw', L.withdraw_but], ['transfer', L.transfer_but]].filter(([k]) => !(S.atm && k === 'deposit'));
        const frozen = isFrozen(a);
        return `<div class="view">
            <div class="view-h"><div><div class="kicker">from ${esc(a.name)}</div><h1>Move money</h1></div>
                <div class="seg">${kinds.map(([k, l]) => `<button class="${m.kind === k ? 'on' : ''}" data-act="mmKind" data-v="${k}">${esc(l)}</button>`).join('')}</div>
            </div>
            <div class="mm">
                <div class="panel cm">
                    <span class="kicker">amount</span>
                    <div class="amount-disp"><span class="cur">${esc(curSym())}</span><input id="mmAmt" inputmode="decimal" placeholder="0" value="${esc(m.amount)}" ${frozen ? 'disabled' : ''}></div>
                    <div class="quick">${[100, 500, 1000, 5000, 10000].map((v) => `<button data-act="mmAdd" data-v="${v}">+${v.toLocaleString('en-US')}</button>`).join('')}<button data-act="mmAll">max</button><button data-act="mmClear">clear</button></div>
                    ${m.kind === 'transfer' ? `<div class="field"><label>${esc(L.transfer)}</label><input id="mmTo" value="${esc(m.to)}" spellcheck="false" placeholder="e.g. HXK48201 or police"></div>` : ''}
                    <div class="field"><label>${esc(L.comment)}</label><input id="mmNote" value="${esc(m.note)}" maxlength="120" spellcheck="false" placeholder="optional"></div>
                    ${frozen ? '<div class="frozen-note">This account is frozen. Money can\'t leave or enter it until a banker lifts the freeze.</div>' : ''}
                </div>
                <div class="panel cm" style="display:flex;flex-direction:column">
                    <span class="kicker">review</span>
                    <div class="summary" id="mmSum" style="border:0;margin-top:6px;padding-top:6px"></div>
                    <div style="margin-top:auto">${holdBtn('mmGo', '', 'hold to confirm', true, 'id="mmGo"')}</div>
                </div>
            </div>
        </div>`;
    }

    function refreshMove() {
        const a = acc(); if (!a) return;
        const m = S.mm, amt = num(m.amount), cash = (me() && me().cash) || 0;
        let after = a.amount, cashAfter = cash, rows = '';
        if (m.kind === 'deposit') { after += amt; cashAfter -= amt; }
        else if (m.kind === 'withdraw') { after -= amt; cashAfter += amt; }
        else after -= amt;
        rows += `<div class="r"><span>Balance now</span><span class="num">${esc(money(a.amount, true))}</span></div>`;
        rows += `<div class="r"><span>${m.kind === 'deposit' ? 'Deposit' : m.kind === 'withdraw' ? 'Withdrawal' : 'Transfer'}</span><span class="num ${m.kind === 'deposit' ? 'up' : 'down'}">${m.kind === 'deposit' ? '+' : '−'}${esc(money(amt, true))}</span></div>`;
        if (m.kind === 'transfer') rows += `<div class="r"><span>To</span><span class="num">${esc(m.to || '—')}</span></div>`;
        if (m.kind !== 'transfer') rows += `<div class="r"><span>Cash after</span><span class="num">${esc(money(cashAfter))}</span></div>`;
        rows += `<div class="r total"><span>Balance after</span><span class="num ${after < 0 ? 'down' : ''}">${esc(money(after, true))}</span></div>`;
        let problem = '';
        if (after < 0) problem = 'Not enough in this account.';
        if (m.kind === 'deposit' && cashAfter < 0) problem = 'You are not carrying that much cash.';
        if (problem) rows += `<div class="r" style="color:var(--bad)"><span>${esc(problem)}</span></div>`;
        const sum = $('#mmSum'); if (sum) sum.innerHTML = rows;
        const go = $('#mmGo');
        if (go) {
            const ok = amt > 0 && !problem && !isFrozen(a) && (m.kind !== 'transfer' || m.to.trim());
            go.disabled = !ok;
            go.firstElementChild.textContent = `${m.kind === 'deposit' ? 'Deposit' : m.kind === 'withdraw' ? 'Withdraw' : 'Send'} ${amt ? money(amt) : ''}`.trim();
        }
    }

    async function mmGo() {
        const a = acc(), m = S.mm;
        setBusy(true);
        const res = await post(m.kind, { fromAccount: a.id, amount: num(m.amount), comment: m.note.trim(), stateid: m.to.trim() });
        setBusy(false);
        if (Array.isArray(res)) {
            S.accounts = res;
            toast(`${m.kind === 'deposit' ? 'Deposited' : m.kind === 'withdraw' ? 'Withdrew' : 'Sent'} ${money(num(m.amount))}.`, 'ok');
            S.mm = { kind: m.kind, amount: '', to: '', note: '' };
            refreshFinance();
        }
        render();
    }

    /* ---------------- cards ---------------- */
    function cards() {
        const fin = S.finance;
        const list = fin.cards;
        if (S.cardSel !== 'new' && !list.find((c) => c.number === S.cardSel)) S.cardSel = list[0] ? list[0].number : 'new';
        const c = list.find((x) => x.number === S.cardSel);
        const preview = c || { type: S.newCard.kind, last4: '0000', holder: me() ? me().name : '', status: 'active', created: nowS() };
        const thumbs = list.map((x) => `<button class="thumb ${x.number === S.cardSel ? 'on' : ''}" data-act="cardSel" data-v="${x.number}">${cardHTML(x, true)}</button>`).join('')
            + `<button class="thumb-new ${S.cardSel === 'new' ? 'on' : ''}" data-act="cardSel" data-v="new">+ new card</button>`;
        return `<div class="view">
            <div class="view-h"><div><div class="kicker">${list.length} on file</div><h1>Cards</h1><p>Cards go into your inventory. ATMs and card readers need the physical card.</p></div></div>
            <div class="cards-wrap">
                <div class="panel cm" style="padding:0">
                    <div class="stage-card"><div id="tilt">${cardHTML(preview)}</div></div>
                    <div class="thumbs">${thumbs}</div>
                </div>
                <div class="panel cm">${c ? cardDetail(c) : newCardForm()}</div>
            </div>
        </div>`;
    }

    function statusPill(s) {
        const map = { active: ['ok', 'active'], frozen: ['frozen', 'frozen'], locked: ['bad', 'pin locked'], blocked: ['bad', 'blocked'] };
        const [cls, txt] = map[s] || ['', s];
        return `<span class="pill ${cls}">${esc(txt)}</span>`;
    }

    function cardDetail(c) {
        const fin = S.finance;
        let body = `<div class="panel-h"><div><div class="kicker">${esc(c.type)} card</div><div style="font-size:18px;margin-top:4px">•••• ${esc(c.last4)}</div></div>${statusPill(c.status)}</div>
            <div class="kv">
                <div><div class="kicker">${c.type === 'credit' ? 'billed to' : 'linked account'}</div><div class="v">${esc(c.type === 'credit' ? 'Credit line' : (c.accountName || c.account))}</div></div>
                <div><div class="kicker">on you</div><div class="v ${c.held ? 'up' : 'faint'}">${c.held ? 'in inventory' : 'not carried'}</div></div>`;
        if (c.type === 'credit') {
            const used = c.limit ? (c.balance / c.limit) * 100 : 0;
            body += `<div><div class="kicker">balance</div><div class="v">${esc(money(c.balance))}</div></div>
                <div><div class="kicker">limit · ${esc(pct(c.apr))} apr</div><div class="v">${esc(money(c.limit))}</div></div>
                <div style="grid-column:1/-1"><div class="kicker" style="display:flex;justify-content:space-between"><span>utilization</span><span>${used.toFixed(0)}% · ${esc(money(c.available))} free</span></div><div class="meter ${used < 30 ? 'ice' : ''}"><i style="width:${Math.min(100, used)}%"></i></div></div>
                <div><div class="kicker">minimum due</div><div class="v ${c.minDue > 0 ? 'down' : ''}">${esc(money(c.minDue))}</div></div>
                <div><div class="kicker">${c.dueDate ? 'due' : 'next statement'}</div><div class="v">${esc(c.dueDate ? until(c.dueDate) : until(c.nextStatement))}</div></div>`;
        }
        body += `</div>`;
        if (c.type === 'credit' && c.balance > 0) {
            body += `<div class="pay-row"><input id="cardPayAmt" placeholder="${esc(String(c.minDue || c.balance))}" inputmode="numeric"><button class="btn" data-act="cardPayMin">min</button><button class="btn" data-act="cardPayAll">full</button><button class="btn" data-act="cardPay" style="border-color:var(--accent)">Pay</button></div>`;
        }
        if (S.pinEdit === c.number) {
            body += `<div class="field"><label>new 4-digit pin</label>${pinInputs('pinNew')}</div><div class="actions"><button class="btn" data-act="pinSave">Save PIN</button><button class="btn" data-act="pinCancel">Cancel</button></div>`;
        } else {
            body += `<div class="actions">
                <button class="btn" data-act="cardToggle">${c.status === 'frozen' ? 'Unfreeze' : 'Freeze card'}</button>
                <button class="btn" data-act="pinEdit">${c.status === 'locked' ? 'Reset PIN' : 'Change PIN'}</button>
                <button class="btn" data-act="cardReplace">Replace · ${esc(money(fin.fees.reissue))}</button>
                <button class="btn danger" data-act="cardCancel">Close card</button>
            </div>`;
        }
        if (c.type === 'credit') {
            const tx = (c.transactions || []).slice(0, 5);
            body += `<div class="kicker" style="margin-top:22px">recent on this card</div>${tx.length ? tx.map(txRow).join('') : '<div class="empty">Nothing yet.</div>'}`;
        } else {
            body += `<p class="dim" style="margin-top:20px;font-size:12px;line-height:1.6">Purchases and ATM withdrawals come straight out of ${esc(c.accountName || 'the linked account')}. Lost it? Replace it. The old number stops working immediately.</p>`;
        }
        return body;
    }

    function newCardForm() {
        const fin = S.finance, n = S.newCard;
        if (!n.account) n.account = me() && me().id;
        const co = fin.creditOffer;
        let body = `<div class="panel-h"><div><div class="kicker">issue</div><div style="font-size:18px;margin-top:4px">New card</div></div></div>
            <div class="choice">
                <button class="${n.kind === 'debit' ? 'on' : ''}" data-act="ncKind" data-v="debit"><div class="c1">Debit</div><div class="c2">Spends from an account · ${esc(money(fin.fees.debit))} fee</div></button>
                <button class="${n.kind === 'credit' ? 'on' : ''}" data-act="ncKind" data-v="credit"><div class="c1">Credit</div><div class="c2">${co.eligible ? `${esc(money(co.limit))} limit · ${esc(pct(co.apr))} APR` : 'Needs a better score'}</div></button>
            </div>`;
        let ok = true;
        if (n.kind === 'debit') {
            if (!fin.canIssueDebit) { body += `<div class="locked-offer" style="margin-top:14px">You already carry the maximum number of debit cards.</div>`; ok = false; }
            else body += `<div class="field"><label>link to account</label><select id="ncAcc">${S.accounts.map((a) => `<option value="${esc(a.id)}" ${a.id === n.account ? 'selected' : ''}>${esc(a.name)} · ${esc(a.type)}</option>`).join('')}</select></div>`;
        } else if (!co.eligible) {
            body += `<div class="locked-offer" style="margin-top:14px">${esc(co.reason)}<div class="sub">Your score is ${fin.score}. Pay loans on time and keep card use low to raise it.</div></div>`; ok = false;
        } else {
            body += `<div class="offer"><span class="dim">Credit limit</span><span class="num">${esc(money(co.limit))}</span><span class="dim">APR</span><span class="num">${esc(pct(co.apr))}</span><span class="dim">Statement every</span><span class="num">${fin.statementDays} days</span><span class="dim">Pay minimum within</span><span class="num">${fin.paymentDays} days</span><span class="dim">Late fee</span><span class="num">${esc(money(fin.fees.lateCard))}</span></div>
                <p class="faint" style="margin-top:10px;font-size:11.5px">Applying is recorded on your credit file.</p>`;
        }
        if (ok) body += `<div class="field"><label>choose a 4-digit pin</label>${pinInputs('pinNc')}</div><div style="margin-top:22px">${holdBtn('ncGo', n.kind === 'debit' ? `Issue debit card · ${money(fin.fees.debit)}` : 'Apply for credit card', 'hold')}</div>`;
        return body;
    }

    /* ---------------- loans ---------------- */
    function quote(amount, rate, n) {
        const fin = S.finance, years = n * fin.loanOffer.intervalHours / 8760;
        const total = amount + Math.ceil(amount * rate * years);
        return { total, inst: Math.ceil(total / n), fee: Math.floor(amount * fin.loanOffer.fee) };
    }

    function loans() {
        const fin = S.finance, o = fin.loanOffer;
        const days = Math.round(o.intervalHours / 24);
        let left;
        if (o.eligible) {
            if (!S.loan.term || !o.terms.includes(S.loan.term)) S.loan.term = o.terms[Math.min(1, o.terms.length - 1)];
            S.loan.amount = Math.max(500, Math.min(o.max, S.loan.amount));
            left = `<span class="kicker">borrow</span>
                <div class="big" id="lnAmt" style="font-size:52px">${esc(money(S.loan.amount))}</div>
                <input type="range" class="range" id="lnRange" min="500" max="${o.max}" step="500" value="${S.loan.amount}">
                <div class="range-ends"><span>${esc(money(500))}</span><span>up to ${esc(money(o.max))} at your score</span></div>
                <div class="field"><label>repay over</label><div class="terms">${o.terms.map((t) => `<button class="${S.loan.term === t ? 'on' : ''}" data-act="lnTerm" data-v="${t}"><div class="t1">${t}×</div><div class="t2">${t * days} days · every ${days}d</div></button>`).join('')}</div></div>
                <div class="summary" id="lnSum"></div>
                <div style="margin-top:18px">${holdBtn('lnGo', 'Accept loan', 'hold to sign')}</div>`;
        } else {
            left = `<span class="kicker">borrow</span><div class="locked-offer"><div class="big">—</div><div style="margin-top:10px">${esc(o.reason)}</div><div class="sub">Current score ${fin.score} · ${esc(fin.band)}</div></div>`;
        }
        const active = fin.loans;
        const right = active.length ? active.map(loanCard).join('') : '<div class="empty">No loans. Borrowing and repaying on time is the fastest way to build your score.</div>';
        return `<div class="view">
            <div class="view-h"><div><div class="kicker">rate set by your credit score</div><h1>Loans</h1></div></div>
            <div class="loans-wrap">
                <div class="panel cm">${left}</div>
                <div class="panel cm"><div class="panel-h"><span class="kicker">your loans</span><span class="faint mono">grace ${o.graceHours}h · late fee ${esc(money(fin.fees.lateLoan))}</span></div>${right}</div>
            </div>
        </div>`;
    }

    function loanCard(l) {
        const pill = l.status === 'defaulted' ? '<span class="pill bad">defaulted</span>' : l.late ? '<span class="pill warn">payment due</span>' : '<span class="pill ok">active</span>';
        const ticks = Array.from({ length: l.installments }, (_, i) => `<i class="${i < l.paid ? 'paid' : i === l.paid && l.status === 'active' ? 'next' : ''}"></i>`).join('');
        const next = Math.min(l.installment, l.remaining);
        return `<div class="loan">
            <div class="loan-h"><div><span class="mono">${esc(l.id)}</span> <span class="faint">· ${esc(money(l.principal))} at ${esc(pct(l.rate))}</span></div>${pill}</div>
            <div class="ticks">${ticks}</div>
            <div class="range-ends"><span>${l.paid}/${l.installments} paid</span><span>${l.missed ? `${l.missed} missed` : 'no missed payments'}</span></div>
            <div class="loan-kv">
                <div><div class="kicker">remaining</div><div class="v">${esc(money(l.remaining))}</div></div>
                <div><div class="kicker">next payment</div><div class="v">${l.status === 'active' ? esc(money(next)) : '—'}</div></div>
                <div><div class="kicker">due</div><div class="v ${l.late ? 'down' : ''}">${l.status === 'active' ? esc(until(l.nextDue)) : 'now'}</div></div>
            </div>
            <div class="actions">
                ${l.status === 'active' ? `<button class="btn" data-act="lnPay" data-v="${esc(l.id)}">Pay ${esc(money(next))}</button>` : ''}
                <button class="btn" data-act="lnPayoff" data-v="${esc(l.id)}">Pay off ${esc(money(l.remaining))}</button>
            </div>
        </div>`;
    }

    function refreshLoan() {
        const fin = S.finance; if (!fin || !fin.loanOffer.eligible) return;
        const o = fin.loanOffer, q = quote(S.loan.amount, o.rate, S.loan.term);
        const first = nowS() + o.intervalHours * 3600;
        const el = $('#lnAmt'); if (el) el.textContent = money(S.loan.amount);
        const r = $('#lnRange'); if (r) r.style.setProperty('--p', `${((S.loan.amount - 500) / (o.max - 500 || 1)) * 100}%`);
        const sum = $('#lnSum');
        if (sum) sum.innerHTML = `
            <div class="r"><span>Rate</span><span class="num">${esc(pct(o.rate))} / yr</span></div>
            <div class="r"><span>${S.loan.term} payments of</span><span class="num">${esc(money(q.inst))}</span></div>
            <div class="r"><span>First payment</span><span class="num">${esc(date(first))}</span></div>
            <div class="r"><span>Setup fee (${esc(pct(o.fee))})</span><span class="num down">−${esc(money(q.fee))}</span></div>
            <div class="r"><span>Paid to you now</span><span class="num up">${esc(money(S.loan.amount - q.fee))}</span></div>
            <div class="r total"><span>Total to repay</span><span class="num">${esc(money(q.total))}</span></div>`;
    }

    /* ---------------- credit ---------------- */
    function gauge(fin) {
        const W = 440, H = 250, cx = W / 2, cy = 168, R = 140, N = 46;
        const a0 = Math.PI * 1.12, a1 = Math.PI * -0.12; // sweep from lower-left to lower-right
        const frac = (fin.score - fin.min) / (fin.max - fin.min);
        let ticks = '';
        for (let i = 0; i <= N; i++) {
            const t = i / N, a = a0 + (a1 - a0) * t;
            const r1 = R - 16, r2 = R + (i % 5 === 0 ? 4 : 0);
            const x1 = cx + Math.cos(a) * r1, y1 = cy - Math.sin(a) * r1, x2 = cx + Math.cos(a) * r2, y2 = cy - Math.sin(a) * r2;
            const on = t <= frac + 1e-6;
            ticks += `<line x1="${x1.toFixed(1)}" y1="${y1.toFixed(1)}" x2="${x2.toFixed(1)}" y2="${y2.toFixed(1)}" stroke="${on ? '#9d6bff' : '#2d323a'}" stroke-width="${i % 5 === 0 ? 3 : 2}" />`;
        }
        const labels = [fin.min, 580, 670, 740, 800, fin.max].map((v) => {
            const t = (v - fin.min) / (fin.max - fin.min), a = a0 + (a1 - a0) * t, r = R + 20;
            return `<text x="${(cx + Math.cos(a) * r).toFixed(1)}" y="${(cy - Math.sin(a) * r + 4).toFixed(1)}" fill="#5d6570" font-family="Geist Mono, monospace" font-size="10" text-anchor="middle">${v}</text>`;
        }).join('');
        const am = a0 + (a1 - a0) * frac;
        const mx = cx + Math.cos(am) * (R - 28), my = cy - Math.sin(am) * (R - 28);
        return `<svg viewBox="0 0 ${W} ${H}">${ticks}${labels}<circle cx="${mx.toFixed(1)}" cy="${my.toFixed(1)}" r="4" fill="#e6eaef"/></svg>`;
    }

    function creditView() {
        const fin = S.finance;
        const r = fin.rules || {};
        const rule = (label, v) => `<div><span>${esc(label)}</span><span class="num ${v >= 0 ? 'up' : 'down'}">${v >= 0 ? '+' : ''}${v}</span></div>`;
        const factors = fin.factors.map((f) => {
            const w = Math.min(50, Math.abs(f.impact) / 1.5);
            return `<div class="factor"><div><div>${esc(f.label)}</div><div class="f2">${esc(f.detail)}</div></div>
                <div class="bar"><i class="${f.impact >= 0 ? 'p' : 'n'}" style="width:${w}%"></i></div>
                <div class="imp ${f.impact > 0 ? 'up' : f.impact < 0 ? 'down' : 'faint'}">${f.impact > 0 ? '+' : ''}${f.impact}</div></div>`;
        }).join('');
        const hist = fin.history.length ? fin.history.map((h) => `<div class="h"><span class="d">${esc(date(h.t))}</span><span>${esc(h.label)}</span><span class="x ${h.delta >= 0 ? 'up' : 'down'}">${h.delta >= 0 ? '+' : ''}${h.delta}</span></div>`).join('') : '<div class="empty">Your file is empty. Every loan and card payment is recorded here.</div>';
        return `<div class="view">
            <div class="view-h"><div><div class="kicker">file opened ${esc(date(fin.created || nowS()))}</div><h1>Credit score</h1></div></div>
            <div class="credit-wrap">
                <div class="panel cm">
                    <div class="gauge">${gauge(fin)}<div class="score"><div class="s">${fin.score}</div><div class="b">${esc(fin.band)}</div></div></div>
                    <div class="kicker" style="margin:6px 0 10px">what moves it</div>
                    <div class="rules">
                        ${rule('Loan payment on time', r.loanOnTime ?? 0)}${rule('Loan repaid', r.loanPaidOff ?? 0)}
                        ${rule('Card paid on time', r.cardOnTime ?? 0)}${rule('Application', r.inquiry ?? 0)}
                        ${rule('Card payment late', r.cardLate ?? 0)}${rule('Loan payment missed', r.loanMissed ?? 0)}
                        ${rule('Loan defaulted', r.loanDefault ?? 0)}
                    </div>
                </div>
                <div class="grid" style="align-content:start">
                    <div class="panel cm"><div class="panel-h"><span class="kicker">factors right now</span><span class="faint mono">vs. ${'start'}</span></div>${factors}</div>
                    <div class="panel cm"><div class="panel-h"><span class="kicker">history</span><span class="faint mono">${fin.history.length} entries</span></div><div class="hist">${hist}</div></div>
                </div>
            </div>
        </div>`;
    }

    const VIEWS = { overview, move: moveMoney, cards, loans, credit: creditView };

    /* ============================================================
       ATM
       ============================================================ */
    function renderAtm() {
        let body = '';
        if (S.atmStage === 'insert') {
            body = `<div class="slot-title">Insert your card</div>
                <div class="slot-sub">Choose a card from your pockets.</div>
                <div class="fan">${S.atmCards.map((c) => `<button data-act="atmPick" data-v="${esc(c.number)}">${cardHTML(c)}<div class="meta">${esc(c.type)} · ${esc(c.holder)} ${c.status !== 'active' ? `· <span class="down">${esc(c.status)}</span>` : ''}</div></button>`).join('')}</div>
                <div class="slot"></div>`;
        } else if (S.atmStage === 'pin') {
            const c = S.atmCard;
            body = `<div class="pinpad">
                <div>
                    ${cardHTML(c, true)}
                    <div class="slot-title" style="margin-top:26px">Enter PIN</div>
                    <div class="slot-sub">Card •••• ${esc(c.last4)} · keypad or keyboard</div>
                    <div class="pin-dots" id="dots">${[0, 1, 2, 3].map((i) => `<i class="${i < S.pin.length ? 'f' : ''}"></i>`).join('')}</div>
                    <div class="pin-msg ${S.pinErr ? 'err' : ''}">${esc(S.pinMsg)}</div>
                    <button class="txt-btn" data-act="atmBack" style="margin-top:18px">← use another card</button>
                </div>
                <div class="keys">${[1, 2, 3, 4, 5, 6, 7, 8, 9].map((d) => `<button data-act="key" data-v="${d}">${d}</button>`).join('')}
                    <button class="k-clr" data-act="key" data-v="clr">clear</button><button data-act="key" data-v="0">0</button><button class="k-ok" data-act="key" data-v="ok">enter</button></div>
            </div>`;
        } else {
            const a = S.accounts[0];
            const credit = a && a.isCredit;
            const fee = S.finance ? S.finance.fees.advance : 0.05;
            body = `<div class="atm-menu">
                <div>
                    <div class="kicker">${credit ? 'available credit' : esc(a.type) + ' · available'}</div>
                    <div class="big" style="font-size:56px">${bigMoney(a.amount)}</div>
                    <div class="sub">${esc(a.name)} ${S.atmCard ? `· card •••• ${esc(S.atmCard.last4)}` : ''}</div>
                    ${credit ? `<div class="frozen-note" style="border-color:var(--accent);color:var(--text-2)">Credit card cash advance. A ${esc(pct(fee))} fee is added to your card balance, and interest applies from the next statement.</div>` : ''}
                    <div class="kicker" style="margin-top:28px">recent</div>
                    <div>${(a.transactions || []).slice(0, 4).map(txRow).join('') || '<div class="empty">No recent activity.</div>'}</div>
                </div>
                <div>
                    <div class="kicker">${credit ? 'cash advance' : 'withdraw cash'}</div>
                    <div class="cash-grid">${[20, 50, 100, 200, 500, 1000].map((v) => `<button data-act="atmQuick" data-v="${v}">${esc(money(v))}${credit ? `<small>+${esc(money(Math.ceil(v * fee)))} fee</small>` : '<small>cash</small>'}</button>`).join('')}</div>
                    <div class="field"><label>other amount</label><input id="atmAmt" inputmode="numeric" placeholder="0" value="${esc(S.atmAmt)}"></div>
                    <div style="margin-top:14px">${holdBtn('atmGo', 'Withdraw', 'hold', !num(S.atmAmt), 'id="atmGo"')}</div>
                    <button class="btn" data-act="close" style="width:100%;margin-top:10px">Eject card</button>
                </div>
            </div>`;
        }
        app.innerHTML = `<div class="veil"></div><div class="frame atm-frame"><div class="atm">
            ${topbar(`atm / <b>${S.atmStage === 'insert' ? 'card' : S.atmStage === 'pin' ? 'verify' : 'cash'}</b>`, S.atmStage === 'menu' ? 'eject' : 'cancel')}
            <div class="atm-body">${body}${S.busy ? '<div class="busy"><span class="boot-bar"><i></i></span></div>' : ''}</div>
        </div></div>`;
        afterRender();
        fit();
        tickClock();
    }

    async function atmSubmitPin() {
        if (S.pin.length !== 4) return;
        setBusy(true);
        const res = await post('atmAuth', { number: S.atmCard.number, pin: S.pin });
        setBusy(false);
        S.pin = '';
        if (res && res.ok) {
            S.accounts = res.accounts || [];
            S.sel = S.accounts[0] && S.accounts[0].id;
            S.atmForeign = !!res.foreign;
            S.atmStage = 'menu';
            S.pinMsg = ''; S.pinErr = false;
            render();
        } else {
            S.pinMsg = (res && res.msg) || 'Card declined.';
            S.pinErr = true;
            if (res && res.locked) { S.atmCard.status = 'locked'; }
            render();
            const d = $('#dots'); if (d) { d.classList.add('shake'); }
        }
    }

    async function atmGo(amount) {
        const a = S.accounts[0];
        amount = num(amount);
        if (!amount || !a) return;
        setBusy(true);
        let res;
        if (a.isCredit) res = await post('cashAdvance', { amount });
        else if (S.atmForeign) res = await post('atmForeignWithdraw', { amount });
        else res = await post('withdraw', { fromAccount: a.id, amount, comment: 'ATM withdrawal', stateid: '' });
        setBusy(false);
        if (Array.isArray(res)) {
            S.accounts = res.filter((x) => x.id === a.id);
            if (!S.accounts.length) S.accounts = [a];
            toast(`${money(amount)} dispensed.`, 'ok');
        } else if (res && res.ok) {
            S.accounts = res.accounts;
            toast(res.msg || `${money(amount)} dispensed.`, 'ok');
        } else if (res && res.msg) toast(res.msg, 'err');
        S.atmAmt = '';
        render();
    }

    /* ============================================================
       render + events
       ============================================================ */
    function render() {
        if (!S.visible) return;
        if (S.atm) renderAtm(); else renderTerminal();
    }

    function setBusy(v) {
        S.busy = v;
        const host = $('#main') || $('.atm-body');
        if (!host) return;
        const b = host.querySelector(':scope > .busy');
        if (v && !b) host.insertAdjacentHTML('beforeend', '<div class="busy"><span class="boot-bar"><i></i></span></div>');
        if (!v && b) b.remove();
    }

    function afterRender() {
        if (!S.atm && S.view === 'move') refreshMove();
        if (!S.atm && S.view === 'loans') refreshLoan();
        const atmAmt = $('#atmAmt');
        if (atmAmt) atmAmt.addEventListener('input', () => { atmAmt.value = atmAmt.value.replace(/\D/g, ''); S.atmAmt = atmAmt.value; $('#atmGo').disabled = !num(S.atmAmt); });
    }

    let clockTimer = null;
    function tickClock() {
        const upd = () => { const c = $('#clock'); if (!c) return; const d = new Date(); c.textContent = [d.getHours(), d.getMinutes(), d.getSeconds()].map((v) => String(v).padStart(2, '0')).join(':'); };
        upd();
        if (!clockTimer) clockTimer = setInterval(upd, 1000);
    }

    function closeUi() {
        if (!S.visible) return;
        S.visible = false;
        app.classList.add('is-hidden');
        app.innerHTML = '';
        boot.classList.add('is-hidden');
        post('closeInterface');
    }

    async function refreshFinance() {
        if (S.atm || !S.finance) return;
        const f = await post('getFinance');
        if (f && typeof f === 'object' && 'score' in f) { S.finance = f; render(); }
    }

    async function finAct(name, data, after) {
        setBusy(true);
        const res = await post(name, data);
        setBusy(false);
        if (!res) { toast('Request failed.', 'err'); return; }
        if (res.accounts) S.accounts = res.accounts;
        if (res.finance) S.finance = res.finance;
        if (res.msg) toast(res.msg, res.ok ? 'ok' : 'err');
        if (res.ok && after) after(res);
        render();
    }

    function exportCsv() {
        const a = acc(), tx = a && a.transactions;
        if (!tx || !tx.length) return toast('No transactions to export.');
        const keys = Object.keys(tx[0]);
        const csv = [keys.join(',')].concat(tx.map((t) => keys.map((k) => JSON.stringify(t[k] ?? '')).join(','))).join('\r\n');
        const ta = document.createElement('textarea'); ta.value = csv; document.body.appendChild(ta); ta.select();
        try { document.execCommand('copy'); } catch { /* noop */ }
        ta.remove();
        toast('Transactions copied to clipboard.', 'ok');
    }

    const ACT = {
        close: closeUi,
        nav: (v) => { S.view = v; S.pinEdit = null; render(); },
        acc: (v) => { S.sel = S.accounts.find((a) => String(a.id) === v)?.id ?? S.sel; render(); },
        export: exportCsv,
        mmKind: (v) => { S.mm.kind = v; render(); },
        mmAdd: (v) => { S.mm.amount = String(num(S.mm.amount) + Number(v)); render(); },
        mmAll: () => { const a = acc(); S.mm.amount = String(Math.floor(S.mm.kind === 'deposit' ? (me().cash || 0) : a.amount)); render(); },
        mmClear: () => { S.mm.amount = ''; render(); },
        mmGo,
        cardSel: (v) => { S.cardSel = v; S.pinEdit = null; render(); },
        ncKind: (v) => { S.newCard.kind = v; render(); },
        ncGo: () => {
            const pin = readPin('pinNc');
            if (!/^\d{4}$/.test(pin)) return toast('Choose a 4-digit PIN.', 'err');
            const n = S.newCard;
            if (n.kind === 'debit') finAct('cardIssue', { account: n.account, pin }, (r) => { const c = r.finance.cards[r.finance.cards.length - 1]; S.cardSel = c ? c.number : 'new'; });
            else finAct('cardApply', { pin }, (r) => { const c = r.finance.cards.find((x) => x.type === 'credit'); S.cardSel = c ? c.number : 'new'; });
        },
        cardToggle: () => finAct('cardToggle', { number: S.cardSel }),
        cardReplace: () => finAct('cardReplace', { number: S.cardSel }, (r) => { const c = r.finance.cards[r.finance.cards.length - 1]; if (c) S.cardSel = c.number; }),
        cardCancel: () => finAct('cardCancel', { number: S.cardSel }, () => { S.cardSel = null; }),
        pinEdit: () => { S.pinEdit = S.cardSel; render(); setTimeout(() => { const i = $('#pinNew input'); if (i) i.focus(); }, 0); },
        pinCancel: () => { S.pinEdit = null; render(); },
        pinSave: () => {
            const pin = readPin('pinNew');
            if (!/^\d{4}$/.test(pin)) return toast('PIN must be 4 digits.', 'err');
            finAct('cardPin', { number: S.cardSel, pin }, () => { S.pinEdit = null; });
        },
        cardPayMin: () => { const c = S.finance.cards.find((x) => x.number === S.cardSel); $('#cardPayAmt').value = c.minDue || c.balance; },
        cardPayAll: () => { const c = S.finance.cards.find((x) => x.number === S.cardSel); $('#cardPayAmt').value = c.balance; },
        cardPay: () => { const v = num($('#cardPayAmt').value); if (!v) return toast('Enter an amount.', 'err'); finAct('cardPay', { number: S.cardSel, amount: v }); },
        lnTerm: (v) => { S.loan.term = Number(v); render(); },
        lnGo: () => finAct('loanApply', { amount: S.loan.amount, term: S.loan.term }),
        lnPay: (v) => finAct('loanPay', { id: v }),
        lnPayoff: (v) => finAct('loanPayoff', { id: v }),
        atmPick: (v) => {
            const c = S.atmCards.find((x) => x.number === v);
            if (!c) return;
            S.atmCard = c; S.pin = ''; S.pinMsg = c.status !== 'active' ? `This card is ${c.status}.` : ''; S.pinErr = c.status !== 'active';
            S.atmStage = 'pin'; render();
        },
        atmBack: () => { S.atmStage = 'insert'; S.atmCard = null; S.pin = ''; S.pinMsg = ''; render(); },
        key: (v) => pinKey(v),
        atmQuick: (v) => atmGo(v),
        atmGo: () => atmGo(S.atmAmt),
    };

    function pinKey(v) {
        if (S.atmStage !== 'pin') return;
        if (v === 'clr') S.pin = '';
        else if (v === 'back') S.pin = S.pin.slice(0, -1);
        else if (v === 'ok') return atmSubmitPin();
        else if (S.pin.length < 4) S.pin += v;
        S.pinMsg = S.pinErr ? S.pinMsg : ''; S.pinErr = false;
        const d = $('#dots');
        if (d) d.innerHTML = [0, 1, 2, 3].map((i) => `<i class="${i < S.pin.length ? 'f' : ''}"></i>`).join('');
        if (S.pin.length === 4) setTimeout(atmSubmitPin, 180);
    }

    app.addEventListener('click', (e) => {
        const b = e.target.closest('[data-act]');
        if (!b || b.disabled) return;
        const fn = ACT[b.dataset.act];
        if (fn) fn(b.dataset.v, b);
    });

    // hold-to-confirm
    let holdT = null, holdEl = null;
    function holdStart(e) {
        const b = e.target.closest('.hold');
        if (!b || b.disabled) return;
        holdEl = b; b.classList.add('pressing');
        holdT = setTimeout(() => {
            b.classList.remove('pressing'); b.classList.add('fired');
            setTimeout(() => b.classList.remove('fired'), 400);
            holdT = null; holdEl = null;
            const fn = ACT[b.dataset.hold]; if (fn) fn();
        }, 750);
    }
    function holdEnd() {
        if (holdT) { clearTimeout(holdT); holdT = null; }
        if (holdEl) { holdEl.classList.remove('pressing'); holdEl = null; }
    }
    app.addEventListener('pointerdown', holdStart);
    window.addEventListener('pointerup', holdEnd);
    app.addEventListener('pointerleave', holdEnd);

    app.addEventListener('input', (e) => {
        const t = e.target;
        if (t.id === 'q') { S.q = t.value; const a = acc(); const q = S.q.toLowerCase(); const list = (a.transactions || []).filter((x) => !q || [x.message, x.trans_id, x.receiver, x.issuer, x.title].some((v) => String(v ?? '').toLowerCase().includes(q))).slice(0, 60); $('#txList').innerHTML = list.length ? list.map(txRow).join('') : `<div class="empty">${esc(L.trans_not_found)}</div>`; }
        if (t.id === 'mmAmt') { t.value = t.value.replace(/[^\d]/g, ''); S.mm.amount = t.value; refreshMove(); }
        if (t.id === 'mmTo') { S.mm.to = t.value; refreshMove(); }
        if (t.id === 'mmNote') { S.mm.note = t.value; }
        if (t.id === 'lnRange') { S.loan.amount = Number(t.value); refreshLoan(); }
        if (t.id === 'ncAcc') { S.newCard.account = t.value; }
        if (t.dataset.pin !== undefined) {
            t.value = t.value.replace(/\D/g, '').slice(-1);
            if (t.value && t.nextElementSibling) t.nextElementSibling.focus();
        }
    });
    app.addEventListener('change', (e) => { if (e.target.id === 'ncAcc') S.newCard.account = e.target.value; });
    app.addEventListener('keydown', (e) => {
        const t = e.target;
        if (t.dataset && t.dataset.pin !== undefined && e.key === 'Backspace' && !t.value && t.previousElementSibling) t.previousElementSibling.focus();
    });

    // card tilt
    app.addEventListener('pointermove', (e) => {
        const wrap = $('#tilt'); if (!wrap) return;
        const card = wrap.firstElementChild, r = wrap.getBoundingClientRect();
        const x = (e.clientX - r.left) / r.width, y = (e.clientY - r.top) / r.height;
        if (x < -0.3 || x > 1.3 || y < -0.3 || y > 1.3) { card.style.transform = ''; return; }
        card.style.transform = `rotateY(${(x - 0.5) * 16}deg) rotateX(${(0.5 - y) * 12}deg)`;
        card.style.setProperty('--mx', `${x * 100}%`); card.style.setProperty('--my', `${y * 100}%`);
    });

    window.addEventListener('keydown', (e) => {
        if (!S.visible) return;
        if (e.code === 'Escape') {
            if (S.atm && S.atmStage === 'pin') return ACT.atmBack();
            return closeUi();
        }
        const typing = /INPUT|SELECT|TEXTAREA/.test(document.activeElement && document.activeElement.tagName);
        if (S.atm && S.atmStage === 'pin') {
            if (/^\d$/.test(e.key)) pinKey(e.key);
            else if (e.key === 'Backspace') pinKey('back');
            else if (e.key === 'Enter') pinKey('ok');
            return;
        }
        if (!S.atm && !typing && /^[1-5]$/.test(e.key)) {
            const visible = NAV.filter(([k]) => hasFin() || k === 'overview' || k === 'move');
            const v = visible[Number(e.key) - 1];
            if (v) ACT.nav(v[0]);
        }
    });

    /* ---------------- messages ---------------- */
    window.addEventListener('message', ({ data }) => {
        if (!data || !data.action) return;
        switch (data.action) {
            case 'setLoading':
                if (S.visible) setBusy(!!data.status);
                else boot.classList.toggle('is-hidden', !data.status);
                break;
            case 'setVisible':
                boot.classList.add('is-hidden');
                S.atm = !!data.atm;
                S.accounts = Array.isArray(data.accounts) ? data.accounts : [];
                S.sel = S.accounts[0] && S.accounts[0].id;
                S.finance = data.finance || null;
                S.view = 'overview'; S.q = ''; S.busy = !!data.loading; S.pinEdit = null;
                S.mm = { kind: S.atm ? 'withdraw' : 'withdraw', amount: '', to: '', note: '' };
                S.atmCards = data.atmCards || [];
                S.atmStage = S.atm && S.atmCards.length ? 'insert' : 'menu';
                S.atmCard = null; S.atmForeign = false; S.pin = ''; S.pinMsg = ''; S.atmAmt = '';
                S.visible = !!data.status;
                app.classList.toggle('is-hidden', !S.visible);
                render();
                break;
            case 'notify':
                toast(data.status);
                break;
            case 'updateLocale':
                if (data.translations) L = Object.assign({}, L, data.translations);
                if (data.currency) currency = data.currency;
                render();
                break;
        }
    });

    /* ============================================================
       browser preview (outside FiveM)
       ============================================================ */
    let MOCK = null;
    function mockFinance() {
        const f = MOCK.fin;
        f.now = nowS();
        f.loanOffer.eligible = f.loans.filter((l) => l.status === 'active').length === 0;
        f.loanOffer.reason = f.loanOffer.eligible ? undefined : 'You already have the maximum number of active loans.';
        f.creditOffer = f.cards.some((c) => c.type === 'credit') ? { eligible: false, reason: 'You already hold a credit card.' } : { eligible: true, limit: 10000, apr: 0.2 };
        return JSON.parse(JSON.stringify(f));
    }
    function mockReply(ok, msg) { return { ok, msg, accounts: JSON.parse(JSON.stringify(MOCK.accounts)), finance: mockFinance() }; }
    function mock(name, d) {
        const A = MOCK.accounts, F = MOCK.fin, me0 = A[0];
        const tx = (type, amt, msg, other) => ({ trans_id: Math.random().toString(16).slice(2, 10) + '-' + Math.random().toString(16).slice(2, 6), title: 'Personal Account / ' + me0.id, amount: amt, trans_type: type, receiver: type === 'withdraw' ? other : me0.name, issuer: type === 'withdraw' ? me0.name : other, message: msg, time: nowS() });
        switch (name) {
            case 'closeInterface': setTimeout(() => window.postMessage({ action: 'setVisible', status: true, accounts: A, finance: mockFinance(), atm: /atm/.test(location.hash), atmCards: /atm/.test(location.hash) ? F.cards : undefined }), 900); return 'ok';
            case 'getFinance': return mockFinance();
            case 'deposit': case 'withdraw': case 'transfer': {
                const a = A.find((x) => x.id === d.fromAccount) || me0;
                if (name !== 'deposit' && d.amount > a.amount) { toast('Account does not have enough funds!', 'err'); return false; }
                if (name === 'deposit') { a.amount += d.amount; me0.cash -= d.amount; } else { a.amount -= d.amount; if (name === 'withdraw') me0.cash += d.amount; }
                a.transactions.unshift(tx(name === 'deposit' ? 'deposit' : 'withdraw', d.amount, d.comment || `${name} ${money(d.amount)}`, name === 'transfer' ? d.stateid : 'ATM'));
                return JSON.parse(JSON.stringify(A));
            }
            case 'loanApply': {
                const years = d.term * 168 / 8760, total = d.amount + Math.ceil(d.amount * F.loanOffer.rate * years);
                F.loans.push({ id: 'L' + Math.floor(1e6 + Math.random() * 9e6), principal: d.amount, total, remaining: total, rate: F.loanOffer.rate, installments: d.term, paid: 0, installment: Math.ceil(total / d.term), nextDue: nowS() + 7 * 86400, missed: 0, status: 'active', created: nowS(), late: false });
                me0.amount += d.amount - Math.floor(d.amount * 0.02);
                F.history.unshift({ t: nowS(), delta: -5, label: 'Loan application' }); F.score -= 5;
                return mockReply(true, `Loan approved. ${money(d.amount - Math.floor(d.amount * 0.02))} paid into your account.`);
            }
            case 'loanPay': case 'loanPayoff': {
                const l = F.loans.find((x) => x.id === d.id);
                const amt = name === 'loanPay' ? Math.min(l.installment, l.remaining) : l.remaining;
                if (me0.amount < amt) return mockReply(false, 'Account does not have enough funds!');
                me0.amount -= amt; l.remaining -= amt;
                if (name === 'loanPay') { l.paid++; l.nextDue += 7 * 86400; l.late = false; F.history.unshift({ t: nowS(), delta: 6, label: `Loan ${l.id} installment on time` }); F.score += 6; }
                if (l.remaining <= 0) { F.loans = F.loans.filter((x) => x !== l); F.history.unshift({ t: nowS(), delta: 25, label: `Loan ${l.id} repaid` }); F.score += 25; }
                return mockReply(true, name === 'loanPay' ? `Installment of ${money(amt)} paid.` : `Loan ${l.id} cleared.`);
            }
            case 'cardIssue': case 'cardApply': {
                const credit = name === 'cardApply';
                const number = (credit ? '88479' : '88470') + String(Math.floor(Math.random() * 1e11)).padStart(11, '0');
                const accName = (A.find((x) => x.id === d.account) || me0).name;
                F.cards.push(Object.assign({ number, last4: number.slice(-4), type: credit ? 'credit' : 'debit', holder: me0.name, account: d.account || me0.id, accountName: accName, status: 'active', held: true, created: nowS() },
                    credit ? { limit: 10000, balance: 0, available: 10000, apr: 0.2, minDue: 0, dueDate: 0, nextStatement: nowS() + 7 * 86400, transactions: [] } : {}));
                if (!credit) me0.amount -= 50; else { F.history.unshift({ t: nowS(), delta: -5, label: 'Credit card application' }); F.score -= 5; }
                return mockReply(true, credit ? `Approved. $10,000 limit on card •••• ${number.slice(-4)}.` : `Debit card •••• ${number.slice(-4)} issued.`);
            }
            case 'cardToggle': { const c = F.cards.find((x) => x.number === d.number); c.status = c.status === 'active' ? 'frozen' : 'active'; return mockReply(true, c.status === 'frozen' ? 'Card frozen. It will be declined everywhere.' : 'Card unfrozen.'); }
            case 'cardPin': { const c = F.cards.find((x) => x.number === d.number); if (c.status === 'locked') c.status = 'active'; MOCK.pins[c.number] = d.pin; return mockReply(true, 'PIN updated.'); }
            case 'cardReplace': { const c = F.cards.find((x) => x.number === d.number); const n = Object.assign({}, c, { number: c.number.slice(0, 5) + String(Math.floor(Math.random() * 1e11)).padStart(11, '0') }); n.last4 = n.number.slice(-4); F.cards = F.cards.filter((x) => x !== c); F.cards.push(n); me0.amount -= 150; return mockReply(true, `Card •••• ${c.last4} blocked. New card •••• ${n.last4} issued.`); }
            case 'cardCancel': { const c = F.cards.find((x) => x.number === d.number); if (c.type === 'credit' && c.balance > 0) return mockReply(false, 'Pay the balance before closing this card.'); F.cards = F.cards.filter((x) => x !== c); return mockReply(true, `Card •••• ${c.last4} closed.`); }
            case 'cardPay': { const c = F.cards.find((x) => x.number === d.number); const amt = Math.min(d.amount, c.balance); me0.amount -= amt; c.balance -= amt; c.available = c.limit - c.balance; c.minDue = Math.max(0, c.minDue - amt); return mockReply(true, `${money(amt)} paid to card •••• ${c.last4}.`); }
            case 'atmAuth': {
                const c = F.cards.find((x) => x.number === d.number);
                if (c.status !== 'active') return { ok: false, msg: `Card ${c.status}.` };
                if ((MOCK.pins[c.number] || '1234') !== d.pin) { MOCK.fails = (MOCK.fails || 0) + 1; const left = 3 - MOCK.fails; if (left <= 0) { c.status = 'locked'; MOCK.fails = 0; return { ok: false, msg: 'Too many wrong PINs. Card locked.', locked: true }; } return { ok: false, msg: `Wrong PIN. ${left} attempt${left === 1 ? '' : 's'} left.` }; }
                MOCK.fails = 0;
                if (c.type === 'credit') return { ok: true, card: c, accounts: [{ id: 'card:' + c.number, type: 'Credit', name: 'Credit •••• ' + c.last4, amount: c.limit - c.balance, cash: me0.cash, transactions: c.transactions, isCredit: true }] };
                return { ok: true, card: c, accounts: [JSON.parse(JSON.stringify(A.find((x) => x.id === c.account) || me0))] };
            }
            case 'cashAdvance': { const c = F.cards.find((x) => x.type === 'credit'); const fee = Math.ceil(d.amount * 0.05); if (c.balance + d.amount + fee > c.limit) return { ok: false, msg: 'Over your available credit.' }; c.balance += d.amount + fee; c.available = c.limit - c.balance; me0.cash += d.amount; c.transactions.unshift(tx('withdraw', d.amount + fee, `ATM cash ${money(d.amount)} + ${money(fee)} fee`, 'Cash advance')); return { ok: true, msg: `${money(d.amount)} dispensed. ${money(fee)} fee added.`, accounts: [{ id: 'card:' + c.number, type: 'Credit', name: 'Credit •••• ' + c.last4, amount: c.available, cash: me0.cash, transactions: c.transactions, isCredit: true }] }; }
        }
        return false;
    }

    if (!IN_GAME) {
        const t0 = nowS(), D = 86400;
        const tx = (id, type, amt, msg, other, ago) => ({ trans_id: id, title: 'Personal Account / HXK48201', amount: amt, trans_type: type, receiver: type === 'withdraw' ? other : 'Marcus Vell', issuer: type === 'withdraw' ? 'Marcus Vell' : other, message: msg, time: t0 - ago });
        const accounts = [
            { id: 'HXK48201', type: 'Personal', name: 'Marcus Vell', frozen: 0, amount: 48217.55, cash: 1260, transactions: [
                tx('8f2c1aa0-77e1', 'withdraw', 2400, 'Rent · Alta St apt 6', 'Dynasty 8', 320),
                tx('7a91cc12-0a3b', 'deposit', 8500, 'Paycheck · November', 'Weazel News', D * 2),
                tx('6e100b3f-9c2d', 'withdraw', 140, 'ATM withdrawal', 'ATM', D * 3 + 4000),
                tx('5c7791de-11fa', 'withdraw', 3200, 'Car parts', 'Benny Ortiz', D * 5),
                tx('4b027f6a-e8b0', 'deposit', 600, 'Poker night, you won fair', 'Dana Kreig', D * 9),
                tx('3d11a0b2-4c4e', 'withdraw', 1180, 'Groceries + fuel', 'LTD Gasoline', D * 12),
                tx('3a55e021-6d71', 'deposit', 8500, 'Paycheck · October', 'Weazel News', D * 16),
                tx('2f88114b-a2c9', 'withdraw', 925.4, 'Respray', 'Los Santos Customs', D * 21),
                tx('1e0c7f22-b391', 'withdraw', 4100, 'Loan L4410293 installment', 'Los Santos Banking', D * 26),
            ] },
            { id: 'weazel', type: 'Organization', name: 'Weazel News', frozen: 0, amount: 1284300, transactions: [
                tx('9d1044aa-11c2', 'withdraw', 8500, 'Paycheck · November', 'Marcus Vell', D * 2),
                tx('9c0211ff-2b6e', 'deposit', 40000, 'Ad slots Q4', 'Lifeinvader', D * 6),
            ] },
            { id: 'vellgarage', type: 'Organization', name: 'Vell Garage LLC', frozen: 1, amount: 3120, transactions: [] },
        ];
        const fin = {
            score: 712, band: 'Good', min: 300, max: 850, created: t0 - D * 63,
            factors: [
                { key: 'age', label: 'Credit age', impact: 9, detail: '9 weeks on file' },
                { key: 'util', label: 'Card utilization', impact: 5, detail: '24% of your limit in use' },
                { key: 'history', label: 'Payment history', impact: 98, detail: '12 on time · 1 missed' },
            ],
            history: [
                { t: t0 - D * 2, delta: 4, label: 'Card •••• 7731 paid on time' },
                { t: t0 - D * 26, delta: 6, label: 'Loan L4410293 installment on time' },
                { t: t0 - D * 33, delta: -45, label: 'Loan L4410293 installment missed' },
                { t: t0 - D * 40, delta: 6, label: 'Loan L4410293 installment on time' },
                { t: t0 - D * 47, delta: -5, label: 'Credit card application' },
                { t: t0 - D * 54, delta: -5, label: 'Loan application' },
            ],
            loans: [{ id: 'L4410293', principal: 15000, total: 15519, remaining: 7760, rate: 0.13, installments: 8, paid: 4, installment: 1940, nextDue: t0 + D * 2 + 3600 * 5, missed: 1, status: 'active', created: t0 - D * 54, late: false }],
            loanOffer: { eligible: false, terms: [4, 8, 12], intervalHours: 168, fee: 0.02, graceHours: 48, max: 75000, rate: 0.13 },
            cards: [
                { number: '8847012345670219', last4: '0219', type: 'debit', holder: 'Marcus Vell', account: 'HXK48201', accountName: 'Marcus Vell', status: 'active', held: true, created: t0 - D * 60 },
                { number: '8847998877667731', last4: '7731', type: 'credit', holder: 'Marcus Vell', account: 'HXK48201', status: 'active', held: true, created: t0 - D * 47, limit: 10000, balance: 2410, available: 7590, apr: 0.2, minDue: 241, dueDate: t0 + D * 2, nextStatement: t0 + D * 6, transactions: [
                    { trans_id: 'C182736451', title: 'Ammu-Nation', amount: 1450, trans_type: 'withdraw', receiver: 'Ammu-Nation', issuer: 'Marcus Vell', message: 'Card purchase', time: t0 - D },
                    { trans_id: 'C998172635', title: 'Bean Machine', amount: 18, trans_type: 'withdraw', receiver: 'Bean Machine', issuer: 'Marcus Vell', message: 'Card purchase', time: t0 - D * 3 },
                    { trans_id: 'C552781903', title: 'Payment received', amount: 600, trans_type: 'deposit', receiver: 'Marcus Vell', issuer: 'Marcus Vell', message: 'From personal account', time: t0 - D * 4 },
                ] },
                { number: '8847055512340046', last4: '0046', type: 'debit', holder: 'Marcus Vell', account: 'weazel', accountName: 'Weazel News', status: 'frozen', held: false, created: t0 - D * 20 },
            ],
            creditOffer: { eligible: false },
            fees: { debit: 50, reissue: 150, advance: 0.05, lateCard: 75, lateLoan: 250 },
            canIssueDebit: true, statementDays: 7, paymentDays: 3,
            rules: { loanOnTime: 6, loanPaidOff: 25, loanMissed: -45, loanDefault: -120, cardOnTime: 4, cardLate: -35, inquiry: -5 },
        };
        if (/fresh/.test(location.hash)) fin.loans = [];
        MOCK = { accounts, fin, pins: {} };
        const h = location.hash;
        const view = (h.match(/view=(\w+)/) || [])[1];
        setTimeout(() => {
            window.postMessage({ action: 'setVisible', status: true, accounts, finance: mockFinance(), atm: /atm/.test(h), atmCards: /atm/.test(h) ? fin.cards.filter((c) => c.held) : undefined });
            if (view) setTimeout(() => ACT.nav(view), 30);
        }, 50);
    }
})();
