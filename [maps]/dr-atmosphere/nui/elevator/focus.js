'use strict';
// Transparent input bridge only. All visible elevator UI is on the prop's DUI.
let active = false, session = 0, move = null, frame = null, chain = Promise.resolve();
const resource = GetParentResourceName();
function send(name, data) {
  const opening = session;
  chain = chain.then(async () => {
    if (!active || opening !== session) return;
    try { await fetch(`https://${resource}/${name}`, {method: 'POST', headers: {'Content-Type': 'application/json'}, body: JSON.stringify({session: opening, ...data})}); } catch {}
  });
}
function pointer(event, action) {
  return {action, x: event.clientX / window.innerWidth, y: event.clientY / window.innerHeight};
}
function flushMove() {
  if (move) { send('elevatorPointer', move); move = null; }
  if (frame !== null) cancelAnimationFrame(frame);
  frame = null;
}
window.addEventListener('message', event => {
  if (event.data?.type !== 'focus') return;
  active = event.data.open === true;
  session = active ? event.data.session : 0;
  move = null;
  document.body.style.display = active ? 'block' : 'none';
});
window.addEventListener('mousemove', event => {
  if (!active) return;
  move = pointer(event, 'move');
  if (frame === null) frame = requestAnimationFrame(flushMove);
});
for (const [eventName, action] of [['mousedown', 'down'], ['mouseup', 'up']]) {
  window.addEventListener(eventName, event => {
    if (!active || event.button !== 0) return;
    event.preventDefault(); flushMove(); send('elevatorPointer', pointer(event, action));
  });
}
window.addEventListener('keydown', event => {
  if (!active) return;
  event.preventDefault();
  if (event.key === 'Escape' || event.key === 'Backspace') { move = null; send('elevatorClose', {}); }
});
window.addEventListener('contextmenu', event => event.preventDefault());
window.addEventListener('blur', () => { if (active) send('elevatorClose', {}); });
