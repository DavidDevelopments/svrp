/* Input routing for the desk display and keyboard navigation for the casino-style menus. */
(() => {
  const isDui = new URLSearchParams(location.search).get('laptop') === '1';
  if (isDui) document.documentElement.classList.add('gym-dui');
  let laptop = false, rect = null, mouseFrame = 0, pendingMouse;
  const post = (name, data = {}) => fetch(`https://${gymResourceName}/${name}`, {
    method: 'POST', headers: {'Content-Type':'application/json'}, body: JSON.stringify(data)
  }).catch(() => {});
  const overlay = document.createElement('div');
  overlay.id = 'karma-laptop-input';
  overlay.innerHTML = '<div class="karma-menu-footer"><span><kbd>Mouse</kbd> Select / scroll</span><span><kbd>Esc</kbd> Leave desk</span></div>';
  document.body.append(overlay);
  document.querySelectorAll('#gym-entry,#gym-shop,#gym-buy,#gym-stats,.gymx-card').forEach(panel => {
    const footer = document.createElement('div');
    footer.className = 'karma-menu-footer';
    footer.innerHTML = '<span><kbd>↑ ↓</kbd> Select</span><span><kbd>Enter</kbd> Use</span><span><kbd>Esc</kbd> Close</span>';
    panel.append(footer);
  });
  function point(e) {
    // Forward viewport coordinates; Lua intersects the cursor ray with the actual tilted screen.
    return {x:e.clientX / innerWidth,y:e.clientY / innerHeight};
  }
  overlay.addEventListener('mousemove', e => {
    pendingMouse = point(e);
    if (mouseFrame || !pendingMouse) return;
    mouseFrame = requestAnimationFrame(() => {mouseFrame = 0;if(pendingMouse)post('karma_laptop_mouse',{kind:'move',...pendingMouse});});
  });
  ['mousedown','mouseup'].forEach(kind => overlay.addEventListener(kind, e => {
    const p = point(e); if (p) post('karma_laptop_mouse',{kind:kind === 'mousedown'?'down':'up',button:e.button===2?'right':'left',...p});
    e.preventDefault();
  }));
  overlay.addEventListener('wheel', e => {if(point(e))post('karma_laptop_mouse',{kind:'wheel',delta:e.deltaY,...point(e)});e.preventDefault();},{passive:false});
  overlay.addEventListener('contextmenu', e => e.preventDefault());
  // A DUI has mouse input natives, but no keyboard native. Forward editing to its focused input.
  function editFocused(data) {
    const el = document.activeElement;
    if (!el) return;
    if (data.key === 'Tab') {
      const fields = [...document.querySelectorAll('input,select,button')].filter(x=>x.getClientRects().length&&!x.disabled);
      const i=fields.indexOf(el);fields[(i+(data.shift?-1:1)+fields.length)%fields.length]?.focus();return;
    }
    if (data.key === 'Enter') {if(el.tagName==='BUTTON')el.click();else el.dispatchEvent(new KeyboardEvent('keydown',{key:'Enter',bubbles:true}));return;}
    if (!['INPUT','TEXTAREA','SELECT'].includes(el.tagName)) return;
    if (el.tagName === 'SELECT') {
      if (['ArrowUp','ArrowDown'].includes(data.key)) {el.selectedIndex=Math.max(0,Math.min(el.options.length-1,el.selectedIndex+(data.key==='ArrowUp'?-1:1)));el.dispatchEvent(new Event('change',{bubbles:true}));}return;
    }
    if(data.ctrl&&data.key.toLowerCase()==='a'){el.dataset.karmaSelectAll='1';try{el.select();}catch(_){}return;}
    if(data.ctrl)return;
    if(el.type==='number'&&['ArrowUp','ArrowDown'].includes(data.key)){
      try{data.key==='ArrowUp'?el.stepUp():el.stepDown();}catch(_){}
      el.dispatchEvent(new Event('input',{bubbles:true}));el.dispatchEvent(new Event('change',{bubbles:true}));return;
    }
    if (data.key.length === 1 || ['Backspace','Delete'].includes(data.key)) {
      const all=el.dataset.karmaSelectAll==='1';delete el.dataset.karmaSelectAll;
      const start=all?0:(el.selectionStart??el.value.length),end=all?el.value.length:(el.selectionEnd??el.value.length);
      const a=data.key==='Backspace'&&start===end?Math.max(0,start-1):start;
      const b=data.key==='Delete'&&start===end?Math.min(el.value.length,end+1):end;
      const insert=data.key.length===1?data.key:'';
      el.value=el.value.slice(0,a)+insert+el.value.slice(b);
      try{el.setSelectionRange(a+insert.length,a+insert.length);}catch(_){}
      el.dispatchEvent(new Event('input',{bubbles:true}));el.dispatchEvent(new Event('change',{bubbles:true}));
    }
  }
  window.addEventListener('message', e => {
    const d=e.data||{};
    if(d.message==='KarmaLaptopHost') {laptop=d.active===true;document.body.classList.toggle('gym-laptop-host',laptop);if(!laptop)rect=null;}
    if(d.message==='KarmaLaptopRect')rect=d.rect;
    if(d.message==='KarmaPanelsClose')document.querySelectorAll('.gym-panel.is-open').forEach(p=>p.classList.remove('is-open'));
    if(isDui&&d.message==='KarmaLaptopKey')editFocused(d);
  });
  document.addEventListener('keydown', e => {
    if(laptop) {e.stopImmediatePropagation();e.preventDefault();post(e.key==='Escape'?'karma_laptop_close':'karma_laptop_key',{key:e.key,shift:e.shiftKey,ctrl:e.ctrlKey||e.metaKey});return;}
    if(isDui || ['INPUT','TEXTAREA','SELECT'].includes(document.activeElement.tagName))return;
    const panel=[...document.querySelectorAll('.gym-panel.is-open,.gymx-root.is-open')].at(-1);
    if(!panel || !['ArrowUp','ArrowDown','Enter'].includes(e.key))return;
    const buttons=[...panel.querySelectorAll('button')].filter(b=>b.getClientRects().length&&!b.disabled&&!b.classList.contains('is-disabled'));
    if(!buttons.length)return;
    if(e.key==='Enter'&&buttons.includes(document.activeElement)){document.activeElement.click();e.preventDefault();return;}
    if(e.key==='Enter')return;
    e.preventDefault();const i=buttons.indexOf(document.activeElement),dir=e.key==='ArrowDown'?1:-1;
    buttons[(i+dir+buttons.length)%buttons.length].focus();
  },true);
  if(isDui)post('karma_laptop_ready');
})();
