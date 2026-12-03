// Reference Market presentation with RTX's authoritative supplement checkout.
(() => {
  const frame=document.createElement('iframe');frame.id='gym-market';frame.src='market/index.html';frame.title='Gym supplement store';frame.hidden=true;
  document.body.append(frame);let latest;
  const send=data=>frame.contentWindow?.postMessage(data,location.origin);
  window.addEventListener('message',event=>{
    const d=event.data||{};
    if(event.source===frame.contentWindow){
      if(d.gymMarket==='ready'&&latest)send(latest);
      if(d.gymMarket==='close'){frame.hidden=true;latest=null;gymSendNui('gyms_close');}
      if(d.gymMarket==='checkout')gymSendNui('gyms_checkout',{items:d.items,request:d.request});
      return;
    }
    if(d.message==='GymShopOpen'){
      latest=d;frame.hidden=false;document.getElementById('gym-entry').classList.remove('is-open');send(d);
    }
    if(d.message==='GymShopUpdate'){if(latest)latest={message:'GymShopOpen',state:d.state};send(d);}
    if(d.message==='GymShopCheckoutResult')send(d);
    if(d.message==='GymShopHide'||d.message==='KarmaPanelsClose'){frame.hidden=true;latest=null;}
  });
  document.addEventListener('keydown',e=>{if(e.key==='Escape'&&!frame.hidden){frame.hidden=true;latest=null;gymSendNui('gyms_close');}});
  $(document).on('click','#gyme-open-shop',()=>gymSendNui('gyme_shop'));
})();
