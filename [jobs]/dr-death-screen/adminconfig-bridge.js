/* Shared startup theme/localization adapter. No polling or computed-style tree scans. */
(() => {
    'use strict';
    if (window.AdminConfig) return;
    const defaults={language:'en',currency:'$',currencyCode:'USD',numberLocale:'en-US',serverName:'Dracula V7',accent:'#00F8B9',secondary:'#3FE5FC'};
    let textMemo=new Map();
    let settings={...defaults}, packs={}, phrases={}, templates=[], applyGeneration=0, initialized=false;
    const loads=new Map();
    const normalize=value=>value.replace(/\u00a0/g,' ').replace(/[’‘]/g,"'").replace(/…/g,'...').replace(/\s+/g,' ').trim();
    const originals=new WeakMap(), attributes=new WeakMap(), styleSources=new WeakMap(), rootFormats=new Map();
    const skip='script,style,textarea,code,pre,[contenteditable],[data-no-localize],.player-name,.gang-name,.character-name,.chat-message,.message-content,.comm-text strong,.so-author-name,.comm-call-name,[data-user-content]';
    const accentBases=new Set(['00f8b9','08d6ba','0e9b84','11cfc8','13dff2','14d9df','21dff8','2fd8f2','31dfc4','32ccdf','34e894','35dbf2','9b37ff','00e5cc','00e6c3','00e5b0','00ffd0','00ffc8','00ffcc','00ffff','00d4ff','00bcd4','64ffda','61eeb1','54d6df','00e5b4','38ccd3']);
    const secondBases=new Set(['3fe5fc','42e1e7','22d5f3','19d7f5','a9d7fb','acd6f5','2196f3','35dbf5','39d4ec','00d3df','4da6ff','88b6d6','007aff','0078d4','0ea5e9','3b82f6','2563eb','0d6efd','22d3ee','58a6ff','42a8f5','acd3fa','60a5fa','06b6d4','00a3ff','38bdf8']);
    const semantic=/(?:^|[\s._-])(?:error|danger|warning|success|health|armor|hunger|thirst|territory-color|blip-color|vehicle-color|color-picker|colour-picker|paint-swatch)(?:$|[\s._-])/i;
    const themeVar=/^--(?:[\w]+-)*(?:accent|primary|secondary|cyan|mint|teal|brand|highlight|blue)(?:-(?:color|rgb|hsl|hover|light|dark|glow|soft|dim|main|strong|weak|active|pressed|subtle))?$/i;
    function rgb(hex){return [1,3,5].map(i=>parseInt(hex.slice(i,i+2),16));}
    function validHex(value,fallback){return /^#?[0-9a-f]{6}$/i.test(value||'')?'#'+value.replace('#',''):fallback;}
    function cssValue(value,property){
        if(/^--(?:hud-border|inventory-(?:bg-[\w-]+|slot-border|search-bg)|toolbar-bg)$/.test(property)){
            const color=/border/.test(property)?settings.secondary:settings.accent;
            return value.replace(/#([0-9a-f]{6})([0-9a-f]{2})?\b/gi,(all,hex,alpha)=>{
                const shade=Math.max(...rgb('#'+hex))/255;
                return '#'+rgb(color).map(v=>Math.round(v*shade).toString(16).padStart(2,'0')).join('')+(alpha||'');
            });
        }

        if (themeVar.test(property)&&!semantic.test(property)&&!/background|surface|muted|ink|paper|shadow/.test(property)) {
            const color=/secondary|cyan|blue/i.test(property)?settings.secondary:settings.accent;
            if(/rgb/i.test(property))return rgb(color).join(value.includes(',')?', ':' ');
            const rgba=value.match(/^rgba?\([^,]+,[^,]+,[^,]+,\s*([\d.]+)\)$/i);
            if(rgba)return 'rgba('+rgb(color).join(',')+','+rgba[1]+')';
            if(/^#[0-9a-f]{8}$/i.test(value.trim()))return color+value.trim().slice(-2);
            if(/^\s*[\d.]+(?:deg)?\s+[\d.]+%\s+[\d.]+%\s*$/.test(value)){
                const [r,g,b]=rgb(color).map(v=>v/255),max=Math.max(r,g,b),min=Math.min(r,g,b),d=max-min,l=(max+min)/2;
                const s=d===0?0:d/(1-Math.abs(2*l-1));
                let h=d===0?0:max===r?((g-b)/d)%6:max===g?(b-r)/d+2:(r-g)/d+4;
                h=(h*60+360)%360;return h.toFixed(2)+' '+(s*100).toFixed(2)+'% '+(l*100).toFixed(2)+'%';
            }
            return color;
        }
        const pick=hex=>accentBases.has(hex)?settings.accent:secondBases.has(hex)?settings.secondary:null;
        return value.replace(/#([0-9a-f]{6})([0-9a-f]{2})?\b/gi,(all,hex,alpha)=>{const color=pick(hex.toLowerCase());return color?color+(alpha||''):all;})
            .replace(/rgba?\(\s*(\d+)\s*[, ]\s*(\d+)\s*[, ]\s*(\d+)(\s*[,/]\s*[\d.]+%?)?\s*\)/gi,(all,r,g,b,alpha)=>{
                const hex=[r,g,b].map(v=>(+v).toString(16).padStart(2,'0')).join('');
                const color=pick(hex);return color?'rgb'+(alpha?'a':'')+'('+rgb(color).join(',')+(alpha?','+alpha.replace(/^[\s,/]+/,''):'')+')':all;
            });
    }
    function paintStyle(style,selector=''){
        if(!style||semantic.test(selector))return;
        let stored=styleSources.get(style);if(!stored){stored=new Map();styleSources.set(style,stored);}
        for(let i=0;i<style.length;i++){
            const key=style[i],current=style.getPropertyValue(key);
            let row=stored.get(key);
            if(!row||current!==row.applied)row={source:current,applied:current};
            const next=cssValue(row.source,key);
            if(next!==current)style.setProperty(key,next,style.getPropertyPriority(key));
            row.applied=style.getPropertyValue(key);stored.set(key,row);
        }
    }
    function paintRules(rules){
        for(const rule of rules||[]){
            if(rule.style)paintStyle(rule.style,rule.selectorText||'');
            if(rule.cssRules)paintRules(rule.cssRules);
        }
    }
    function paintSheets(){for(const sheet of [...document.styleSheets,...document.adoptedStyleSheets||[]]){try{paintRules(sheet.cssRules);}catch{ /* Remote stylesheet security boundary. */ }}}
    function lookupPhrases(pack){
        phrases={};templates=[];textMemo.clear();
        for(const [key,value] of Object.entries(pack||{})){
            if(typeof value!=='string')continue;
            const normalized=normalize(key);phrases[normalized.toLowerCase()]=value;
            const token=/%[-+ #0]*\d*(?:\.\d+)?[sdfiu]/g;
            let match,last=0,pattern='',count=0,literal=0;
            const escape=text=>text.replace(/[.*+?^${}()|[\]\\]/g,'\\$&');
            while((match=token.exec(normalized))){
                const part=normalized.slice(last,match.index);literal+=part.length;
                pattern+=escape(part)+(match[0].endsWith('s')?'(.+?)':'([+\\-\\d.,]+)');
                count++;last=token.lastIndex;
            }
            const targets=value.match(/%[-+ #0]*\d*(?:\.\d+)?[sdfiu]/g)||[];
            if(count&&count<=8&&targets.length===count&&literal>=4){
                pattern+=escape(normalized.slice(last));
                templates.push({regex:new RegExp('^'+pattern+'$','i'),value,weight:normalized.length-count*2});
            }
        }
        templates.sort((a,b)=>b.weight-a.weight);
    }
    function translated(value){
        if(textMemo.has(value))return textMemo.get(value);
        const core=normalize(value);if(!core)return value;
        if(/^(?:dracula v7|your city)$/i.test(core))return value.replace(value.trim(),settings.serverName);
        let hit=phrases[core.toLowerCase()];
        if(!hit){
            for(const row of templates){const found=core.match(row.regex);if(!found)continue;
                let n=0;hit=row.value.replace(/%[-+ #0]*\d*(?:\.\d+)?[sdfiu]/g,()=>found[++n]);break;
            }
        }
        // Preserve split counters (e.g. a number in its own span followed by 'GANG POINTS').
        if(!hit){
            const affix=core.match(/^([\d.,+%$€£:/ -]*)(.*?)([\d.,+%:/ -]*)$/);
            if(affix&&affix[2]&&phrases[affix[2].toLowerCase()])hit=affix[1]+phrases[affix[2].toLowerCase()]+affix[3];
        }
        const upper=core===core.toUpperCase()&&core!==core.toLowerCase();
        const result=typeof hit==='string'&&hit?value.replace(value.trim(),upper?hit.toLocaleUpperCase(settings.language):hit):value;
        const output=result.replace(/\$(?=\s*-?\d)/g,()=>settings.currency||'$');
        if(textMemo.size>=4096)textMemo.clear();textMemo.set(value,output);return output;
    }
    function textNode(node){
        const parent=node.parentElement;if(!parent||parent.closest(skip))return;
        let row=originals.get(node);
        if(!row||node.nodeValue!==row.applied)row={source:node.nodeValue,applied:node.nodeValue};
        const next=translated(row.source||'');if(node.nodeValue!==next)node.nodeValue=next;
        row.applied=next;originals.set(node,row);
    }
    function element(node){
        if(node.matches(skip))return;
        if(node.hasAttribute('style'))paintStyle(node.style,(node.id||'')+' '+(node.getAttribute('class')||''));
        let stored=attributes.get(node);if(!stored){stored={};attributes.set(node,stored);}
        const protectedColor=semantic.test((node.id||'')+' '+(node.getAttribute('class')||''));
        for(const key of ['fill','stroke','stop-color']){
            const current=node.getAttribute(key);if(current===null||protectedColor)continue;
            let row=stored[key];if(!row||current!==row.applied)row={source:current,applied:current};
            const next=cssValue(row.source,key);if(current!==next)node.setAttribute(key,next);
            row.applied=next;stored[key]=row;
        }
        for(const key of ['placeholder','aria-label','title']){
            const current=node.getAttribute(key);if(current===null)continue;
            let row=stored[key];if(!row||current!==row.applied)row={source:current,applied:current};
            const next=translated(row.source);if(current!==next)node.setAttribute(key,next);
            row.applied=next;stored[key]=row;
        }
    }
    function tree(root){
        if(root.nodeType===3){textNode(root);return;}
        if(root.nodeType!==1||root.matches(skip))return;
        element(root);
        const walk=document.createTreeWalker(root,NodeFilter.SHOW_ELEMENT|NodeFilter.SHOW_TEXT,{
            acceptNode(node){return node.nodeType===1&&node.matches(skip)?NodeFilter.FILTER_REJECT:NodeFilter.FILTER_ACCEPT;}
        });
        let node;while((node=walk.nextNode())){if(node.nodeType===3)textNode(node);else element(node);}
    }
    const queued=new Set();let scheduled=false,sheetsDirty=false;
    function flush(){
        scheduled=false;
        observer.disconnect();
        if(sheetsDirty){paintSheets();sheetsDirty=false;}
        for(const node of queued)if(node.isConnected)tree(node);
        queued.clear();observer.observe(document.documentElement,observerOptions);
    }
    function schedule(node){
        if(node)queued.add(node);
        if(!scheduled){scheduled=true;requestAnimationFrame(flush);}
    }
    const observerOptions={childList:true,subtree:true,characterData:true,attributes:true,attributeFilter:['style','placeholder','title','aria-label','fill','stroke','stop-color']};
    const observer=new MutationObserver(records=>{
        for(const record of records){
            if(record.type==='characterData'||record.type==='attributes')schedule(record.target);
            for(const node of record.addedNodes){
                if(node.nodeType===1&&(node.tagName==='STYLE'||node.tagName==='LINK'))sheetsDirty=true;
                schedule(node);
            }
        }
    });
    function applyLoaded(input){
        initialized=true;
        settings={...settings,...input};settings.accent=validHex(settings.accent,defaults.accent);settings.secondary=validHex(settings.secondary,defaults.secondary);
        const root=document.documentElement;root.lang=settings.language;
        // Broad layout direction is left to each UI; changing it can break absolute-positioned game menus.
        root.dataset.cityLanguage=settings.language;
        if(!document.getElementById('city-theme-roles')){
            const roles=document.createElement('style');roles.id='city-theme-roles';
            roles.textContent=`button.accent:not(.danger),.btn.accent:not(.danger),button.primary:not(.danger),.btn-primary:not(.danger){background-color:var(--city-primary)!important}
            button:focus-visible,input:focus-visible,select:focus-visible{outline-color:var(--city-secondary)!important}
            .inventory-slot--primary::after{border-color:var(--city-primary)!important}`;
            document.head.append(roles);
        }

        root.style.setProperty('--city-primary',settings.accent);
        root.style.setProperty('--city-secondary',settings.secondary);
        const rootStyle=getComputedStyle(root);
        for(const name of ['--theme-accent','--accent','--mint','--primary','--teal','--md-primary','--brand','--theme-secondary','--secondary','--cyan','--blue','--settings-cyan','--ka-cyan','--accent-rgb','--primary-rgb','--secondary-rgb','--city-primary','--city-secondary']){
            if(!rootFormats.has(name))rootFormats.set(name,rootStyle.getPropertyValue(name));
            root.style.setProperty(name,cssValue(rootFormats.get(name),name));
        }
        lookupPhrases(packs[settings.language]||packs[settings.language.split('-')[0]]||{});
        window.AdminConfig.settings=Object.freeze({...settings});
        window.dispatchEvent(new CustomEvent('adminconfig:settings',{detail:{...settings}}));
        sheetsDirty=true;schedule(document.body);
    }
    window.AdminConfig={settings:Object.freeze({...settings}),apply,text:translated,
        money(value){return new Intl.NumberFormat(settings.numberLocale,{style:'currency',currency:settings.currencyCode}).format(Number(value)||0);}};
    observer.observe(document.documentElement,observerOptions);
    document.addEventListener('load',e=>{if(e.target.tagName==='LINK'){sheetsDirty=true;schedule(document.body);}},true);
    window.addEventListener('message',e=>{if(e.data?.action==='adminconfig:theme')apply(e.data);});

    // CSS-in-JS may insert rules without adding a DOM node.
    for(const method of ['insertRule','replaceSync','replace']){
        const original=CSSStyleSheet.prototype[method];if(!original)continue;
        CSSStyleSheet.prototype[method]=function(...args){
            const result=original.apply(this,args);
            const refresh=()=>{sheetsDirty=true;schedule(document.body);};
            if(result&&typeof result.then==='function')result.then(refresh,()=>{});else refresh();
            return result;
        };
    }
    // Physical medical/crafting screens draw their UI directly onto a canvas.
    // Fleet textures, vehicle paint and map canvases are deliberately excluded.
    if(/cfx-nui-(?:dr_oncology|dr_xray|dr_pillbox_scripts|dr_departments|dr_ambulance_job|illegal_crafting|dr-3dprinter)(?:$|[/:])/.test(location.host)){
        const proto=CanvasRenderingContext2D.prototype;
        for(const name of ['fillText','strokeText']){
            const original=proto[name];
            proto[name]=function(text,...args){return original.call(this,translated(String(text)),...args);};
        }
        for(const name of ['fillStyle','strokeStyle']){
            const descriptor=Object.getOwnPropertyDescriptor(proto,name);
            if(!descriptor?.set||!descriptor.configurable)continue;
            Object.defineProperty(proto,name,{...descriptor,set(value){
                descriptor.set.call(this,typeof value==='string'?cssValue(value,name):value);
            }});
        }
    }
    async function read(url){const controller=new AbortController();const timer=setTimeout(()=>controller.abort(),5000);try{const res=await fetch(url,{signal:controller.signal,cache:'no-store'});if(!res.ok)throw Error('settings unavailable');return await res.json();}finally{clearTimeout(timer);}}
    const base='https://cfx-nui-adminconfig/web/';
    let requestedSettings={...defaults};
    async function apply(update={}){
        requestedSettings={...requestedSettings,...update};
        const input={...requestedSettings};
        const request=++applyGeneration;
        const language=/^[a-z]{2}(?:-[a-z]{2})?$/i.test(input.language||'')?input.language.toLowerCase():settings.language;
        if(language!=='en'&&!packs[language]){
            if(!loads.has(language))loads.set(language,read(base+'phrases/'+language+'.json').then(pack=>{packs[language]=pack;}).catch(()=>{loads.delete(language);}));
            await loads.get(language);
        }
        if(request!==applyGeneration)return;
        const next={...settings,...input,language};
        if(initialized&&(language==='en'||packs[language])&&['language','accent','secondary','currency','currencyCode','numberLocale','serverName'].every(key=>next[key]===settings[key]))return;
        applyLoaded({...input,language});
    }
    // Standalone DUIs have no parent NUI callback. Both entry paths load the selected pack.
    // Ignore a stale startup snapshot if a newer authoritative callback has already arrived.
    const snapshotGeneration=applyGeneration;
    read(base+'runtime.json').then(data=>{if(applyGeneration===snapshotGeneration)apply(data);}).catch(()=>{});
    if(typeof GetParentResourceName==='function'){
        const controller=new AbortController();const timer=setTimeout(()=>controller.abort(),5000);
        fetch('https://'+GetParentResourceName()+'/adminconfig:ready',{method:'POST',headers:{'Content-Type':'application/json'},body:'{}',signal:controller.signal})
            .then(r=>r.json()).then(data=>{if(data.settings)apply(data.settings);}).catch(()=>{}).finally(()=>clearTimeout(timer));
    }
})();
