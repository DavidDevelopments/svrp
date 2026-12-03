(() => {
  const $=id=>document.getElementById(id);
  let state={items:[]},cart={},busy=false,request=0;
  const money=n=>'$'+Number(n||0).toLocaleString();
  const image=item=>item.image?(/^(https?:|data:|nui:|\/)/.test(item.image)?item.image:'../'+item.image):`../img/supplements/${item.item}.webp`;
  function send(action,data={}){parent.postMessage({gymMarket:action,...data},location.origin);}
  function render(){
    $('title').textContent=state.name||'GYM SUPPLEMENTS';
    $('products').replaceChildren();
    for(const item of [...state.items].sort((a,b)=>String(a.label).localeCompare(String(b.label)))){
      const product=document.createElement('button');product.className='product';product.title=item.description||'';
      const name=document.createElement('span');name.className='name';name.textContent=item.label;
      const price=document.createElement('span');price.className='price';price.textContent=money(item.price);
      const img=document.createElement('img');img.src=image(item);img.alt='';img.onerror=()=>img.hidden=true;
      const add=document.createElement('span');add.className='add';add.textContent='ADD TO CART';
      product.append(name,price,img,add);product.onclick=e=>{if(busy)return;cart[item.item]=Math.min(10,(cart[item.item]||0)+(e.shiftKey?10:1));renderCart();};
      $('products').append(product);
    }
    renderCart();
  }
  function renderCart(){
    $('cartLines').replaceChildren();let total=0;
    for(const [id,qty] of Object.entries(cart)){
      const item=state.items.find(i=>i.item===id);if(!item){delete cart[id];continue;}
      total+=Number(item.price)*qty;
      const line=document.createElement('div');line.className='line';
      const icon=document.createElement('img');icon.src=image(item);icon.alt='';
      const count=document.createElement('span');count.className='qty';count.textContent=`${qty}x`;
      const label=document.createElement('span');label.className='label';label.textContent=item.label;
      const amount=document.createElement('span');amount.className='amount';amount.textContent=money(item.price*qty);
      line.append(icon,count,label,amount);
      for(const [text,delta] of [['−',-1],['+',1]]){
        const b=document.createElement('button');b.textContent=text;b.disabled=busy;b.setAttribute('aria-label',`${delta<0?'Remove':'Add'} ${item.label}`);
        b.onclick=()=>{cart[id]=Math.min(10,cart[id]+delta);if(cart[id]<=0)delete cart[id];renderCart();};line.append(b);
      }
      $('cartLines').append(line);
    }
    $('subtotal').textContent=money(total);$('tax').textContent=money(state.money);$('total').textContent=money(total);
    $('pay').disabled=busy||!Object.keys(cart).length;$('pay').textContent=busy?'PROCESSING…':'CASH PAY';
  }
  $('pay').onclick=()=>{
    if(busy||!Object.keys(cart).length)return;
    busy=true;request++;$('status').textContent='Processing your supplements…';renderCart();
    send('checkout',{request,items:Object.entries(cart).map(([item,amount])=>({item,amount}))});
  };
  $('close').onclick=()=>{if(!busy)send('close');};
  document.addEventListener('keydown',e=>{
    if(e.key==='Escape'){e.preventDefault();if(!busy)send('close');}
    if(['ArrowUp','ArrowDown'].includes(e.key)){
      e.preventDefault();const products=[...document.querySelectorAll('.product')];if(!products.length)return;
      const i=products.indexOf(document.activeElement),d=e.key==='ArrowDown'?1:-1;products[(i+d+products.length)%products.length].focus();
    }
  });
  window.addEventListener('message',({data,source})=>{
    if(source!==parent)return;
    if(data?.message==='GymShopOpen'){state=data.state||{items:[]};cart={};busy=false;$('status').textContent='Supplements apply when purchased.';render();}
    if(data?.message==='GymShopUpdate'){state=data.state||state;render();}
    if(data?.message==='GymShopCheckoutResult'&&data.request===request){
      busy=false;for(const [id,amount] of Object.entries(data.purchased||{})){cart[id]=Math.max(0,(cart[id]||0)-amount);if(!cart[id])delete cart[id];}
      $('status').textContent=data.reason==='busy'?'The counter is busy. Please try again.':data.ok?'Purchase complete. Supplements applied.':'Some supplements could not be purchased. Unpurchased items remain in your cart.';renderCart();
    }
  });
  send('ready');
})();
