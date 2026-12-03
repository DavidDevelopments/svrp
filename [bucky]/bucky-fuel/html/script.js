// ==================== BUCKY FUEL - NUI ROUTER ==================== //
// Routes Lua messages to the station UI. Every screen (station card, management
// dashboard, pump terminal) renders inside BuckyDash's shadow root (dashboard.js).

let currentStationId = null;
let currentData = null;

const post = async (action, data = {}) => {
    try {
        await fetch(`https://bucky-fuel/${action}`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(data)
        });
    } catch (e) {
        console.error('[bucky-fuel] Post error:', e);
    }
};

// Closes the station UI (card / dashboard) and tells Lua to drop focus.
function closeUI() {
    if (!(window.BuckyCan && BuckyCan.isShown()) && !BuckyDash.unloading()) document.body.style.display = 'none';
    BuckyDash.hide();
    currentStationId = null;
    currentData = null;
    post('close');
}

function showStation(d, view) {
    currentStationId = d.stationId;
    currentData = d;
    document.body.style.display = 'block';
    BuckyDash.openCard(d, view);
}

function showManage(d) {
    currentStationId = d.stationId;
    currentData = d;
    document.body.style.display = 'block';
    BuckyDash.open(d);
}

window.addEventListener('message', e => {
    const { action, data } = e.data;

    switch (action) {
        case 'showWelcome':
            showStation(data);
            break;
        case 'showPurchase':
            // Legacy support
            showStation({ ...data, forSale: true, isOwner: false, salePrice: data.price || data.salePrice }, 'buy');
            break;
        case 'showManage':
            showManage(data);
            break;
        case 'showInfo':
            showStation(data, 'info');
            break;
        case 'updateStationData':
            // Live refresh after a server action
            currentData = data;
            if (BuckyDash.isOpen()) BuckyDash.update(data);
            break;
        case 'openRefuelTerminal':
            document.body.style.display = 'block';
            BuckyDash.openPump(data);
            break;
        case 'tankerUnload':
            document.body.style.display = 'block';
            BuckyDash.unload(data);
            break;
        case 'tankerUnloadEnd':
            BuckyDash.unloadEnd(data);
            break;
        case 'pumpDispense':
            BuckyDash.pumpDispense(data);
            break;
        case 'pumpDone':
            BuckyDash.pumpDone(data);
            break;
        case 'hide':
            closeUI();
            break;
    }
});

document.addEventListener('keydown', e => {
    if (e.key !== 'Escape' || !BuckyDash.isOpen()) return;
    if (BuckyDash.mode() === 'pump') BuckyDash.closePump();
    else closeUI();
});
