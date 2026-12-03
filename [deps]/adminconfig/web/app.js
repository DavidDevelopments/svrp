'use strict';

const panel = document.getElementById('panel');
const resource = typeof GetParentResourceName === 'function' ? GetParentResourceName() : 'adminconfig';
const state = { language: 'en', currency: 'USD', serverName: 'SOCIAL V RP', accent: '00F8B9', secondary: '3FE5FC' };
let languages = [];
let currencies = [];

const post = (name, data) => fetch(`https://${resource}/${name}`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(data || {})
});

const clamp = (value) => Math.max(0, Math.min(255, Math.round(Number(value) || 0)));
const hexByte = (value) => clamp(value).toString(16).padStart(2, '0').toUpperCase();
const toHex = (r, g, b) => `${hexByte(r)}${hexByte(g)}${hexByte(b)}`;
const fromHex = (hex) => {
    const clean = String(hex || '').replace('#', '').padEnd(6, '0').slice(0, 6);
    return [parseInt(clean.slice(0, 2), 16) || 0, parseInt(clean.slice(2, 4), 16) || 0, parseInt(clean.slice(4, 6), 16) || 0];
};

function paintChoices(id, items, selected, onPick) {
    const root = document.getElementById(id);
    root.innerHTML = '';
    items.forEach((item) => {
        const button = document.createElement('button');
        button.type = 'button';
        button.className = `choice${item.id === selected ? ' selected' : ''}`;
        button.innerHTML = `${item.label}<small>${item.symbol ? item.symbol + ' · ' : ''}${item.id}</small>`;
        button.addEventListener('click', () => onPick(item.id));
        root.appendChild(button);
    });
}

function colorLine(name) {
    const root = document.querySelector(`[data-color="${name}"]`);
    const [r, g, b] = fromHex(state[name]);
    root.innerHTML = `
        <input type="color" value="#${state[name]}" aria-label="${name} color">
        <div class="rgb">
            <label>R<input type="number" min="0" max="255" value="${r}" data-channel="0"></label>
            <label>G<input type="number" min="0" max="255" value="${g}" data-channel="1"></label>
            <label>B<input type="number" min="0" max="255" value="${b}" data-channel="2"></label>
        </div>
        <input class="hex" maxlength="7" value="#${state[name]}" aria-label="${name} hex">`;
    const picker = root.querySelector('input[type="color"]');
    const hex = root.querySelector('.hex');
    const channels = [...root.querySelectorAll('[data-channel]')];
    const write = (next) => {
        state[name] = next.replace('#', '').toUpperCase();
        const parts = fromHex(state[name]);
        picker.value = `#${state[name]}`;
        hex.value = `#${state[name]}`;
        channels.forEach((input, index) => { input.value = parts[index]; });
        document.documentElement.style.setProperty(name === 'accent' ? '--mint' : '--cyan', `#${state[name]}`);
    };
    picker.addEventListener('input', () => write(picker.value));
    hex.addEventListener('change', () => write(hex.value));
    channels.forEach((input) => input.addEventListener('input', () => {
        write(toHex(channels[0].value, channels[1].value, channels[2].value));
    }));
}

function render() {
    paintChoices('languages', languages, state.language, (id) => { state.language = id; render(); });
    paintChoices('currencies', currencies, state.currency, (id) => { state.currency = id; render(); });
    colorLine('accent');
    colorLine('secondary');
}

document.getElementById('close').addEventListener('click', () => post('close'));
document.getElementById('save').addEventListener('click', () => {
    document.getElementById('status').textContent = 'Saving...';
    post('save', {
        language: state.language,
        currency: state.currency,
        serverName: document.getElementById('serverName').value,
        accent: state.accent,
        secondary: state.secondary
    });
});
window.addEventListener('keydown', (event) => {
    if (event.key === 'Escape' && !panel.hidden) post('close');
});
window.addEventListener('message', (event) => {
    const data = event.data || {};
    if (data.action === 'open') {
        panel.hidden = false;
        Object.assign(state, data.settings || {});
        state.accent = String(state.accent || '00F8B9').replace('#', '').toUpperCase();
        state.secondary = String(state.secondary || '3FE5FC').replace('#', '').toUpperCase();
        languages = data.languages || [];
        currencies = data.currencies || [];
        document.getElementById('serverName').value = state.serverName || '';
        render();
        document.getElementById('status').textContent = 'Save stages settings for the next full server restart. No live changes.';
    } else if (data.action === 'close') {
        panel.hidden = true;
    } else if (data.action === 'result') {
        document.getElementById('status').textContent = data.message || '';
    }
});
