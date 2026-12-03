'use strict';
// ==================== BUCKY HUD - PROGRESS BAR ==================== //
// client/progress.lua keeps the time; this only draws it. { label, duration, cancel } starts a bar,
// { done, failed } ends it (a short red "Cancelled" when it was stopped). Uses app.js's helpers.
// Layout: a ringed disc (hourglass) on the left; the title, a track under it, and the cancel key under that.

const Prog = { raf: 0, hide: 0 };
const PG_HOURGLASS = '<svg class="pg-ic" viewBox="0 0 24 24"><path d="M6.5 3h11M6.5 21h11M7.5 3c0 4.2 2.2 6.4 4.5 9-2.3 2.6-4.5 4.8-4.5 9M16.5 3c0 4.2-2.2 6.4-4.5 9 2.3 2.6 4.5 4.8 4.5 9"/><path class="pg-sand" d="M9.4 19.6c.5-1.9 1.4-3 2.6-4.1 1.2 1.1 2.1 2.2 2.6 4.1z"/></svg>';

function progEl() {
    const el = $('#progress');
    if (!el.firstChild) {
        el.innerHTML = `<div class="pg">
            <span class="pg-disc"><i class="pg-fill"></i>${PG_HOURGLASS}</span>
            <span class="pg-main"><b class="pg-lbl"></b><span class="pg-track"><i></i></span><span class="pg-key"></span></span>
        </div>`;
    }
    return el;
}

handlers.progress = d => {
    const el = progEl();
    cancelAnimationFrame(Prog.raf);
    clearTimeout(Prog.hide);
    if (d.done) {
        if (d.failed) {
            el.classList.add('fail');
            setText(el.querySelector('.pg-lbl'), 'Cancelled');
            el.querySelector('.pg-key').innerHTML = '';
        } else {
            el.style.setProperty('--p', 1);
        }
        Prog.hide = setTimeout(() => el.classList.remove('on'), d.failed ? 900 : 220);
        return;
    }
    el.classList.remove('fail');
    setText(el.querySelector('.pg-lbl'), d.label || '');
    el.querySelector('.pg-key').innerHTML = d.cancel ? `<b>${esc(d.cancel)}</b>Cancel` : '';
    el.style.setProperty('--p', 0);
    el.classList.add('on');
    const t0 = performance.now(), dur = Math.max(1, +d.duration || 1);
    const step = now => {
        const p = Math.min(1, (now - t0) / dur);
        el.style.setProperty('--p', p.toFixed(4));
        if (p < 1) Prog.raf = requestAnimationFrame(step);
    };
    Prog.raf = requestAnimationFrame(step);
};
