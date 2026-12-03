'use strict';
const el = id => document.getElementById(id);
const params = new URLSearchParams(location.search);
const isDui = params.has('generation');
const resource = params.get('resource') || (typeof GetParentResourceName === 'function' ? GetParentResourceName() : null);
let session = 0, selected = null, current = 1, active = false, busy = false, pending = false;
let selectionVersion = 0;
const label = index => index === 1 ? 'Ground Floor / Lobby' : index === 22 ? 'Roof' : `Floor ${index - 1}`;
const short = index => index === 1 ? 'G' : index === 22 ? 'R' : String(index - 1);
async function post(name, data) {
  if (!resource) return {ok: false};
  try {
    const response = await fetch(`https://${resource}/${name}`, {method: 'POST', headers: {'Content-Type': 'application/json'}, body: JSON.stringify(data)});
    return await response.json();
  } catch { return {ok: false}; }
}
function fit() {
  if (isDui) return;
  const scale = Math.min(window.innerWidth / 720, window.innerHeight / 1280) * 0.94;
  document.querySelector('.panel').style.transform = `scale(${scale})`;
}
function paint() {
  if (!isDui) document.body.classList.toggle('open', active);
  document.querySelectorAll('.floor').forEach(button => {
    const index = Number(button.dataset.index);
    button.classList.toggle('selected', index === selected);
    button.classList.toggle('current', index === current);
    button.setAttribute('aria-pressed', String(index === selected));
    button.disabled = !active || busy;
  });
  el('confirm').disabled = !active || busy || pending || selected === null;
  document.querySelectorAll('[data-action]').forEach(button => { button.disabled = !active || busy; });
  el('selection').textContent = selected === null ? 'CHOOSE A DESTINATION' : `SELECTED · ${short(selected)}`;
  document.body.classList.toggle('moving', busy);
}
async function select(index) {
  if (!active || busy || !Number.isInteger(index) || index < 1 || index > 22) return;
  selected = index;
  const version = ++selectionVersion, opening = session;
  el('feedback').textContent = `${label(index)} selected. Press Confirm to continue.`;
  paint();
  const reply = await post('elevatorSelect', {session, index});
  if (opening !== session || version !== selectionVersion) return;
  if (!reply.ok) { selected = null; el('feedback').textContent = 'Selection unavailable. Close and reopen the panel.'; paint(); }
}
function render(floors) {
  el('grid').replaceChildren();
  // The legacy list supplies the only permitted 22 destinations, using Lua IDs.
  for (const floor of floors) {
    if (!Number.isInteger(floor.index) || floor.index < 1 || floor.index > 22) continue;
    let button;
    if (floor.index === 1) button = el('ground');
    else if (floor.index === 22) button = el('roof');
    else { button = document.createElement('button'); button.type = 'button'; button.className = 'floor'; button.textContent = short(floor.index); el('grid').append(button); }
    button.dataset.index = String(floor.index);
    button.setAttribute('aria-label', label(floor.index));
    button.onclick = () => select(floor.index);
  }
}
el('confirm').addEventListener('click', async () => {
  if (!active || busy || pending || selected === null) return;
  const opening = session;
  pending = true;
  paint();
  const reply = await post('elevatorConfirm', {session, index: selected});
  if (opening !== session) return;
  pending = false;
  if (!reply.ok) el('feedback').textContent = 'Unable to confirm. Close and reopen the panel.';
  if (reply.sameFloor) el('feedback').textContent = 'You are already on this floor.';
  paint();
});
const feedback = {open: 'Door open request acknowledged.', close: 'Door close request acknowledged.', stop: 'Selection cancelled. Elevator idle.', help: 'Choose a floor, then Confirm. ESC or Backspace closes the panel.'};
document.querySelectorAll('[data-action]').forEach(button => button.addEventListener('click', () => {
  if (!active || busy) return;
  if (button.dataset.action === 'stop') { selected = null; pending = false; selectionVersion++; paint(); }
  el('feedback').textContent = feedback[button.dataset.action];
}));
window.addEventListener('message', event => {
  const data = event.data || {};
  if (data.type === 'state') {
    session = data.session; current = data.current; active = data.interactive === true;
    selected = null; busy = false; pending = false; selectionVersion++;
    el('block').textContent = `BLOCK ${data.block}`;
    el('current').textContent = short(current);
    el('current-label').textContent = label(current);
    el('status').textContent = 'IDLE';
    el('feedback').textContent = active ? 'Select your destination, then press Confirm.' : 'Press E near the panel to select a floor.';
    render(data.floors || []);
  } else if (data.type === 'moving') {
    busy = true; active = false;
    el('status').textContent = 'MOVING';
    el('feedback').textContent = 'Preparing your destination…';
  } else if (data.type === 'close') {
    active = false; busy = false; selected = null; pending = false; session = 0; selectionVersion++;
    el('status').textContent = 'IDLE';
    el('feedback').textContent = 'Press E near the panel to select a floor.';
  } else if (data.type === 'selected') {
    if (data.index !== selected) { selected = data.index; paint(); }
    return;
  } else if (data.type === 'feedback') el('feedback').textContent = data.text;
  paint();
});
function tick() {
  const now = new Date();
  el('time').textContent = now.toLocaleTimeString([], {hour: '2-digit', minute: '2-digit', hour12: false});
  el('date').textContent = now.toLocaleDateString([], {day: '2-digit', month: 'short', year: 'numeric'});
}
if (!isDui) {
  const catcher = document.getElementById('catcher');
  let nx = 0.5, ny = 0.5, queued = null, sending = false;
  const at = event => ({session, x: event.clientX / window.innerWidth, y: event.clientY / window.innerHeight});
  const pump = () => {
    if (sending || !queued || !active) return;
    sending = true;
    const payload = queued;
    queued = null;
    post('elevatorPointer', payload).finally(() => { sending = false; pump(); });
  };
  catcher.addEventListener('mousemove', event => {
    if (!active) return;
    const p = at(event);
    nx = p.x; ny = p.y;
    queued = {session, action: 'move', x: nx, y: ny};
    pump();
  });
  for (const [name, action] of [['mousedown', 'down'], ['mouseup', 'up']]) {
    catcher.addEventListener(name, event => {
      if (!active || event.button !== 0) return;
      event.preventDefault();
      const p = at(event);
      nx = p.x; ny = p.y;
      post('elevatorPointer', {session, action, x: nx, y: ny});
    });
  }
}
window.addEventListener('keydown', event => {
  if (isDui || !active) return;
  if (event.key === 'Escape' || event.key === 'Backspace') { event.preventDefault(); post('elevatorClose', {session}); }
});
window.addEventListener('resize', fit);
tick(); setInterval(tick, 1000); fit(); paint();
// DUI readiness is a document handshake, not just a browser handle check.
if (isDui && resource) {
  const generation = Number(params.get('generation'));
  let acknowledged = false;
  const timer = setInterval(async () => {
    if (acknowledged) return;
    const reply = await post('elevatorReady', {generation});
    if (reply.ok) { acknowledged = true; clearInterval(timer); }
  }, 250);
}
