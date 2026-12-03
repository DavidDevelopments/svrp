'use strict';
// ==================== BUCKY HUD - CHAT ==================== //
// The chat feed, the input with command suggestions and history, and five looks (data-style:
// glass, bubbles, stripe, minimal, terminal). Messages come from client/chat.lua as
// { a: 'chat', t: type, ... } in the default chat resource's format, so templates, ^1 colour
// codes, suggestions and modes from other scripts all work. Loaded after app.js and uses its helpers.

const chatEl = $('#chat');
const chatList = $('#ch-list');
const chatFeed = $('#chat .ch-feed');
const chatInput = $('#ch-input');
const chatSug = $('#ch-sug');

const Chat = {
    on: false, enabled: true, max: 100, maxLength: 256, historyMax: 50, key: 'T', me: '',
    typing: false, hidden: false, preview: false, fresh: 0,
    templates: {
        default: '<b>{0}</b>: {1}',
        defaultAlt: '{0}',
        print: '<pre>{0}</pre>',
    },
    sug: new Map(),          // populated with BUILTIN_COMMANDS and server suggestions
    sel: 0,                  // highlighted suggestion
    shown: [],               // suggestions on screen
    modes: [],               // { name, displayName, color } from chat:addMode
    mode: -1,                // -1: everyone, else an index into modes
    history: [], hi: -1, draft: '',
};

// Names without a colour of their own get one of these, the same one every time
const NAME_COLOURS = ['#7cc4ff', '#ffb86b', '#9be58f', '#f59ad2', '#c3a6ff', '#6fe0d6', '#ffd36b', '#ff9a8a'];
const nameColour = name => {
    let h = 0;
    for (const ch of String(name)) h = (h * 31 + ch.charCodeAt(0)) >>> 0;
    return NAME_COLOURS[h % NAME_COLOURS.length];
};
// { r, g, b } as [r, g, b]; plain white (the default) and anything unreadable give null
const msgColour = c => {
    if (!Array.isArray(c) || c.length < 3 || c.slice(0, 3).some(v => typeof v !== 'number')) return null;
    const [r, g, b] = c.map(v => clamp(Math.round(v), 0, 255));
    if (r > 230 && g > 230 && b > 230) return null;
    // Too dark to read on the dark looks: lift it
    const lum = 0.299 * r + 0.587 * g + 0.114 * b;
    const k = lum < 90 ? 90 / Math.max(lum, 1) : 1;
    return `rgb(${Math.min(255, Math.round(r * k + (k > 1 ? 40 : 0)))}, ${Math.min(255, Math.round(g * k + (k > 1 ? 40 : 0)))}, ${Math.min(255, Math.round(b * k + (k > 1 ? 40 : 0)))})`;
};
const clock = () => {
    const d = new Date();
    return String(d.getHours()).padStart(2, '0') + ':' + String(d.getMinutes()).padStart(2, '0');
};

// ^0-^9 colours, ^* bold, ^_ underline, ^~ strike, ^= both, ^r plain again. Built as DOM, so
// what players type is never read as HTML.
function codes(str, into) {
    let st = { c: '', b: false, u: false, s: false };
    for (const part of String(str).split(/(\^[0-9*_~=r])/)) {
        if (/^\^[0-9*_~=r]$/.test(part)) {
            const k = part[1];
            if (k >= '0' && k <= '9') st.c = k;
            else if (k === '*') st.b = true;
            else if (k === '_') st.u = true;
            else if (k === '~') st.s = true;
            else if (k === '=') st.u = st.s = true;
            else st = { c: st.c, b: false, u: false, s: false };
            continue;
        }
        if (!part) continue;
        if (!st.c && !st.b && !st.u && !st.s) {
            into.append(part);
            continue;
        }
        const sp = document.createElement('span');
        sp.className = [st.c && 'c' + st.c, st.b && 'cb', st.u && 'cu', st.s && 'cs'].filter(Boolean).join(' ');
        sp.textContent = part;
        into.append(sp);
    }
    return into;
}

// Templates are HTML from the server's scripts (as with the default chat); their arguments are
// escaped first
function fillTemplate(html, args, params, colour) {
    html = String(html).replace('@default', Chat.templates.default);
    html = html.replace(/\{(\d+)\}/g, (m, n) => {
        if (args[n] === undefined) return m;
        const v = esc(args[n]);
        return +n === 0 && colour ? `<span style="color:${colour}">${v}</span>` : v;
    });
    html = html.replace(/\{([a-zA-Z0-9_-]+?)\}/g, (m, id) => (params && params[id] !== undefined ? esc(params[id]) : m));
    // Colour codes inside templates, the way the default chat reads them
    html = '<span>' + html.replace(/\^([0-9])/g, '</span><span class="c$1">') + '</span>';
    return html.replace(/\^[*_~=r]/g, '');
}

function buildMsg(m) {
    const args = (Array.isArray(m.args) ? m.args : m.args && typeof m.args === 'object' ? Object.values(m.args) : [])
        .map(a => (a === null || a === undefined ? '' : String(a)));
    const el = document.createElement('div');
    el.className = 'cm';
    const time = document.createElement('time');
    time.textContent = clock();
    const colour = msgColour(m.color);
    const tid = typeof m.templateId === 'string' ? m.templateId : 'default';
    const custom = typeof m.template === 'string' ? m.template
        : tid !== 'default' && tid !== 'defaultAlt' && Chat.templates[tid] ? Chat.templates[tid] : null;
    if (custom !== null) {
        el.classList.add('tpl');
        if (tid === 'print' && !m.template) el.classList.add('print');
        const body = document.createElement('div');
        body.className = 'cm-h';
        body.innerHTML = fillTemplate(custom, args, m.params, colour);
        el.append(time, body);
        return el;
    }
    if (args.length >= 2) {
        const who = args[0].replace(/\^[0-9*_~=r]/g, '');
        const me = !!Chat.me && (who === Chat.me || who.endsWith('| ' + Chat.me));
        el.classList.toggle('me', me);
        el.style.setProperty('--c', me ? 'var(--accent)' : colour || nameColour(who));
        const a = codes(args[0], document.createElement('b'));
        a.className = 'cm-a';
        const t = codes(args[1], document.createElement('span'));
        t.className = 'cm-t';
        el.append(time, a, t);
    } else {
        el.classList.add('sys');
        if (colour) el.style.setProperty('--c', colour);
        const t = codes(args[0] || '', document.createElement('span'));
        t.className = 'cm-t';
        el.append(time, t);
    }
    return el;
}

// ==================== FEED ==================== //
const atBottom = () => chatFeed.scrollHeight - chatFeed.scrollTop - chatFeed.clientHeight < 24;

function addMsg(m, sample) {
    if (!m || typeof m !== 'object') return;
    const stick = !Chat.typing || atBottom();
    const el = buildMsg(m);
    if (sample) el.classList.add('sample');
    chatList.append(el);
    const real = chatList.querySelectorAll('.cm:not(.sample)');
    for (let i = 0; i < real.length - Chat.max; i++) {
        if (!real[i].classList.contains('old')) Chat.fresh = Math.max(0, Chat.fresh - 1);
        real[i].remove();
    }
    if (!sample) {
        Chat.fresh++;
        // A message stays up for chatFade seconds, then fades out and folds away
        el.__t = setTimeout(() => {
            el.classList.add('fading');
            el.__t = setTimeout(() => {
                el.classList.add('old');
                Chat.fresh = Math.max(0, Chat.fresh - 1);
                chatShow();
            }, 600);
        }, clamp(+state.settings.chatFade || 10, 4, 30) * 1000);
    }
    chatShow();
    if (stick) chatFeed.scrollTop = chatFeed.scrollHeight;
    feedOver();
}

function clearChat() {
    chatList.querySelectorAll('.cm').forEach(el => clearTimeout(el.__t));
    chatList.innerHTML = '';
    Chat.fresh = 0;
    chatShow();
}

// Whether the feed is up: typing, previewing (menu / layout editor), or by the chosen setting
function chatShow() {
    const mode = state.settings.chatShow || 'fade';
    const any = chatList.childElementCount > 0;
    const lit = Chat.on && (Chat.typing || Chat.preview
        || (mode === 'always' && any) || (mode === 'fade' && Chat.fresh > 0));
    flag(chatEl, 'on', lit);
    flag(chatEl, 'typing', Chat.typing);
    flag(chatEl, 'pv', Chat.preview);
    flag(chatEl, 'hid', Chat.hidden && !Chat.typing);
    if (!Chat.typing) chatFeed.scrollTop = chatFeed.scrollHeight;
    feedOver();
}

// Lines scrolled past the top get a soft edge (hud.css .ch-feed.over)
const feedOver = () => flag(chatFeed, 'over', chatFeed.scrollTop > 2);
chatFeed.addEventListener('scroll', feedOver, { passive: true });

// Called from applySettings (app.js)
function chatApply() {
    const s = state.settings;
    chatEl.dataset.style = ['glass', 'bubbles', 'stripe', 'minimal', 'terminal', 'capsule'].includes(s.chatStyle) ? s.chatStyle : 'glass';
    chatEl.dataset.show = ['fade', 'always', 'hidden'].includes(s.chatShow) ? s.chatShow : 'fade';
    flag(chatEl, 'time', !!s.chatTime);
    chatShow();
    if (!Chat.typing) chatFeed.scrollTop = chatFeed.scrollHeight;
}

// The menu's Chat page and the layout editor show the feed, with a few sample lines when it's
// nearly empty so every look can be judged
const SAMPLES = () => [
    { args: ['^2* Bucky Forbes joined.'] },
    { args: ['OOC | Jay Carter', 'anyone got a tow truck near the pier?'], color: [255, 151, 133] },
    { args: ['Mia Lopez', 'meet at Legion Square in 5'] },
    { args: ['Status Check', 'Flattened / Ran over / Ran down'], color: [255, 0, 0] },
    { args: [Chat.me || 'You', 'on my way, 2 minutes'] },
    { args: ['SYSTEM', 'Your property has been seized'], color: [3, 132, 252] },
];

function chatPreview(on) {
    on = !!on && Chat.on;
    if (on === Chat.preview) return;
    Chat.preview = on;
    chatList.querySelectorAll('.cm.sample').forEach(el => el.remove());
    if (on && chatList.querySelectorAll('.cm:not(.old)').length < 3) SAMPLES().forEach(m => addMsg(m, true));
    chatShow();
    chatFeed.scrollTop = chatFeed.scrollHeight;
}

// ==================== SUGGESTIONS ==================== //
const BUILTIN_COMMANDS = {
    '/giveitem': {
        help: 'Give an item to a player',
        params: [
            { name: 'id', help: 'Player server ID (e.g. 1)' },
            { name: 'item', help: 'Item spawn name (e.g. phone, water_bottle, bandage)' },
            { name: 'amount', help: 'Quantity to give (e.g. 1)' }
        ]
    },
    '/clearinv': {
        help: 'Clear a player inventory',
        params: [{ name: 'id', help: 'Player server ID (empty = yourself)' }]
    },
    '/bkinv': {
        help: 'Inspect player inventory layout and contents',
        params: [{ name: 'id', help: 'Player server ID (empty = yourself)' }]
    },
    '/openinv': {
        help: 'Open target player inventory',
        params: [{ name: 'id', help: 'Target player ID' }]
    },
    '/givemoney': {
        help: 'Give money to a player',
        params: [
            { name: 'id', help: 'Player server ID' },
            { name: 'moneytype', help: 'Account: cash, bank, crypto' },
            { name: 'amount', help: 'Amount of money' }
        ]
    },
    '/setmoney': {
        help: 'Set player account balance',
        params: [
            { name: 'id', help: 'Player server ID' },
            { name: 'moneytype', help: 'Account: cash, bank, crypto' },
            { name: 'amount', help: 'New balance amount' }
        ]
    },
    '/pay': {
        help: 'Pay money to nearest player',
        params: [{ name: 'id', help: 'Player ID' }, { name: 'amount', help: 'Amount to pay' }]
    },
    '/cash': { help: 'Check current cash balance', params: [] },
    '/bank': { help: 'Check current bank balance', params: [] },
    '/blackmoney': { help: 'Check current dirty / black money balance', params: [] },
    '/dirty': { help: 'Check current dirty / black money balance', params: [] },
    '/setjob': {
        help: 'Set player employment and grade',
        params: [
            { name: 'id', help: 'Player server ID' },
            { name: 'job', help: 'Job name (e.g. police, ambulance, mechanic)' },
            { name: 'grade', help: 'Grade level (e.g. 0, 1, 2)' }
        ]
    },
    '/setgang': {
        help: 'Set player gang and rank',
        params: [
            { name: 'id', help: 'Player server ID' },
            { name: 'gang', help: 'Gang name (e.g. ballas, families, vagos)' },
            { name: 'grade', help: 'Gang grade rank' }
        ]
    },
    '/firejob': {
        help: 'Fire a player from their job',
        params: [{ name: 'id', help: 'Player server ID' }]
    },
    '/tp': {
        help: 'Teleport to player or coordinates',
        params: [
            { name: 'id/x', help: 'Player ID or X coordinate' },
            { name: 'y', help: 'Y coordinate (if coords)' },
            { name: 'z', help: 'Z coordinate (if coords)' }
        ]
    },
    '/tpm': { help: 'Teleport directly to your GPS waypoint marker', params: [] },
    '/goto': { help: 'Teleport to a player location', params: [{ name: 'id', help: 'Target player ID' }] },
    '/bring': { help: 'Teleport a player to your current position', params: [{ name: 'id', help: 'Target player ID' }] },
    '/freeze': { help: 'Freeze player movement and controls', params: [{ name: 'id', help: 'Target player ID' }] },
    '/unfreeze': { help: 'Unfreeze player movement', params: [{ name: 'id', help: 'Target player ID' }] },
    '/spectate': { help: 'Spectate target player', params: [{ name: 'id', help: 'Target player ID' }] },
    '/kick': { help: 'Kick a player from the server', params: [{ name: 'id', help: 'Player server ID' }, { name: 'reason', help: 'Reason for kick' }] },
    '/ban': { help: 'Ban a player from the server', params: [{ name: 'id', help: 'Player server ID' }, { name: 'length', help: 'Duration (1d, 1w)' }, { name: 'reason', help: 'Reason for ban' }] },
    '/unban': { help: 'Unban a player license/ID', params: [{ name: 'license', help: 'Player identifier or Ban ID' }] },
    '/warn': { help: 'Issue an administrative warning', params: [{ name: 'id', help: 'Player server ID' }, { name: 'reason', help: 'Warning details' }] },
    '/noclip': { help: 'Toggle administrative noclip flight mode', params: [] },
    '/god': { help: 'Toggle godmode invincibility', params: [] },
    '/revive': { help: 'Revive a downed player', params: [{ name: 'id', help: 'Player ID (empty = yourself)' }] },
    '/heal': { help: 'Restore health, armor and vitals', params: [{ name: 'id', help: 'Player ID (empty = yourself)' }] },
    '/kill': { help: 'Kill target player', params: [{ name: 'id', help: 'Player ID (empty = yourself)' }] },
    '/armor': { help: 'Set armor value (0-100)', params: [{ name: 'amount', help: 'Armor points (0 to 100)' }] },
    '/announce': { help: 'Broadcast a server-wide announcement banner', params: [{ name: 'message', help: 'Announcement text' }] },
    '/openserver': { help: 'Open server to all incoming connections', params: [] },
    '/closeserver': { help: 'Close server to non-whitelisted players', params: [{ name: 'reason', help: 'Reason for shutdown/maintenance' }] },
    '/addpermission': { help: 'Grant permission rank to player', params: [{ name: 'id', help: 'Player ID' }, { name: 'permission', help: 'admin, god, mod' }] },
    '/removepermission': { help: 'Revoke permission rank from player', params: [{ name: 'id', help: 'Player ID' }, { name: 'permission', help: 'Permission name to remove' }] },
    '/car': { help: 'Spawn a vehicle by model name', params: [{ name: 'model', help: 'Vehicle spawn name (e.g. sultan, adder)' }] },
    '/spawnvehicle': { help: 'Spawn a vehicle by model name', params: [{ name: 'model', help: 'Vehicle spawn name' }] },
    '/dv': { help: 'Delete vehicle you are in or looking at', params: [{ name: 'radius', help: 'Optional radius in meters' }] },
    '/dvall': { help: 'Delete all empty / unoccupied vehicles', params: [] },
    '/repair': { help: 'Fully repair current vehicle body and engine', params: [] },
    '/clean': { help: 'Wash vehicle dirt and mud off', params: [] },
    '/tuning': { help: 'Open vehicle customization / tuning menu', params: [] },
    '/livery': { help: 'Set vehicle livery style', params: [{ name: 'index', help: 'Livery number (0, 1, 2)' }] },
    '/extra': { help: 'Toggle vehicle extra component', params: [{ name: 'index', help: 'Extra ID (1 to 14)' }] },
    '/doors': { help: 'Open or close vehicle door', params: [{ name: 'door', help: '0=Driver, 1=Passenger, 2=RearLeft, 3=RearRight, 4=Hood, 5=Trunk' }] },
    '/trunk': { help: 'Toggle trunk open / closed', params: [] },
    '/hood': { help: 'Toggle hood open / closed', params: [] },
    '/seat': { help: 'Switch to a different vehicle seat', params: [{ name: 'seat', help: 'Seat: -1=Driver, 0=Passenger, 1=BackLeft, 2=BackRight' }] },
    '/givekeys': { help: 'Give vehicle keys to nearest player or player ID', params: [{ name: 'id', help: 'Target player ID (optional)' }] },
    '/weather': { help: 'Set city weather condition', params: [{ name: 'type', help: 'extrasunny, clear, clouds, rain, snow' }] },
    '/time': { help: 'Set server clock time', params: [{ name: 'hour', help: 'Hour (0-23)' }, { name: 'minute', help: 'Minute (0-59)' }] },
    '/blackout': { help: 'Toggle citywide electrical grid blackout', params: [] },
    '/freezeclimate': { help: 'Freeze dynamic weather and time cycle', params: [] },
    '/me': { help: 'Describe character action', params: [{ name: 'action', help: 'Action description (e.g. checks wristwatch)' }] },
    '/do': { help: 'Describe an environmental detail or reaction', params: [{ name: 'description', help: 'Detail description' }] },
    '/ooc': { help: 'Out of Character global message', params: [{ name: 'message', help: 'Message text' }] },
    '/pm': { help: 'Send a private message to a player', params: [{ name: 'id', help: 'Player server ID' }, { name: 'message', help: 'Private message text' }] },
    '/report': { help: 'Send an issue report to online staff', params: [{ name: 'message', help: 'Report details' }] },
    '/hud': { help: 'Open HUD settings menu and layout editor', params: [] },
    '/togglehud': { help: 'Toggle HUD & radar off/on for photo mode', params: [] },
    '/cash': { help: 'Check current cash balance', params: [] },
    '/bank': { help: 'Check current bank balance', params: [] },
    '/blackmoney': { help: 'Check current dirty / black money balance', params: [] },
    '/dirty': { help: 'Check current dirty / black money balance', params: [] },
    '/hudprofile': { help: 'Switch HUD profile', params: [{ name: 'name', help: 'Profile name (empty = next)' }] },
    '/cinematic': { help: 'Toggle letterbox black bars mode', params: [] },
    '/resethud': { help: 'Reload and reset HUD widgets', params: [] },
    '/toggleChat': { help: 'Change chat messages visibility', params: [{ name: 'mode', help: 'fade, visible, or hidden' }] },
    '/clear': { help: 'Clear the chat feed history', params: [] },
};

// Seed built-in commands
for (const [k, v] of Object.entries(BUILTIN_COMMANDS)) {
    Chat.sug.set(k.toLowerCase(), { name: k, help: v.help, params: v.params ? v.params.slice() : [] });
}

function addSuggestions(list) {
    if (!Array.isArray(list)) list = list && typeof list === 'object' ? [list] : [];
    for (const s of list) {
        if (!s || typeof s.name !== 'string' || !s.name) continue;
        const name = s.name.startsWith('/') ? s.name : '/' + s.name;
        const key = name.toLowerCase();

        const rawParams = Array.isArray(s.params) ? s.params : Array.isArray(s.arguments) ? s.arguments : [];
        const params = rawParams.map(p => {
            if (typeof p === 'string') return { name: p, help: '' };
            if (p && typeof p === 'object') return { name: p.name || p.param || '', help: p.help || '' };
            return null;
        }).filter(p => p && p.name);

        const had = Chat.sug.get(key) || BUILTIN_COMMANDS[key];
        const finalParams = params.length > 0 ? params : (had && had.params) || [];
        const finalHelp = (s.help && String(s.help).trim()) || (had && had.help) || '';

        Chat.sug.set(key, { name, help: finalHelp, params: finalParams });
    }
    if (Chat.typing) renderSug();
}

function renderSug() {
    const v = chatInput.value;
    const space = v.indexOf(' ');
    Chat.shown = [];
    let arg = -1;
    if (v.startsWith('/') && v.length > 0) {
        const cmd = (space === -1 ? v : v.slice(0, space)).toLowerCase();
        if (space === -1) {
            for (const s of Chat.sug.values()) if (s.name.toLowerCase().startsWith(cmd)) Chat.shown.push(s);
            Chat.shown.sort((a, b) => a.name.length - b.name.length || a.name.localeCompare(b.name));
            Chat.shown = Chat.shown.slice(0, 6);
        } else {
            const s = Chat.sug.get(cmd) || BUILTIN_COMMANDS[cmd] || { name: cmd, help: '', params: [] };
            Chat.shown = [s];
            arg = v.slice(space + 1).split(' ').length - 1;
        }
    }
    Chat.sel = clamp(Chat.sel, 0, Math.max(0, Chat.shown.length - 1));
    flag(chatSug, 'on', Chat.shown.length > 0);
    chatSug.innerHTML = Chat.shown.map((s, i) => {
        const hasParams = s.params && s.params.length > 0;
        const cur = arg >= 0 && hasParams && s.params[arg];

        let paramsHtml = '';
        if (hasParams) {
            paramsHtml = s.params.map((p, k) => `<span class="${k === arg ? 'on' : ''}">${esc(p.name)}</span>`).join('');
            if (arg >= s.params.length) {
                paramsHtml += ` <span class="on">[extra]</span>`;
            }
        } else if (arg >= 0) {
            paramsHtml = ` <span class="on">[args]</span>`;
        }

        let helpText = '';
        if (cur && cur.help) {
            helpText = `<b>${esc(cur.name)}:</b> ${esc(cur.help)}`;
        } else if (cur) {
            helpText = `Enter <b>${esc(cur.name)}</b>`;
        } else if (s.help) {
            helpText = esc(s.help);
        } else if (hasParams) {
            helpText = 'Parameters: ' + s.params.map(p => p.name).join(', ');
        } else if (arg >= 0) {
            helpText = 'Command arguments';
        }

        return `<div class="sg-row ${i === Chat.sel && arg < 0 ? 'on' : ''}">
            <p><b>${esc(s.name)}</b>${paramsHtml}</p>
            ${helpText ? `<small>${helpText}</small>` : ''}
        </div>`;
    }).join('');
}

// ==================== TYPING ==================== //
function renderMode() {
    const m = Chat.modes[Chat.mode];
    const chip = $('#ch-mode');
    flag(chip, 'on', Chat.modes.length > 0);
    chip.textContent = m ? m.displayName : 'All';
    chip.style.setProperty('--mc', m && m.color ? m.color : 'var(--accent)');
}

function openChat() {
    if (!Chat.on) return post('chatResult', { canceled: true });
    Chat.typing = true;
    Chat.hi = -1;
    Chat.sel = 0;
    chatInput.value = '';
    chatInput.maxLength = Chat.maxLength;
    renderMode();
    renderSug();
    renderCount();
    // Suggestions open upwards when the chat sits low on the screen
    flag(chatEl, 'sug-up', chatEl.getBoundingClientRect().top > innerHeight * 0.55);
    chatShow();
    chatFeed.scrollTop = chatFeed.scrollHeight;
    chatInput.focus();
    setTimeout(() => { if (Chat.typing) chatInput.focus(); }, 15);
}

function closeChat(send) {
    const text = chatInput.value;
    Chat.typing = false;
    chatInput.blur();
    flag(chatSug, 'on', false);
    chatShow();
    chatFeed.scrollTop = chatFeed.scrollHeight;
    const message = text.trim() ? text : '';
    if (send && message) {
        if (Chat.history[0] !== message) Chat.history.unshift(message);
        Chat.history.length = Math.min(Chat.history.length, Chat.historyMax);
    }
    const m = Chat.modes[Chat.mode];
    post('chatResult', send && message ? { message, mode: m ? m.name : undefined } : { canceled: true });
}

function renderCount() {
    const left = Chat.maxLength - chatInput.value.length;
    const c = $('#ch-count');
    setText(c, left <= 40 ? left : '');
    flag(c, 'low', left <= 10);
}

chatInput.addEventListener('input', () => {
    Chat.sel = 0;
    renderSug();
    renderCount();
});

chatInput.addEventListener('keydown', e => {
    e.stopPropagation();
    const k = e.key;
    const listing = Chat.shown.length > 0 && !chatInput.value.includes(' ');
    if (k === 'Enter') {
        e.preventDefault();
        return closeChat(true);
    }
    if (k === 'Escape') {
        e.preventDefault();
        return closeChat(false);
    }
    if (k === 'Tab') {
        e.preventDefault();
        if (listing) {
            chatInput.value = Chat.shown[Chat.sel].name + ' ';
            Chat.sel = 0;
            renderSug();
        } else if (!chatInput.value && Chat.modes.length) {
            Chat.mode = Chat.mode + 1 >= Chat.modes.length ? -1 : Chat.mode + 1;
            renderMode();
        }
        return;
    }
    if (k === 'ArrowUp' || k === 'ArrowDown') {
        e.preventDefault();
        const up = k === 'ArrowUp';
        if (listing && Chat.shown.length > 1) {
            Chat.sel = (Chat.sel + (up ? -1 : 1) + Chat.shown.length) % Chat.shown.length;
            return renderSug();
        }
        // Sent messages, newest first
        if (!Chat.history.length) return;
        if (Chat.hi === -1) Chat.draft = chatInput.value;
        Chat.hi = clamp(Chat.hi + (up ? 1 : -1), -1, Chat.history.length - 1);
        chatInput.value = Chat.hi === -1 ? Chat.draft : Chat.history[Chat.hi];
        chatInput.setSelectionRange(chatInput.value.length, chatInput.value.length);
        renderSug();
        renderCount();
        return;
    }
    if (k === 'PageUp' || k === 'PageDown') {
        e.preventDefault();
        chatFeed.scrollBy({ top: (k === 'PageUp' ? -1 : 1) * chatFeed.clientHeight * 0.8, behavior: 'smooth' });
    }
});

// Clicks, when the cursor is on (Config.Chat.Cursor)
chatSug.addEventListener('mousedown', e => {
    const row = e.target.closest('.sg-row');
    if (!row) return;
    e.preventDefault();
    const i = [...chatSug.children].indexOf(row);
    if (Chat.shown[i]) chatInput.value = Chat.shown[i].name + ' ';
    renderSug();
    chatInput.focus();
});
$('#ch-mode').addEventListener('mousedown', e => {
    e.preventDefault();
    Chat.mode = Chat.mode + 1 >= Chat.modes.length ? -1 : Chat.mode + 1;
    renderMode();
});
// The page gets the keyboard a moment after the input opens
addEventListener('focus', () => { if (Chat.typing) chatInput.focus(); });
addEventListener('keydown', e => {
    if (e.key === 'Escape' && Chat.typing) {
        e.preventDefault();
        closeChat(false);
    }
});

// ==================== MESSAGES ==================== //
handlers.chat = d => {
    switch (d.t) {
        case 'cfg':
            Chat.on = !!d.on;
            Chat.enabled = !!d.enabled;
            Chat.max = d.max || Chat.max;
            Chat.maxLength = d.maxLength || Chat.maxLength;
            Chat.historyMax = d.history || Chat.historyMax;
            Chat.key = d.key || Chat.key;
            Chat.me = d.me || '';
            flag(chatEl, 'off', !Chat.on);
            chatShow();
            if ($('#menu').classList.contains('on')) renderMenu();
            break;
        case 'msg': addMsg(d.msg); break;
        case 'sug': addSuggestions(d.list); break;
        case 'unsug':
            if (typeof d.name === 'string') Chat.sug.delete((d.name.startsWith('/') ? d.name : '/' + d.name).toLowerCase());
            if (Chat.typing) renderSug();
            break;
        case 'tpl':
            if (typeof d.id === 'string' && typeof d.html === 'string') Chat.templates[d.id] = d.html;
            break;
        case 'mode':
            if (d.mode && d.mode.name && !Chat.modes.some(m => m.name === d.mode.name)) Chat.modes.push(d.mode);
            renderMode();
            break;
        case 'unmode': {
            const cur = Chat.modes[Chat.mode];
            Chat.modes = Chat.modes.filter(m => m.name !== d.name);
            Chat.mode = cur ? Chat.modes.indexOf(cur) : -1;
            renderMode();
            break;
        }
        case 'clear': clearChat(); break;
        case 'open': openChat(); break;
        case 'hide':
            Chat.hidden = !!d.on;
            chatShow();
            break;
    }
};
