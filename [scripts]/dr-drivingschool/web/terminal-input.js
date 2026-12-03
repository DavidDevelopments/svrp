(() => {
 // Bounded native input. Escape has its own request and never joins the mouse queue.
 const duiRawFetch=window.fetch.bind(window),duiControllers=new Set();
 let duiFailures=0;
 function duiSafeFetch(url,options={}){
  const controller=new AbortController();duiControllers.add(controller);
  const sourceSignal=options.signal,abort=()=>controller.abort();
  if(sourceSignal){if(sourceSignal.aborted)abort();else sourceSignal.addEventListener('abort',abort,{once:true});}
  const nativeInput=String(url).includes('/schoolTerminalInput');let timer;
  const timeout=new Promise((_,reject)=>{timer=setTimeout(()=>{controller.abort();reject(new Error('DUI input timeout'));},nativeInput?1800:18000);});
  return Promise.race([duiRawFetch(url,{...options,signal:controller.signal}),timeout])
   .then(result=>{duiFailures=0;return result;},error=>{if(nativeInput&&++duiFailures>=3&&active)duiExit();throw error;})
   .finally(()=>{clearTimeout(timer);duiControllers.delete(controller);if(sourceSignal)sourceSignal.removeEventListener('abort',abort);});
 }
 function duiExit(){
  if(!active)return;
  const token=session;active=false;
  for(const controller of duiControllers)controller.abort();
  duiSafeFetch(`https://${GetParentResourceName()}/schoolTerminalInputExit`,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({session:token})}).catch(()=>{});
 }
 window.addEventListener('keydown',event=>{
  if(active&&(event.key==='Escape'||event.key==='F7')){event.preventDefault();event.stopImmediatePropagation();duiExit();}
 },true);
 setInterval(()=>{
  if(active)duiSafeFetch(`https://${GetParentResourceName()}/schoolTerminalInputAlive`,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({session:session})}).catch(()=>{});
 },2000);

    'use strict';
    const resource =
        typeof GetParentResourceName === 'function'
            ? GetParentResourceName()
            : 'vision-drivingschool';
    let active = false,
        session = 0,
        move = null,
        frame = null,
        busy = false,
        queue = [];
    const guide = document.createElement('div');
    guide.className = 'school-terminal-guide';
    guide.hidden = true;
    guide.innerHTML =
        '<span><kbd>↖</kbd> SELECT</span><span><kbd>↕</kbd> SCROLL</span><span><kbd>TAB</kbd> NAVIGATE</span><span><kbd>↵</kbd> CONFIRM</span><span><kbd>ESC</kbd> EXIT</span>';
    const clipboard = document.createElement('textarea');
    clipboard.className = 'school-terminal-clipboard';
    clipboard.setAttribute('aria-hidden', 'true');
    clipboard.tabIndex = -1;
    document.body.append(guide, clipboard);
    const post = (data) =>
        duiSafeFetch(`https://${resource}/schoolTerminalInput`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(data),
        }).then((r) => r.json());
    async function drain() {
        if (busy) return;
        busy = true;
        try {
            while (active && (queue.length || move)) {
                const data = queue.length ? queue.shift() : move;
                if (data === move) move = null;
                try {
                    await post(data);
                } catch {}
            }
        } finally {
            busy = false;
        }
    }
    function send(data) {
        if (!active) return;
        data = { session, ...data };
        if (data.action === 'move') {
            move = data;
            if (frame === null)
                frame = requestAnimationFrame(() => {
                    frame = null;
                    drain();
                });
        } else {
            move = null;
            if(queue.length<64)queue.push(data);
            drain();
        }
    }
    window.addEventListener('message', (e) => {
        if (e.data?.schoolTerminal !== 'focus') return;
        active = e.data.open === true;
        session = e.data.session;
        queue = [];
        move = null;
        document.documentElement.classList.toggle(
            'school-terminal-input',
            active,
        );
        guide.hidden = !active;
        if (active) clipboard.focus();
        else clipboard.blur();
    });
    const point = (e) => ({
        x: e.clientX / innerWidth,
        y: e.clientY / innerHeight,
    });
    window.addEventListener(
        'mousemove',
        (e) => {
            if (active) send({ action: 'move', ...point(e) });
        },
        true,
    );
    for (const [name, action] of [
        ['mousedown', 'down'],
        ['mouseup', 'up'],
        ['wheel', 'wheel'],
    ])
        window.addEventListener(
            name,
            (e) => {
                if (!active || (name !== 'wheel' && e.button !== 0)) return;
                e.preventDefault();
                e.stopImmediatePropagation();
                send({ action, ...point(e), delta: -(e.deltaY || 0) });
            },
            { capture: true, passive: false },
        );
    window.addEventListener(
        'keydown',
        (e) => {
            if (!active) return;
            e.stopImmediatePropagation();
            if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'v') return;
            e.preventDefault();
            send(
                e.key === 'Escape'
                    ? { action: 'close' }
                    : {
                          action: 'key',
                          key: e.key,
                          ctrl: e.ctrlKey || e.metaKey,
                          shift: e.shiftKey,
                      },
            );
        },
        true,
    );
    window.addEventListener(
        'paste',
        (e) => {
            if (!active) return;
            e.preventDefault();
            e.stopImmediatePropagation();
            send({
                action: 'text',
                text: (e.clipboardData?.getData('text') || '').slice(0, 1000),
            });
        },
        true,
    );
    window.addEventListener('blur', () => {
        if (active) send({ action: 'close' });
    });
})();
