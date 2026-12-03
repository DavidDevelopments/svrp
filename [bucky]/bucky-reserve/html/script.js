// Browser standalone test environment detection
const isBrowserMode = (typeof window.invokeNative === 'undefined');
if (typeof window.GetParentResourceName === 'undefined') {
    window.GetParentResourceName = () => 'bucky-reserve';
}

// Commercial Station Valuation & Upgrade Specifications (Stations 1-26)
const STATION_SPECS = {
    1:  { tier: 4, pumps: 4, tankCapacity: 40000, maxTankLevel: 2, maxPriceLevel: 2, maxTruckLevel: 1, baseVolume: 8500,  margin: 18.5, taxRate: 0.0075 },
    2:  { tier: 4, pumps: 2, tankCapacity: 35000, maxTankLevel: 2, maxPriceLevel: 2, maxTruckLevel: 1, baseVolume: 7800,  margin: 18.0, taxRate: 0.0075 },
    3:  { tier: 5, pumps: 2, tankCapacity: 25000, maxTankLevel: 1, maxPriceLevel: 1, maxTruckLevel: 1, baseVolume: 5100,  margin: 22.0, taxRate: 0.0050 },
    4:  { tier: 5, pumps: 2, tankCapacity: 25000, maxTankLevel: 1, maxPriceLevel: 1, maxTruckLevel: 1, baseVolume: 4900,  margin: 22.5, taxRate: 0.0050 },
    5:  { tier: 2, pumps: 8, tankCapacity: 80000, maxTankLevel: 4, maxPriceLevel: 3, maxTruckLevel: 3, baseVolume: 24500, margin: 21.0, taxRate: 0.0125 },
    6:  { tier: 4, pumps: 2, tankCapacity: 35000, maxTankLevel: 2, maxPriceLevel: 2, maxTruckLevel: 1, baseVolume: 8200,  margin: 18.5, taxRate: 0.0075 },
    7:  { tier: 5, pumps: 2, tankCapacity: 25000, maxTankLevel: 1, maxPriceLevel: 1, maxTruckLevel: 1, baseVolume: 4600,  margin: 23.0, taxRate: 0.0050 },
    8:  { tier: 4, pumps: 2, tankCapacity: 35000, maxTankLevel: 2, maxPriceLevel: 2, maxTruckLevel: 1, baseVolume: 7200,  margin: 19.0, taxRate: 0.0075 },
    9:  { tier: 4, pumps: 4, tankCapacity: 45000, maxTankLevel: 3, maxPriceLevel: 2, maxTruckLevel: 2, baseVolume: 10500, margin: 19.5, taxRate: 0.0075 },
    10: { tier: 5, pumps: 2, tankCapacity: 25000, maxTankLevel: 1, maxPriceLevel: 1, maxTruckLevel: 1, baseVolume: 5400,  margin: 22.0, taxRate: 0.0050 },
    11: { tier: 5, pumps: 2, tankCapacity: 25000, maxTankLevel: 1, maxPriceLevel: 1, maxTruckLevel: 1, baseVolume: 4300,  margin: 24.0, taxRate: 0.0050 },
    12: { tier: 2, pumps: 4, tankCapacity: 70000, maxTankLevel: 3, maxPriceLevel: 3, maxTruckLevel: 2, baseVolume: 19800, margin: 22.0, taxRate: 0.0125 },
    13: { tier: 5, pumps: 2, tankCapacity: 30000, maxTankLevel: 2, maxPriceLevel: 2, maxTruckLevel: 1, baseVolume: 6100,  margin: 21.0, taxRate: 0.0050 },
    14: { tier: 3, pumps: 2, tankCapacity: 45000, maxTankLevel: 3, maxPriceLevel: 3, maxTruckLevel: 2, baseVolume: 12200, margin: 20.0, taxRate: 0.0100 },
    15: { tier: 2, pumps: 4, tankCapacity: 65000, maxTankLevel: 4, maxPriceLevel: 3, maxTruckLevel: 2, baseVolume: 18500, margin: 21.5, taxRate: 0.0125 },
    16: { tier: 1, pumps: 6, tankCapacity: 90000, maxTankLevel: 4, maxPriceLevel: 4, maxTruckLevel: 3, baseVolume: 32500, margin: 25.5, taxRate: 0.0150 },
    17: { tier: 3, pumps: 4, tankCapacity: 55000, maxTankLevel: 3, maxPriceLevel: 3, maxTruckLevel: 2, baseVolume: 15400, margin: 20.5, taxRate: 0.0100 },
    18: { tier: 3, pumps: 2, tankCapacity: 50000, maxTankLevel: 3, maxPriceLevel: 3, maxTruckLevel: 2, baseVolume: 14100, margin: 20.0, taxRate: 0.0100 },
    19: { tier: 1, pumps: 4, tankCapacity: 85000, maxTankLevel: 4, maxPriceLevel: 4, maxTruckLevel: 3, baseVolume: 28000, margin: 24.5, taxRate: 0.0150 },
    20: { tier: 3, pumps: 4, tankCapacity: 60000, maxTankLevel: 3, maxPriceLevel: 3, maxTruckLevel: 2, baseVolume: 16800, margin: 21.0, taxRate: 0.0100 },
    21: { tier: 3, pumps: 2, tankCapacity: 45000, maxTankLevel: 3, maxPriceLevel: 2, maxTruckLevel: 2, baseVolume: 12900, margin: 20.5, taxRate: 0.0100 },
    22: { tier: 3, pumps: 2, tankCapacity: 50000, maxTankLevel: 3, maxPriceLevel: 3, maxTruckLevel: 2, baseVolume: 13600, margin: 21.0, taxRate: 0.0100 },
    23: { tier: 1, pumps: 4, tankCapacity: 90000, maxTankLevel: 4, maxPriceLevel: 4, maxTruckLevel: 3, baseVolume: 31000, margin: 25.0, taxRate: 0.0150 },
    24: { tier: 2, pumps: 6, tankCapacity: 75000, maxTankLevel: 4, maxPriceLevel: 3, maxTruckLevel: 3, baseVolume: 22400, margin: 22.0, taxRate: 0.0125 },
    25: { tier: 1, pumps: 6, tankCapacity: 100000, maxTankLevel: 4, maxPriceLevel: 4, maxTruckLevel: 3, baseVolume: 38500, margin: 27.0, taxRate: 0.0150 },
    26: { tier: 4, pumps: 2, tankCapacity: 35000, maxTankLevel: 2, maxPriceLevel: 2, maxTruckLevel: 1, baseVolume: 7900,  margin: 19.0, taxRate: 0.0075 },
};

function getBrowserMockData() {
    const stationDefs = [
        { id: 1,  name: "Sandy Shores North",    tier: 4, pumps: 4, price: 7000000,  category: "blaine", category_name: "Blaine County & Countryside",     image: "img/stations/station_1.webp", for_sale: false, owner_name: "Trevor Philips" },
        { id: 2,  name: "Harmony",               tier: 4, pumps: 2, price: 6200000,  category: "blaine", category_name: "Blaine County & Countryside",     image: "img/stations/station_2.webp", for_sale: true },
        { id: 3,  name: "Grand Senora East",     tier: 5, pumps: 2, price: 4000000,  category: "blaine", category_name: "Blaine County & Countryside",     image: "img/stations/station_3.webp", for_sale: false, owner_name: "Bucky R." },
        { id: 4,  name: "Grand Senora West",     tier: 5, pumps: 2, price: 3800000,  category: "blaine", category_name: "Blaine County & Countryside",     image: "img/stations/station_4.webp", for_sale: true },
        { id: 5,  name: "Senora Freeway",        tier: 2, pumps: 8, price: 18500000, category: "blaine", category_name: "Blaine County & Countryside",     image: "img/stations/station_5.webp", for_sale: true },
        { id: 6,  name: "Grapeseed",             tier: 4, pumps: 2, price: 6500000,  category: "blaine", category_name: "Blaine County & Countryside",     image: "img/stations/station_6.webp", for_sale: false, owner_name: "O'Neil Bros" },
        { id: 7,  name: "Sandy Shores South",    tier: 5, pumps: 2, price: 3600000,  category: "blaine", category_name: "Blaine County & Countryside",     image: "img/stations/station_7.webp", for_sale: true },
        { id: 8,  name: "Paleto Bay North",      tier: 4, pumps: 2, price: 5500000,  category: "blaine", category_name: "Blaine County & Countryside",     image: "img/stations/station_8.webp", for_sale: false, owner_name: "Paleto Logistics" },
        { id: 9,  name: "Paleto Bay",            tier: 4, pumps: 4, price: 7500000,  category: "blaine", category_name: "Blaine County & Countryside",     image: "img/stations/station_9.webp", for_sale: false, owner_name: "Great Ocean Oil" },
        { id: 10, name: "Paleto South",          tier: 5, pumps: 2, price: 4400000,  category: "blaine", category_name: "Blaine County & Countryside",     image: "img/stations/station_10.webp", for_sale: true },
        { id: 11, name: "Cassidy Trail",         tier: 5, pumps: 2, price: 3500000,  category: "blaine", category_name: "Blaine County & Countryside",     image: "img/stations/station_11.webp", for_sale: true },
        { id: 12, name: "Chumash",               tier: 2, pumps: 4, price: 15500000, category: "hills",  category_name: "Western Coast & Hills",           image: "img/stations/station_12.webp", for_sale: false, owner_name: "Ron Oil Corp" },
        { id: 13, name: "Banham Canyon",         tier: 5, pumps: 2, price: 4800000,  category: "hills",  category_name: "Western Coast & Hills",           image: "img/stations/station_13.webp", for_sale: true },
        { id: 14, name: "Richman Glen",          tier: 3, pumps: 2, price: 9000000,  category: "hills",  category_name: "Western Coast & Hills",           image: "img/stations/station_14.webp", for_sale: false, owner_name: "Vinewood Elite" },
        { id: 15, name: "Pacific Bluffs",        tier: 2, pumps: 4, price: 14500000, category: "hills",  category_name: "Western Coast & Hills",           image: "img/stations/station_15.webp", for_sale: true },
        { id: 16, name: "Little Seoul",          tier: 1, pumps: 6, price: 26500000, category: "city",   category_name: "Los Santos City Central & South", image: "img/stations/station_16.webp", for_sale: false, owner_name: "Seoul Holdings" },
        { id: 17, name: "La Puerta",             tier: 3, pumps: 4, price: 11500000, category: "city",   category_name: "Los Santos City Central & South", image: "img/stations/station_17.webp", for_sale: true },
        { id: 18, name: "Davis",                 tier: 3, pumps: 2, price: 10500000, category: "city",   category_name: "Los Santos City Central & South", image: "img/stations/station_18.webp", for_sale: false, owner_name: "Southside Fuel Co." },
        { id: 19, name: "Strawberry",            tier: 1, pumps: 4, price: 22500000, category: "city",   category_name: "Los Santos City Central & South", image: "img/stations/station_19.webp", for_sale: true },
        { id: 20, name: "La Mesa",               tier: 3, pumps: 4, price: 12500000, category: "city",   category_name: "Los Santos City Central & South", image: "img/stations/station_20.webp", for_sale: true },
        { id: 21, name: "Murrieta Heights",      tier: 3, pumps: 2, price: 9500000,  category: "city",   category_name: "Los Santos City Central & South", image: "img/stations/station_21.webp", for_sale: false, owner_name: "Industrial Oil Group" },
        { id: 22, name: "Mirror Park",           tier: 3, pumps: 2, price: 10000000, category: "city",   category_name: "Los Santos City Central & South", image: "img/stations/station_22.webp", for_sale: true },
        { id: 23, name: "Downtown Vinewood",     tier: 1, pumps: 4, price: 24000000, category: "city",   category_name: "Los Santos City Central & South", image: "img/stations/station_23.webp", for_sale: false, owner_name: "Vinewood Stars" },
        { id: 24, name: "Tataviam Mountains",    tier: 2, pumps: 6, price: 17000000, category: "city",   category_name: "Los Santos City Central & South", image: "img/stations/station_24.webp", for_sale: true },
        { id: 25, name: "Pillbox Hill",          tier: 1, pumps: 6, price: 28000000, category: "city",   category_name: "Los Santos City Central & South", image: "img/stations/station_25.webp", for_sale: false, owner_name: "Central LS Corporation" },
        { id: 26, name: "South Los Santos",      tier: 4, pumps: 2, price: 5800000,  category: "city",   category_name: "Los Santos City Central & South", image: "img/stations/station_26.webp", for_sale: true },
    ];

    const stations = stationDefs.map(s => ({
        id: s.id,
        station_id: s.id,
        label: s.name,
        name: s.name,
        price: s.price,
        sale_price: s.price,
        tier: s.tier,
        pumps: s.pumps,
        for_sale: s.for_sale,
        owner_name: s.owner_name || null,
        category: s.category,
        category_name: s.category_name,
        image: s.image,
        fuel: Math.floor(Math.random() * 25000) + 15000,
        max_fuel: 50000
    }));

    const now = Math.floor(Date.now() / 1000);
    const H = 3600, D = 86400;
    const people = [
        ['Bucky Roberts', 'BCK00789'], ['Vinewood Elite', 'VNW00123'], ['Trevor Philips', 'TP0001'],
        ['Amanda De Santa', 'ADS4412'], ['Lamar Davis', 'LMD2210'], ['Lester Crest', 'LCR0099']
    ];
    const sources = [
        ['Fuel Dealership Income Tax (12%)', 1], ['Loan Repayment', 1], ['Wealth Tax (Auto)', 1],
        ['Station Purchase', 1], ['Loan Disbursed', -1], ['Government Payroll (Police)', -1],
        ['Station Upgrade', 1], ['Government Payroll (EMS)', -1]
    ];
    const taxLogs = [];
    for (let i = 0; i < 32; i++) {
        const [src, sign] = sources[(i * 5) % sources.length];
        const [name, cid] = people[(i * 7) % people.length];
        const base = src.startsWith('Loan Disbursed') ? 400000 : src.startsWith('Government') ? 1500 : src.startsWith('Station') ? 900000 : 60000;
        taxLogs.push({ id: 900 - i, name, citizenid: cid, amount: sign * Math.round(base * (0.4 + ((i * 37) % 17) / 10)), source: src, timestamp: now - i * 5 * H });
    }
    const payroll = [];
    for (let i = 0; i < 18; i++) {
        const dept = i % 3 === 0 ? 'EMS' : 'Police';
        const [name, cid] = people[(i * 5) % people.length];
        payroll.push({ id: 700 - i, name, citizenid: cid, amount: -(dept === 'EMS' ? 1200 : 1500), source: 'Government Payroll (' + dept + ')', timestamp: now - i * 600 });
    }

    return {
        isEmployee: true,
        playerData: { name: 'Bucky Roberts', citizenid: 'BCK00789' },
        creditScore: 745,
        creditRating: 'Very Good',
        loanLimit: 6000000,
        interestRate: 3,
        revisionBonus: 0,
        myLoans: [
            { id: 41, amount: 500000, remaining: 320000, interest_rate: 1.29, payment_type: '3day', next_payment_due: now + 20 * H, status: 'active' },
            { id: 57, amount: 1200000, remaining: 950000, interest_rate: 10.5, payment_type: 'weekly', reason: 'Expand the Grapeseed station', next_payment_due: now - 3 * H, status: 'active' },
            { id: 63, amount: 2500000, remaining: 2500000, interest_rate: 10.5, payment_type: 'weekly', reason: 'Buy the Pillbox Hill station', next_payment_due: 0, status: 'pending' }
        ],
        requests: [
            { id: 63, name: 'Bucky Roberts', citizenid: 'BCK00789', amount: 2500000, reason: 'Buy the Pillbox Hill station', contact_number: '555-0147', status: 'pending' },
            { id: 64, name: 'Lamar Davis', citizenid: 'LMD2210', amount: 750000, reason: 'Open a tuning garage in Strawberry', contact_number: '555-0199', status: 'pending' }
        ],
        activeLoans: [
            { id: 41, citizenid: 'BCK00789', name: 'Bucky Roberts', amount: 500000, remaining: 320000, interest_rate: 1.29, status: 'active', next_payment_due: now + 20 * H, isOnline: true },
            { id: 57, citizenid: 'BCK00789', name: 'Bucky Roberts', amount: 1200000, remaining: 950000, interest_rate: 10.5, reason: 'Expand the Grapeseed station', status: 'active', next_payment_due: now - 3 * H, isOnline: true },
            { id: 38, citizenid: 'ADS4412', name: 'Amanda De Santa', amount: 3000000, remaining: 1840000, interest_rate: 3, status: 'active', next_payment_due: now + 3 * D, isOnline: false }
        ],
        economyData: {
            reserve: 486500000,
            moneyInCirculation: 2140000000,
            taxRevenue: 18420000,
            outstandingLoans: 64200000,
            inflation: 1.84,
            healthScore: 72,
            reserveRatio: 100,
            loanStats: { active: 23, pending: 2, paid: 61, defaulted: 4, repaymentRate: 68, defaultRate: 4 },
            taxBreakdown: [
                { source: 'Fuel Dealership Income Tax (12%)', amount: 7200000 },
                { source: 'Wealth Tax (Auto)', amount: 5100000 },
                { source: 'Loan Repayment', amount: 3900000 },
                { source: 'Station Purchase', amount: 1500000 },
                { source: 'Station Upgrade', amount: 520000 },
                { source: 'Employee Salary Tax', amount: 200000 }
            ],
            topContributors: [
                { citizenid: 'VNW00123', name: 'Vinewood Elite', total: 6400000 },
                { citizenid: 'ADS4412', name: 'Amanda De Santa', total: 4100000 },
                { citizenid: 'BCK00789', name: 'Bucky Roberts', total: 2900000 },
                { citizenid: 'TP0001', name: 'Trevor Philips', total: 1700000 },
                { citizenid: 'LCR0099', name: 'Lester Crest', total: 880000 }
            ],
            gdpHistory: [21400000, 22800000, 22100000, 24900000, 26300000, 25800000, 28600000],
            stationStats: { owned: 12, forSale: 14, avgPrice: 11800000, total: 26 },
            fuelStats: { totalIncome: 41200000, avgPrice: 1.92, totalSales: 1850000, totalCustomers: 9400 }
        },
        taxLogs: taxLogs,
        payroll: payroll,
        accounts: {
            players: [
                { citizenid: 'VNW00123', firstname: 'Vinewood', lastname: 'Elite', bankBalance: 412000000, cryptoBalance: 120, creditScore: 812, activeLoans: 0, loanTotal: 0, isOnline: true, hasConsented: true, nextTaxDate: now + 4 * D, otherAccounts: [{ name: 'Savings', balance: 30000000 }] },
                { citizenid: 'ADS4412', firstname: 'Amanda', lastname: 'De Santa', bankBalance: 188000000, cryptoBalance: 0, creditScore: 731, activeLoans: 1, loanTotal: 1840000, isOnline: false, hasConsented: true, nextTaxDate: now + 1 * D, otherAccounts: [] },
                { citizenid: 'TP0001', firstname: 'Trevor', lastname: 'Philips', bankBalance: 96000000, cryptoBalance: 4400, creditScore: 488, activeLoans: 0, loanTotal: 0, isOnline: true, hasConsented: false, nextTaxDate: null, otherAccounts: [] },
                { citizenid: 'LCR0099', firstname: 'Lester', lastname: 'Crest', bankBalance: 61000000, cryptoBalance: 90000, creditScore: 655, activeLoans: 0, loanTotal: 0, isOnline: true, hasConsented: true, nextTaxDate: now + 6 * D, otherAccounts: [] }
            ],
            total: 4, page: 1, totalPages: 1
        },
        transactions: [
            { id: 1, type: 'repayment', amount: 80000, description: 'Partial Repayment' },
            { id: 2, type: 'interest', amount: 6400, description: 'Interest Accrual (3day)' },
            { id: 3, type: 'principal', amount: 500000, description: 'Loan Auto-Approved & Disbursed' }
        ],
        creditLogs: [
            { reason: 'Repayment Milestone', amount: 2, date: now - H },
            { reason: 'Loan Completion Bonus', amount: 10, date: now - D },
            { reason: 'Missed Payment Penalty', amount: -5, date: now - 3 * D },
            { reason: 'Repayment Milestone', amount: 1, date: now - 5 * D }
        ],
        stations: stations
    };
}

// Browser preview: a plausible mint register (never used in-game)
function getMintMock(range) {
    const now = Math.floor(Date.now() / 1000), H = 3600, D = 86400;
    const admins = [['Bucky Forbes', 'BCK00789', 'bucky'], ['Lester Crest', 'LCR0099', 'lester_rp'], ['Server console', null, 'Console / txAdmin']];
    const targets = [['Lamar Davis', 'LMD2210'], ['Amanda De Santa', 'ADS4412'], ['Trevor Philips', 'TP0001'], ['Bucky Forbes', 'BCK00789']];
    const plan = [
        [0.2, 0, 'mint', 'bank', 5000000, 'givemoney'], [1.5, 1, 'mint', 'cash', 250000, 'givemoney'],
        [5, 2, 'mint', 'reserve', 25000000, 'rbiadd'], [9, 0, 'burn', 'bank', 1200000, 'removemoney'],
        [20, 1, 'mint', 'bank', 10000000, 'setmoney'], [30, 0, 'mint', 'crypto', 40000, 'givemoney'],
        [52, 2, 'mint', 'cash', 750000, 'givemoney'], [75, 1, 'burn', 'cash', 300000, 'setmoney'],
        [100, 0, 'mint', 'bank', 2500000, 'givemoney'], [130, 3, 'mint', 'bank', 180000, null],
        [170, 1, 'mint', 'bank', 6000000, 'givemoney'], [230, 0, 'mint', 'reserve', 50000000, 'rbiadd'],
        [290, 2, 'burn', 'bank', 4000000, 'removemoney']
    ];
    const all = plan.map(([h, a, kind, type, amount, cmd], i) => {
        const [iname, icid, iplayer] = a === 3 ? ['Unattributed', null, null] : admins[a];
        const [tname, tcid] = type === 'reserve' ? ['Reserve vault', null] : targets[i % targets.length];
        const before = type === 'reserve' ? 480000000 : 1000000 + (i * 733331) % 9000000;
        const id = 140 - i;
        const argTarget = 10 + (i % 4);
        return {
            id, timestamp: now - Math.round(h * H), kind, money_type: type, amount,
            balance_before: kind === 'mint' ? before : before + amount, balance_after: kind === 'mint' ? before + amount : before,
            channel: a === 3 ? 'flagged' : a === 2 ? 'console' : 'command', command: cmd,
            raw_command: cmd === 'rbiadd' ? 'rbiadd ' + amount : cmd ? cmd + ' ' + argTarget + ' ' + type + ' ' + amount : null,
            issuer_name: iname, issuer_player: iplayer, issuer_cid: icid, target_name: tname, target_cid: tcid,
            reason: a === 3 ? 'admin event payout' : type === 'reserve' ? 'Public ledger shows: Interest from World Bank Reserve' : null
        };
    });
    const span = { '24h': D, '7d': 7 * D, '30d': 30 * D, all: 1e10 }[range] || 7 * D;
    const entries = all.filter(e => now - e.timestamp <= span);
    const totals = { minted: 0, burned: 0, events: entries.length, byType: {}, issuers: 0 };
    const iss = {};
    for (const e of entries) {
        const k = e.kind === 'mint' ? 'minted' : 'burned';
        totals[k] += e.amount;
        (totals.byType[e.money_type] = totals.byType[e.money_type] || { minted: 0, burned: 0 })[k] += e.amount;
        const key = e.issuer_name;
        const r = iss[key] = iss[key] || { issuer_name: e.issuer_name, issuer_cid: e.issuer_cid, channel: e.channel, minted: 0, burned: 0, n: 0, last: 0 };
        r[k] += e.amount; r.n++; r.last = Math.max(r.last, e.timestamp);
    }
    const daily = Array.from({ length: 14 }, () => ({ minted: 0, burned: 0 }));
    for (const e of all) {
        const d = Math.floor((now - e.timestamp) / D);
        if (d < 14) daily[13 - d][e.kind === 'mint' ? 'minted' : 'burned'] += e.amount;
    }
    const issuers = Object.values(iss).sort((a, b) => b.minted - a.minted);
    totals.issuers = issuers.length;
    const largest = entries.filter(e => e.kind === 'mint').sort((a, b) => b.amount - a.amount)[0] || null;
    return { range, entries, totals, issuers, daily, largest, largeAmount: 1000000, commands: ['givemoney', 'rbiadd', 'rbiremove', 'removemoney', 'setmoney'] };
}

// ---------------------------------------------------------------------------
// Formatting
// ---------------------------------------------------------------------------
function trimZeros(str) {
    return str.indexOf('.') === -1 ? str : str.replace(/\.?0+$/, '');
}

// 12500 -> "12.5k", 6500000 -> "6.5M" (no currency sign)
function fmtCompact(value) {
    let v = Number(value);
    if (!isFinite(v)) return '0';
    const sign = v < 0 ? '-' : '';
    v = Math.abs(v);
    const units = [[1e12, 'T'], [1e9, 'B'], [1e6, 'M'], [1e3, 'k']];
    for (const [n, u] of units) {
        if (v >= n) return sign + trimZeros((v / n).toFixed(2)) + u;
    }
    return sign + Math.round(v).toLocaleString('en-US');
}

function fmtValue(v, format) {
    switch (format) {
        case 'money': return '$' + fmtCompact(v);
        case 'compact': return fmtCompact(v);
        case 'full': return '$' + Math.floor(v).toLocaleString('en-US');
        case 'pct': return v.toFixed(1) + '%';
        default: return Math.round(v).toLocaleString('en-US');
    }
}

// ---------------------------------------------------------------------------
// Static geometry (computed once)
// ---------------------------------------------------------------------------

// Guilloché rosette - the fine interlaced line pattern printed on banknotes.
// Hypotrochoid curves, rotated copies. Rendered as static SVG paths.
const GUILLOCHE = Object.freeze((function () {
    const paths = [];
    const R = 72, r = 26, d = 38, layers = 3;
    for (let k = 0; k < layers; k++) {
        const rot = (k / layers) * (Math.PI * 2 / 11);
        const scale = 1 - k * 0.14;
        let d0 = '';
        for (let i = 0; i <= 2200; i++) {
            const t = (i / 2200) * Math.PI * 2 * 13;
            const x = (R - r) * Math.cos(t) + d * Math.cos(((R - r) / r) * t);
            const y = (R - r) * Math.sin(t) - d * Math.sin(((R - r) / r) * t);
            const xr = (x * Math.cos(rot) - y * Math.sin(rot)) * scale;
            const yr = (x * Math.sin(rot) + y * Math.cos(rot)) * scale;
            d0 += (i ? 'L' : 'M') + xr.toFixed(1) + ' ' + yr.toFixed(1);
        }
        paths.push(d0);
    }
    // outer rings
    for (const rad of [104, 100]) {
        paths.push(`M${rad} 0 A${rad} ${rad} 0 1 1 ${-rad} 0 A${rad} ${rad} 0 1 1 ${rad} 0`);
    }
    return paths;
})());

// Tick marks around the credit gauge arc: one per 25 points, longer every 100
const GAUGE_TICKS = Object.freeze((function () {
    const ticks = [];
    for (let i = 0; i <= 22; i++) {
        const a = Math.PI * (1 - i / 22);
        const major = i % 4 === 0;
        const r1 = major ? 93 : 95.5, r2 = 100;
        ticks.push({
            x1: (100 + r1 * Math.cos(a)).toFixed(1), y1: (100 - r1 * Math.sin(a)).toFixed(1),
            x2: (100 + r2 * Math.cos(a)).toFixed(1), y2: (100 - r2 * Math.sin(a)).toFixed(1)
        });
    }
    return ticks;
})());

const UPCOMING_SECTORS = Object.freeze([
    { icon: 'fas fa-car', tag: 'Vehicle retail', title: 'Auto dealerships', desc: 'Showrooms with floorplan financing and customer car loans.' },
    { icon: 'fas fa-warehouse', tag: 'Supply chain', title: 'Logistics & warehouses', desc: 'Freight depots, cargo storage and wholesale distribution hubs.' },
    { icon: 'fas fa-martini-glass-citrus', tag: 'Hospitality', title: 'Nightlife & venues', desc: 'Licensed clubs and lounges with drink sales and VIP bookings.' },
    { icon: 'fas fa-puzzle-piece', tag: 'Bucky ecosystem', title: 'More sectors ahead', desc: 'New markets open here as more Bucky scripts join the city economy.' }
]);

const CHART_COLORS = ['#e9b44c', '#3ecf8e', '#5b9cf5', '#a78bfa', '#f2a93b', '#5f6b82'];

// Smooth line + filled area through a series of values (Catmull-Rom -> Bezier)
function buildSeries(values, W, H, padT, padB) {
    const v = (values || []).map(n => Number(n) || 0);
    if (v.length < 2) return { line: '', area: '', points: [], key: '' };
    const min = Math.min(...v), max = Math.max(...v);
    const span = max - min;
    const usable = H - padT - padB;
    const pts = v.map((val, i) => ({
        x: (i / (v.length - 1)) * W,
        y: span === 0 ? padT + usable / 2 : padT + (1 - (val - min) / span) * usable,
        v: val
    }));
    let d = `M${pts[0].x.toFixed(1)} ${pts[0].y.toFixed(1)}`;
    for (let i = 0; i < pts.length - 1; i++) {
        const p0 = pts[i - 1] || pts[i], p1 = pts[i], p2 = pts[i + 1], p3 = pts[i + 2] || p2;
        const c1x = p1.x + (p2.x - p0.x) / 6, c1y = p1.y + (p2.y - p0.y) / 6;
        const c2x = p2.x - (p3.x - p1.x) / 6, c2y = p2.y - (p3.y - p1.y) / 6;
        d += ` C${c1x.toFixed(1)} ${c1y.toFixed(1)} ${c2x.toFixed(1)} ${c2y.toFixed(1)} ${p2.x.toFixed(1)} ${p2.y.toFixed(1)}`;
    }
    return { line: d, area: `${d} L${W} ${H} L0 ${H} Z`, points: pts, key: v.join('|') };
}

// <count-up :value="n" format="money|compact|full|int|pct"> - eases between values
const CountUp = {
    props: {
        value: { type: Number, default: 0 },
        format: { type: String, default: 'int' },
        duration: { type: Number, default: 900 }
    },
    data() { return { shown: 0 }; },
    computed: {
        text() { return fmtValue(this.shown, this.format); }
    },
    watch: {
        value: { immediate: true, handler(v) { this.tween(Number(v) || 0); } }
    },
    methods: {
        tween(to) {
            if (this._raf) cancelAnimationFrame(this._raf);
            const from = this.shown;
            if (from === to) return;
            const dur = CountUp.instant ? 0 : this.duration;
            if (dur <= 0) { this.shown = to; return; }
            const start = performance.now();
            const step = (now) => {
                const t = Math.min(1, (now - start) / dur);
                this.shown = from + (to - from) * (1 - Math.pow(1 - t, 3));
                this._raf = t < 1 ? requestAnimationFrame(step) : 0;
            };
            this._raf = requestAnimationFrame(step);
        }
    },
    unmounted() { if (this._raf) cancelAnimationFrame(this._raf); },
    template: '<span class="num">{{ text }}</span>'
};

const app = Vue.createApp({
    data() {
        return {
            isVisible: false,
            isClosing: false,
            view: 'home', // home, loans, admin
            isEmployee: false,
            playerName: 'Citizen',
            playerData: null,

            // Shell
            navIndicator: { y: 0, h: 0 },
            now: Date.now(),
            deskTab: 'requests',
            guilloche: GUILLOCHE,
            gaugeTicks: GAUGE_TICKS,
            upcomingSectors: UPCOMING_SECTORS,
            reserve: 0,
            creditScore: 500,
            creditRating: 'Fair',
            loanLimit: 1500000,
            interestRate: 8,
            revisionBonus: 0,

            myLoans: [],
            requests: [],
            activeLoans: [],

            showApplyModal: false,
            applyAmount: null,
            applyError: '',
            paymentType: 'daily', // 'daily' or 'weekly'

            tenure: 7, // Default 7 periods (days for EMI, weeks for EWI)

            showCustomLoanModal: false,
            customLoanData: {
                amount: null,
                reason: '',
                contact: '',
                tenure: 1, // Default 1 week
                agreed: false
            },

            // Loan Modal State
            loanModalTab: 'calculator', // calculator | info

            showSuccessModal: false,

            showLoginModal: false,
            loginCode: '',

            repayAmount: {}, // Map loanId -> amount

            // Carousel state
            currentLoanIndex: 0,

            // Stations for business tab
            stations: [],
            selectedBusinessCategory: null, // null = business sectors, 'fuel' = fuel stations list
            selectedFuelRegion: 'all', // 'all', 'blaine', 'hills', 'city'
            activeGpsId: null, // Tracks active GPS waypoint station ID for visual feedback
            selectedStation: null, // Station currently opened in detail view

            // Invoice Modal
            showInvoiceModal: false,
            selectedLoan: {},
            invoiceAmount: null,

            history: [], // Transaction History
            creditLogs: [], // Credit Score History

            // Tax Logs
            taxLogs: [],
            searchCid: '',
            searchResult: null,
            ledgerFilter: '', // Filter input for tax logs

            // Government Payroll History (staff-only)
            payrollHistory: [],

            // Citizens tab: wealth-tax status filter + notices sent this session
            accountTaxFilter: 'all',
            taxFilters: [{ id: 'all', label: 'All' }, { id: 'agreed', label: 'Agreed' }, { id: 'pending', label: 'Not agreed' }, { id: 'exempt', label: 'Below threshold' }],
            noticeSent: {},

            // Mint register (staff-only admin money audit)
            mint: { loaded: false, range: '7d', entries: [], totals: { minted: 0, burned: 0, events: 0, byType: {} }, issuers: [], daily: [], largest: null, largeAmount: 0 },
            mintRecent: 0,
            mintFilter: { q: '', type: 'all', kind: 'all' },
            mintFresh: {},
            mintReceipt: null,
            mintRanges: [{ id: '24h', label: '24h' }, { id: '7d', label: '7 days' }, { id: '30d', label: '30 days' }, { id: 'all', label: 'All time' }],
            mintKinds: [{ id: 'all', label: 'All' }, { id: 'mint', label: 'Printed' }, { id: 'burn', label: 'Destroyed' }],
            mintTypes: [{ id: 'all', label: 'All' }, { id: 'cash', label: 'Cash' }, { id: 'bank', label: 'Bank' }, { id: 'crypto', label: 'Crypto' }, { id: 'reserve', label: 'Reserve' }],

            // Player Tracking
            trackedCitizenId: null,

            // Info & Terms page values - replaced by the live config.lua values
            // the client sends with openDashboard (these defaults mirror it)
            terms: {
                bankName: 'Central Reserve',
                creditTiers: [
                    { rating: 'Poor', min: 300, max: 499, rate: 12, limit: 500000 },
                    { rating: 'Fair', min: 500, max: 599, rate: 8, limit: 1500000 },
                    { rating: 'Good', min: 600, max: 699, rate: 5, limit: 3000000 },
                    { rating: 'Very Good', min: 700, max: 799, rate: 3, limit: 6000000 },
                    { rating: 'Excellent', min: 800, max: 850, rate: 2, limit: 10000000 }
                ],
                minLoan: 5000,
                dailyLoanLimit: 3,
                maxLimitAfterRevision: 15000000,
                revisionBonus: 5,
                wealthTaxEnabled: true,
                wealthBrackets: [
                    { min: 50000000, max: 100000000, rate: 5 },
                    { min: 100000000, max: 250000000, rate: 10 },
                    { min: 250000000, max: 1000000000, rate: 15 },
                    { min: 1000000000, max: null, rate: 30 }
                ],
                wealthIntervalDays: 7,
                fuelEnabled: true,
                mintEnabled: true
            },

            // Citizen Reports
            selectedCitizen: null,
            citizenModal: null,

            // Confirmation Modal (in-game styled - do NOT use window.confirm()
            // here, it renders as an ugly native browser dialog inside the
            // NUI frame instead of matching the rest of the UI)
            confirmationModal: {
                show: false,
                danger: false,
                title: '',
                message: '',
                onConfirm: null
            },

            economyStats: {
                reserve: 0,
                circulation: 0,
                taxRevenue: 0,
                loans: 0
            },

            // 24-hour change percentages
            economyChanges: {
                reserve: 0,
                circulation: 0,
                taxRevenue: 0,
                loans: 0
            },

            // Economy Charts Data
            economyCharts: {
                healthScore: 0,
                reserveRatio: 0,
                taxBreakdown: [],
                topContributors: [],
                fuelStats: null,
                stationStats: null,
                loanStats: null
            },

            // Economy tab auto-refresh timer
            economyRefreshInterval: null,

            // Player Accounts Tracking
            playerAccounts: [],
            accountSearch: '',
            currentPage: 1,
            pageSize: 20,
            totalPlayers: 0,
            totalPages: 1,

            // Wealth Tax Modal
            showWealthTaxModal: false,
            wealthTaxData: {
                bankBalance: 0,
                taxRate: 0,
                weeklyTax: 0,
                bracket: '',
                name: '',
                citizenid: '',
                issuedAt: 0,
                signed: false
            },
            isAccountsLoading: false,

            // Economy Enhancements
            inflationRate: 2.4,
            gdpData: [],
            isEconomyLoading: false
        }
    },
    computed: {
        filteredFuelStations() {
            if (!this.stations || this.stations.length === 0) return [];
            if (this.selectedFuelRegion === 'all') {
                return this.stations;
            }
            return this.stations.filter(s => this.getStationCategory(s) === this.selectedFuelRegion);
        },
        fuelRegionCounts() {
            const counts = { all: 0, blaine: 0, hills: 0, city: 0 };
            if (!this.stations) return counts;
            counts.all = this.stations.length;
            this.stations.forEach(s => {
                const cat = this.getStationCategory(s);
                if (counts[cat] !== undefined) {
                    counts[cat]++;
                }
            });
            return counts;
        },
        filteredTaxLogs() {
            if (!this.ledgerFilter || this.ledgerFilter.trim() === '') {
                return this.taxLogs;
            }
            const filter = this.ledgerFilter.toLowerCase().trim();
            return this.taxLogs.filter(log =>
                (log.name && log.name.toLowerCase().includes(filter)) ||
                (log.source && log.source.toLowerCase().includes(filter))
            );
        },
        uniqueContributors() {
            const contributors = {};
            this.taxLogs.forEach(log => {
                if (!log.citizenid) return;
                if (!contributors[log.citizenid]) {
                    contributors[log.citizenid] = {
                        citizenid: log.citizenid,
                        name: log.name || 'Unknown',
                        total: 0
                    };
                }
                contributors[log.citizenid].total += log.amount;
            });
            // Convert to array and sort by total (highest first)
            return Object.values(contributors).sort((a, b) => b.total - a.total);
        },
        filteredAccounts() {
            // Search and paging are server-side; the wealth-tax filter applies to this page
            if (this.accountTaxFilter === 'all') return this.playerAccounts;
            return this.playerAccounts.filter(p => this.taxStatus(p).key === this.accountTaxFilter);
        },
        taxCounts() {
            const c = { agreed: 0, pending: 0, exempt: 0 };
            for (const p of this.playerAccounts) c[this.taxStatus(p).key]++;
            return c;
        },
        pendingLoans() {
            if (!this.myLoans) return [];
            return this.myLoans.filter(l => l.status === 'pending');
        },
        // Custom loans are weekly loans with a reason (staff-approved)
        activeCustomLoans() {
            if (!this.myLoans) return [];
            return this.myLoans.filter(l => l.status === 'active' && l.payment_type === 'weekly' && l.reason);
        },
        // Regular loans are daily loans (auto-approved or without reason)
        regularActiveLoans() {
            if (!this.myLoans) return [];
            return this.myLoans.filter(l => l.status === 'active' && (!l.reason || l.payment_type !== 'weekly'));
        },

        // Loan Calculator - mirrors the server: the credit tier's weekly rate
        // (Config.CreditTiers, sent as interestRate) is charged each billing
        // cycle, scaled to the cycle length, on the remaining balance.
        // Estimate assumes equal installments, so interest is charged on
        // roughly half the principal on average across the tenure.
        dynamicInterestRate() {
            const cycleDays = { daily: 1, '3day': 3, weekly: 7 }[this.paymentType] || 1;
            const cycleRate = ((this.interestRate || 0) / 100) * (cycleDays / 7);
            const tenure = Math.max(1, this.tenure || 1);
            return parseFloat((cycleRate * (tenure + 1) / 2).toFixed(4));
        },
        calculatedInterest() {
            if (!this.applyAmount || this.applyAmount <= 0) return 0;
            return Math.floor(this.applyAmount * this.dynamicInterestRate);
        },
        totalRepayment() {
            return (this.applyAmount || 0) + this.calculatedInterest;
        },
        calculatedInstallment() {
            if (!this.tenure || this.tenure < 1) return this.totalRepayment;
            return Math.floor(this.totalRepayment / this.tenure);
        },
        paymentFrequencyLabel() {
            if (this.paymentType === 'weekly') return 'Week';
            if (this.paymentType === '3day') return '3 Days';
            return 'Day';
        },
        maxTenure() {
            // "Up to 28 days" limit
            if (this.paymentType === 'weekly') return 4; // 4 weeks = 28 days
            if (this.paymentType === '3day') return 9; // 9 * 3 = 27 days
            return 30; // Fallback
        },
        currentAvailableLimit() {
            return this.getAvailableLimit() || 0;
        },
        threeDayChange() {
            return this.getThreeDayChange();
        },

        // --- Shell ---
        tickerItems() {
            const e = this.economyStats, c = this.economyCharts, ls = c.loanStats || {};
            const infl = Number(this.inflationRate) || 0;
            return [
                { label: 'Reserve', value: '$' + fmtCompact(e.reserve) },
                { label: 'Money supply', value: '$' + fmtCompact(e.circulation) },
                { label: 'Inflation', value: infl.toFixed(2) + '%', cls: infl >= 5 ? 'neg' : 'pos' },
                { label: 'Vault backing', value: this.backing.label },
                { label: 'Tax · 7d', value: '$' + fmtCompact(e.taxRevenue) },
                { label: 'Loans outstanding', value: '$' + fmtCompact(e.loans) },
                { label: 'Active loans', value: String(ls.active || 0) },
                { label: 'Repayment rate', value: (ls.repaymentRate || 0) + '%', cls: 'pos' }
            ];
        },
        clockTime() {
            const d = new Date(this.now);
            return String(d.getHours()).padStart(2, '0') + ':' + String(d.getMinutes()).padStart(2, '0');
        },
        clockDate() {
            return new Date(this.now).toLocaleDateString('en-GB', { weekday: 'short', day: 'numeric', month: 'short' });
        },
        userInitials() {
            return this.initialsOf(this.playerData && this.playerData.name);
        },
        firstName() {
            const name = (this.playerData && this.playerData.name) || '';
            return name.split(' ')[0] || 'there';
        },
        greeting() {
            const h = new Date(this.now).getHours();
            return h < 12 ? 'morning' : h < 18 ? 'afternoon' : 'evening';
        },

        // --- Overview ---
        creditGauge() {
            const score = Math.max(300, Math.min(850, Number(this.creditScore) || 500));
            const pct = ((score - 300) / 550) * 100;
            return { pct: pct, deg: pct * 1.8, color: this.getCreditColor(score) };
        },
        nextCreditTier() {
            const tiers = (this.terms.creditTiers || []).slice().sort((a, b) => a.min - b.min);
            return tiers.find(t => t.min > (this.creditScore || 0)) || null;
        },
        creditUtilization() {
            if (!this.loanLimit) return 0;
            return Math.min(100, Math.round((this.getTotalActiveDebt() / this.loanLimit) * 100));
        },

        // --- Loans ---
        myActiveLoans() {
            return [
                ...this.activeCustomLoans.map(l => ({ ...l, kind: 'custom' })),
                ...this.regularActiveLoans.map(l => ({ ...l, kind: 'standard' }))
            ];
        },
        soonestLoan() {
            const loans = this.getActiveLoans();
            if (!loans.length) return null;
            return loans.reduce((a, b) => (b.next_payment_due < a.next_payment_due ? b : a));
        },

        // --- Marketplace ---
        marketStats() {
            const list = this.stations || [];
            const forSale = list.filter(s => s.for_sale);
            const prices = (forSale.length ? forSale : list).map(s => Number(s.sale_price || s.price) || 0).filter(Boolean);
            return {
                total: list.length || 26,
                forSale: forSale.length,
                cheapest: prices.length ? Math.min(...prices) : 0
            };
        },

        // --- Ledger ---
        // Reserve balance walked backwards through the most recent ledger entries
        reserveSeries() {
            const logs = (this.taxLogs || []).slice(0, 40);
            if (logs.length < 2) return { line: '' };
            let bal = Number(this.reserve) || 0;
            const series = [bal];
            for (const log of logs) {
                bal -= Number(log.amount) || 0;
                series.push(bal);
            }
            return buildSeries(series.reverse(), 600, 100, 12, 4);
        },
        ledgerFlows() {
            let inflow = 0, outflow = 0;
            for (const log of this.taxLogs || []) {
                const a = Number(log.amount) || 0;
                if (a >= 0) inflow += a; else outflow -= a;
            }
            return { inflow, outflow };
        },

        // --- Economy ---
        gdpSeries() {
            return buildSeries(this.gdpData, 600, 200, 24, 18);
        },
        gdpLabels() {
            const n = (this.gdpData || []).length;
            return Array.from({ length: n }, (_, i) => {
                const daysAgo = n - 1 - i;
                return daysAgo === 0 ? 'Today' : daysAgo === 1 ? 'Yesterday' : daysAgo + 'd ago';
            });
        },
        // Vault backing: reserve divided by all cash + bank money citizens hold.
        // 1x means every dollar in the city could be covered by the vault.
        backing() {
            const reserve = Number(this.economyStats.reserve) || 0;
            const supply = Number(this.economyStats.circulation) || 0;
            const r = supply > 0 ? reserve / supply : 0;
            const label = !supply ? '—' : (r >= 10 ? r.toFixed(0) : r >= 1 ? r.toFixed(1) : r.toFixed(2)) + '×';
            let status = 'Under-backed', color = '#f0616d';
            if (r >= 1) { status = 'Fully backed'; color = '#3ecf8e'; }
            else if (r >= 0.5) { status = 'Well backed'; color = '#e9b44c'; }
            else if (r >= 0.2) { status = 'Thinly backed'; color = '#f2a93b'; }
            return {
                ratio: r, label, status, color,
                fill: Math.max(2, Math.min(100, r * 100)),
                perHundred: fmtCompact(Math.round(r * 100))
            };
        },
        taxDonut() {
            const rows = (this.economyCharts.taxBreakdown || []).filter(r => r.amount > 0);
            const total = rows.reduce((a, r) => a + r.amount, 0);
            if (!total) return { segments: [], total: 0 };
            const top = rows.slice(0, 5);
            const rest = rows.slice(5).reduce((a, r) => a + r.amount, 0);
            if (rest > 0) top.push({ source: 'Other', amount: rest });
            let cursor = 0;
            const segments = top.map((r, i) => {
                const pct = (r.amount / total) * 100;
                const len = Math.max(0.1, pct - (top.length > 1 ? 0.8 : 0));
                const seg = {
                    label: String(r.source || 'Unknown').replace(/\s*[\(\[].*?[\)\]]/g, '').trim(),
                    pct: Math.round(pct),
                    color: CHART_COLORS[i % CHART_COLORS.length],
                    dash: len + ' ' + (100 - len),
                    offset: -cursor
                };
                cursor += pct;
                return seg;
            });
            return { segments, total };
        },
        contributorBars() {
            const list = (this.economyCharts.topContributors || []).slice(0, 5);
            const max = Math.max(1, ...list.map(c => c.total || 0));
            return list.map(c => ({ ...c, pct: Math.max(4, Math.round(((c.total || 0) / max) * 100)) }));
        },

        // --- Payroll ---
        payrollSummary() {
            let total = 0, last = 0;
            const people = new Set();
            for (const log of this.payrollHistory || []) {
                total += Math.abs(Number(log.amount) || 0);
                if (log.name) people.add(log.name);
                if (log.timestamp > last) last = log.timestamp;
            }
            return { total, people: people.size, last };
        },

        // --- Wealth tax notice ---
        wealthNoticeNo() {
            const d = new Date(this.wealthTaxData.issuedAt || Date.now());
            const cid = String(this.wealthTaxData.citizenid || '').replace(/[^A-Z0-9]/gi, '').toUpperCase().slice(-6) || '000000';
            return 'WT-' + d.getFullYear() + '-' + cid;
        },
        wealthNoticeDate() {
            return new Date(this.wealthTaxData.issuedAt || Date.now()).toLocaleDateString('en-US', { day: 'numeric', month: 'long', year: 'numeric' });
        },
        wealthBracketLabel() {
            const w = this.wealthTaxData.bankBalance;
            const b = (this.terms.wealthBrackets || []).find(x => w >= x.min && (!x.max || w < x.max));
            if (!b) return this.wealthTaxData.bracket || '—';
            return '$' + fmtCompact(b.min) + (b.max ? ' – $' + fmtCompact(b.max) : ' and above');
        },
        // Decorative barcode seeded from the notice number
        wealthBarcode() {
            const seed = this.wealthNoticeNo;
            const out = [];
            for (let i = 0; i < 42; i++) out.push(1 + ((seed.charCodeAt(i % seed.length) * (i + 7)) % 3));
            return out;
        },

        // --- Mint register ---
        mintRangeLabel() {
            const r = this.mintRanges.find(x => x.id === this.mint.range);
            return r ? r.label.toLowerCase() : '';
        },
        mintNet() {
            return (this.mint.totals.minted || 0) - (this.mint.totals.burned || 0);
        },
        mintShare() {
            const supply = Number(this.economyStats.circulation) || 0;
            return supply > 0 ? Math.max(0, this.mintNet) / supply * 100 : 0;
        },
        mintTypeSplit() {
            const colors = { cash: '#e9b44c', bank: '#5b9cf5', crypto: '#a78bfa', reserve: '#3ecf8e' };
            const byType = this.mint.totals.byType || {};
            const total = Object.values(byType).reduce((a, t) => a + (t.minted || 0), 0);
            if (!total) return [];
            return Object.keys(byType).filter(k => byType[k].minted > 0)
                .map(k => ({ key: k, label: this.mintTypeLabel(k), color: colors[k] || '#5f6b82', amount: byType[k].minted, pct: byType[k].minted / total * 100 }))
                .sort((a, b) => b.amount - a.amount);
        },
        mintBars() {
            const days = (this.mint.daily || []).slice(-14);
            const maxUp = Math.max(0, ...days.map(d => d.minted || 0));
            const maxDown = Math.max(0, ...days.map(d => d.burned || 0));
            const span = maxUp + maxDown;
            // baseline sits where the printed and destroyed scales meet
            const base = span ? Math.max(12, Math.min(100, maxUp / span * 100)) : 100;
            const n = days.length;
            return {
                base,
                cols: days.map((d, i) => ({
                    minted: d.minted || 0,
                    burned: d.burned || 0,
                    up: maxUp ? (d.minted || 0) / maxUp * 100 : 0,
                    down: maxDown ? (d.burned || 0) / maxDown * 100 : 0,
                    label: i === n - 1 ? 'Last 24 hours' : (n - 1 - i) + ' days ago',
                    short: i === n - 1 ? 'Today' : (n - 1 - i) + 'd'
                }))
            };
        },
        mintIssuers() {
            const list = this.mint.issuers || [];
            const max = Math.max(1, ...list.map(s => s.minted || 0));
            return list.map(s => ({ ...s, pct: Math.max(3, Math.round((s.minted || 0) / max * 100)) }));
        },
        filteredMint() {
            const f = this.mintFilter, q = f.q.trim().toLowerCase();
            return (this.mint.entries || []).filter(e =>
                (f.kind === 'all' || e.kind === f.kind) &&
                (f.type === 'all' || e.money_type === f.type) &&
                (!q || [e.issuer_name, e.issuer_cid, e.issuer_player, e.target_name, e.target_cid, e.raw_command]
                    .some(v => v && String(v).toLowerCase().includes(q))));
        }
    },
    watch: {
        paymentType() {
            // Auto-adjust tenure if it exceeds new max
            if (this.tenure > this.maxTenure) {
                this.tenure = this.maxTenure;
            }
            // Ensure minimum
            if (this.tenure < 1) this.tenure = 1;
        },
        view(v) {
            if (v !== 'economy') this.stopEconomyRefresh();
            this.updateNavIndicator();
            this.$nextTick(() => {
                if (this._resetSmoothScroll) this._resetSmoothScroll();
            });
        },
        isEmployee() {
            this.updateNavIndicator();
        },
        selectedBusinessCategory() {
            this.$nextTick(() => {
                if (this._resetSmoothScroll) this._resetSmoothScroll();
            });
        },
        selectedFuelRegion() {
            this.$nextTick(() => {
                if (this._resetSmoothScroll) this._resetSmoothScroll();
            });
        }
    },
    methods: {
        // Sidebar navigation - routes to the tab openers that fetch their data
        go(v) {
            switch (v) {
                case 'finance': return this.openFinanceTab();
                case 'economy': return this.openEconomyTab();
                case 'business': return this.openBusinessTab();
                case 'accounts': return this.openAccountsTab();
                case 'payroll': return this.openPayrollTab();
                case 'mint': return this.openMintTab();
                default: this.view = v;
            }
        },
        // Slides the gold highlight behind the active sidebar item
        updateNavIndicator() {
            this.$nextTick(() => {
                const el = document.querySelector('.nav .nav-item.active');
                if (!el) {
                    this.navIndicator = { y: this.navIndicator.y, h: 0 };
                    return;
                }
                this.navIndicator = { y: el.offsetTop, h: el.offsetHeight };
            });
        },
        initialsOf(name) {
            const parts = String(name || '').trim().split(/\s+/).filter(Boolean);
            if (!parts.length) return '?';
            return ((parts[0][0] || '') + (parts.length > 1 ? parts[parts.length - 1][0] : '')).toUpperCase();
        },
        cycleLabel(type) {
            return type === 'weekly' ? 'weekly billing' : type === '3day' ? 'billed every 3 days' : 'daily billing';
        },
        loanPaidPct(loan) {
            if (!loan || !loan.amount) return 0;
            return Math.max(0, Math.min(100, Math.round(((loan.amount - loan.remaining) / loan.amount) * 100)));
        },
        toUnix(date) {
            if (!date) return 0;
            if (typeof date === 'number') return date > 1e12 ? Math.floor(date / 1000) : date;
            const ms = new Date(date).getTime();
            return isNaN(ms) ? 0 : Math.floor(ms / 1000);
        },
        contributorTotal(citizenid) {
            const c = this.uniqueContributors.find(x => x.citizenid === citizenid);
            return c ? c.total : 0;
        },
        payrollDept(source) {
            const m = /\(([^)]+)\)/.exec(source || '');
            return m ? m[1] : (source || 'Payroll');
        },
        formatMoney(value) {
            return fmtCompact(value);
        },
        formatFullMoney(value) {
            if (value === undefined || value === null) return '0';
            let val = parseFloat(value);
            if (isNaN(val)) return '0';
            return new Intl.NumberFormat('en-US').format(Math.floor(val));
        },
        formatTaxDate(timestamp) {
            if (!timestamp) return 'N/A';
            const date = new Date(timestamp * 1000);
            const now = new Date();
            const diff = date - now;
            const days = Math.ceil(diff / (1000 * 60 * 60 * 24));

            const options = { month: 'short', day: 'numeric', hour: '2-digit', minute: '2-digit' };
            const formatted = date.toLocaleDateString('en-US', options);

            if (days <= 0) return 'Due Now!';
            if (days === 1) return 'Tomorrow';
            if (days <= 7) return `In ${days} days`;
            return formatted;
        },
        getCreditColor(score) {
            if (score >= 800) return '#a78bfa';
            if (score >= 700) return '#3ecf8e';
            if (score >= 600) return '#e9b44c';
            if (score >= 500) return '#f2a93b';
            return '#f0616d';
        },
        post(endpoint, data) {
            if (isBrowserMode) {
                console.log(`[BROWSER MOCK] POST /${endpoint}`, data);
                const mock = getBrowserMockData();
                const later = (fn) => setTimeout(fn, 350);
                if (endpoint === 'getStations') this.updateStations(mock.stations);
                else if (endpoint === 'getTaxLogs') this.updateTaxLogs(mock.taxLogs);
                else if (endpoint === 'getEconomyData') later(() => this.updateEconomyData(mock.economyData));
                else if (endpoint === 'getPayrollHistory') this.updatePayrollHistory(mock.payroll);
                else if (endpoint === 'getMintLog') later(() => this.updateMintLog(getMintMock((data && data.range) || '7d')));
                else if (endpoint === 'getPlayerAccounts') later(() => this.updatePlayerAccounts(mock.accounts));
                else if (endpoint === 'getTransactions') this.updateTransactions(mock.transactions);
                else if (endpoint === 'getCreditHistory') this.updateCreditHistory(mock.creditLogs);
                return Promise.resolve({});
            }
            fetch(`https://${GetParentResourceName()}/${endpoint}`, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json; charset=UTF-8',
                },
                body: JSON.stringify(data || {})
            }).then(resp => resp.json()).catch(err => { });
        },
        openBusinessTab() {
            this.view = 'business';
            this.selectedBusinessCategory = null; // Always show enterprise categories first
            this.selectedStation = null;
            this.post('getStations');
        },
        selectBusinessCategory(category) {
            this.selectedBusinessCategory = category;
            this.selectedStation = null;
            this.selectedFuelRegion = 'all';
        },
        backToBusinessCategories() {
            this.selectedBusinessCategory = null;
            this.selectedStation = null;
        },
        openFinanceTab() {
            this.view = 'finance';
            this.post('getTaxLogs');
        },

        openEconomyTab() {
            this.view = 'economy';
            this.isEconomyLoading = true;
            this.post('getEconomyData');

            // Auto-refresh every 30 seconds while the tab is open
            if (this.economyRefreshInterval) clearInterval(this.economyRefreshInterval);
            this.economyRefreshInterval = setInterval(() => {
                if (this.view === 'economy') {
                    this.post('getEconomyData');
                }
            }, 30000);
        },

        getThreeDayChange() {
            // If no data, return synthetic small positive change
            if (!this.taxLogs || this.taxLogs.length === 0) return 1.85;
            if (!this.reserve) return 0;

            let currentBalance = 0;
            // Parse current reserve safely
            if (typeof this.reserve === 'number') currentBalance = this.reserve;
            else {
                let valStr = String(this.reserve).toUpperCase().replace(/[^0-9.TBMK]/g, '');
                let mul = 1;
                if (String(this.reserve).includes('T')) mul = 1e12;
                else if (String(this.reserve).includes('B')) mul = 1e9;
                else if (String(this.reserve).includes('M')) mul = 1e6;
                currentBalance = parseFloat(valStr) * mul;
            }

            // Calculate balance 3 days ago
            let pastBalance = currentBalance;
            const periodSeconds = 3 * 24 * 60 * 60;
            const now = Date.now() / 1000;

            for (const log of this.taxLogs) {
                // If log is within last 3 days, reverse its effect
                if ((now - log.timestamp) <= periodSeconds) {
                    pastBalance -= (log.amount || 0);
                }
            }

            if (pastBalance === 0) return 100; // Prevent divide by zero

            return ((currentBalance - pastBalance) / Math.abs(pastBalance)) * 100;
        },
        openAccountsTab() {
            this.view = 'accounts';
            this.playerAccounts = [];
            this.accountSearch = '';
            this.currentPage = 1;
            this.fetchAccounts();
        },
        openPayrollTab() {
            this.view = 'payroll';
            this.post('getPayrollHistory');
        },
        updatePayrollHistory(data) {
            this.payrollHistory = data;
        },
        openMintTab() {
            this.view = 'mint';
            this.post('getMintLog', { range: this.mint.range });
        },
        setMintRange(range) {
            if (this.mint.range === range) return;
            this.mint.range = range;
            this.post('getMintLog', { range });
        },
        updateMintLog(data) {
            if (!data) return;
            this.mint = {
                loaded: true,
                range: data.range || this.mint.range,
                entries: data.entries || [],
                totals: Object.assign({ minted: 0, burned: 0, events: 0, byType: {} }, data.totals || {}),
                issuers: data.issuers || [],
                daily: data.daily || [],
                largest: data.largest || null,
                largeAmount: data.largeAmount || 0,
                commands: data.commands || []
            };
        },
        // Live entry pushed by the server while this tab is open
        onMintEntry(e) {
            if (!e || !e.id) return;
            this.mintRecent += 1;
            if (!this.mint.loaded || this.mint.entries.some(x => x.id === e.id)) return;
            this.mint.entries.unshift(e);
            const t = this.mint.totals, key = e.kind === 'mint' ? 'minted' : 'burned';
            t[key] = (t[key] || 0) + e.amount;
            t.events = (t.events || 0) + 1;
            const bt = t.byType[e.money_type] || (t.byType[e.money_type] = { minted: 0, burned: 0 });
            bt[key] += e.amount;
            const today = this.mint.daily[this.mint.daily.length - 1];
            if (today) today[key] = (today[key] || 0) + e.amount;
            this.mintFresh = { ...this.mintFresh, [e.id]: true };
            setTimeout(() => { const f = { ...this.mintFresh }; delete f[e.id]; this.mintFresh = f; }, 2600);
        },
        openMintReceipt(e) {
            this.mintReceipt = e;
        },
        mintVia(e) {
            if (e.channel === 'flagged') return 'No command · ' + (e.reason || 'flagged reason');
            if (e.channel === 'export') return 'via ' + (e.command || 'admin menu');
            return (e.raw_command ? '/' + e.raw_command : '/' + (e.command || '?')) + (e.channel === 'console' ? ' · console' : '');
        },
        mintTypeLabel(t) {
            return ({ cash: 'Cash', bank: 'Bank', crypto: 'Crypto', reserve: 'Reserve' })[t] || (t || '?');
        },
        mintTypeIcon(t) {
            return ({ cash: 'fas fa-money-bill-wave', bank: 'fas fa-credit-card', crypto: 'fab fa-bitcoin', reserve: 'fas fa-vault' })[t] || 'fas fa-coins';
        },
        mintWhen(ts) {
            const d = new Date((Number(ts) || 0) * 1000);
            return d.toLocaleDateString('en-US', { month: 'short', day: 'numeric' }) + ', ' +
                d.toLocaleTimeString('en-US', { hour: 'numeric', minute: '2-digit' });
        },
        timeAgo(ts) {
            const s = Math.max(0, Math.floor(this.now / 1000) - (Number(ts) || 0));
            if (s < 60) return 'just now';
            if (s < 3600) return Math.floor(s / 60) + 'm ago';
            if (s < 86400) return Math.floor(s / 3600) + 'h ago';
            return Math.floor(s / 86400) + 'd ago';
        },
        fetchAccounts() {
            this.isAccountsLoading = true;
            this.post('getPlayerAccounts', {
                page: this.currentPage,
                limit: this.pageSize,
                search: this.accountSearch
            });
        },
        updatePlayerAccounts(response) {
            this.isAccountsLoading = false;
            // Handle both legacy array and new object format
            if (Array.isArray(response)) {
                this.playerAccounts = response;
                this.totalPlayers = response.length;
                this.totalPages = 1;
            } else {
                this.playerAccounts = response.players || [];
                this.totalPlayers = response.total || 0;
                this.currentPage = response.page || 1;
                this.totalPages = response.totalPages || 1;
            }
        },
        changePage(delta) {
            const newPage = this.currentPage + delta;
            if (newPage >= 1 && newPage <= this.totalPages) {
                this.currentPage = newPage;
                this.fetchAccounts();
            }
        },
        debouncedSearch(event) {
            // Simple debounce replacement or call searchAccounts
            this.accountSearch = event.target.value;
            this.currentPage = 1;
            // Clear existing timeout if implementing debounce, otherwise just fetch
            if (this.searchTimeout) clearTimeout(this.searchTimeout);
            this.searchTimeout = setTimeout(() => {
                this.fetchAccounts();
            }, 500);
        },

        getCreditClass(score) {
            if (score >= 700) return 'credit-good';
            if (score >= 500) return 'credit-fair';
            return 'credit-poor';
        },
        showWealthTaxPopup(data) {
            if (data.terms) this.terms = data.terms;
            this.wealthTaxData = {
                bankBalance: data.bankBalance || 0,
                taxRate: data.taxRate || 0,
                weeklyTax: data.weeklyTax || 0,
                bracket: data.bracket || '',
                name: data.name || '',
                citizenid: data.citizenid || '',
                issuedAt: Date.now(),
                signed: false
            };
            this.showWealthTaxModal = true;
        },
        // Signature writes itself in and the stamp lands, then the notice closes
        acceptWealthTax() {
            if (this.wealthTaxData.signed) return;
            this.wealthTaxData.signed = true;
            this.post('acceptWealthTax');
            setTimeout(() => { this.showWealthTaxModal = false; }, 1700);
        },
        sendTaxNotice(citizenid) {
            this.post('sendTaxNotice', { citizenid: citizenid });
            this.noticeSent = { ...this.noticeSent, [citizenid]: true };
        },
        // agreed: consented and collected on schedule | pending: over the
        // threshold but not agreed yet | exempt: below the lowest bracket
        taxStatus(player) {
            const threshold = (this.terms.wealthBrackets[0] || {}).min || 0;
            const wealth = this.getTotalWealth(player);
            if (player.hasConsented) {
                const due = player.nextTaxDate ? this.formatTaxDate(player.nextTaxDate) : '';
                return {
                    key: 'agreed', label: 'Agreed', cls: 'chip--pos', icon: 'fas fa-check',
                    sub: due === 'Due Now!' ? 'Collection due now' : due ? 'Next collection ' + due.charAt(0).toLowerCase() + due.slice(1) : 'On schedule'
                };
            }
            if (wealth >= threshold) {
                return {
                    key: 'pending', label: 'Not agreed', cls: 'chip--warn', icon: 'fas fa-hourglass-half',
                    sub: this.noticeSent[player.citizenid] ? 'Notice sent' : 'Over the threshold'
                };
            }
            return {
                key: 'exempt', label: 'Exempt', cls: 'chip--plain', icon: 'fas fa-minus',
                sub: '$' + this.formatMoney(threshold - wealth) + ' below threshold'
            };
        },


        getTotalWealth(player) {
            if (!player) return 0;
            // STRICTLY EXCLUDE CRYPTO: Bank + Savings only
            let total = (player.bankBalance || 0);

            // Add other accounts if they exist (savings, etc.)
            if (player.otherAccounts && Array.isArray(player.otherAccounts)) {
                player.otherAccounts.forEach(acc => {
                    total += (acc.balance || 0);
                });
            }

            return total;
        },



        updateStations(data) {
            this.stations = data || [];
        },
        getStationCategory(station) {
            if (station && station.category) return station.category;
            const id = Number((station && (station.station_id || station.id)) || 1);
            if (id >= 1 && id <= 11) return 'blaine';
            if (id >= 12 && id <= 15) return 'hills';
            if (id >= 16 && id <= 26) return 'city';
            return 'blaine';
        },
        getStationCategoryName(station) {
            if (station && station.category_name) return station.category_name;
            const cat = this.getStationCategory(station);
            if (cat === 'blaine') return 'Blaine County & Countryside';
            if (cat === 'hills') return 'Western Coast & Hills';
            if (cat === 'city') return 'Los Santos City Central & South';
            return 'San Andreas Petroleum';
        },
        getCategoryIcon(cat) {
            if (cat === 'blaine') return 'fas fa-mountain-sun';
            if (cat === 'hills') return 'fas fa-water';
            if (cat === 'city') return 'fas fa-city';
            return 'fas fa-gas-pump';
        },
        getStationImage(station) {
            if (station && station.image) return station.image;
            const id = Number((station && (station.station_id || station.id)) || 1);
            if (id >= 1 && id <= 26) return `img/stations/station_${id}.webp`;
            return null;
        },
        openStationDetails(station) {
            if (!station) return;
            this.selectedStation = station;
            this.$nextTick(() => {
                const container = document.getElementById('rbiMainContent');
                if (container) {
                    container.scrollTop = 0;
                }
            });
        },
        closeStationDetails() {
            this.selectedStation = null;
        },
        getStationSpec(id) {
            const stationId = Number(id) || 1;
            return STATION_SPECS[stationId] || {
                tier: 3,
                pumps: 4,
                tankCapacity: 50000,
                maxTankLevel: 3,
                maxPriceLevel: 3,
                maxTruckLevel: 2,
                baseVolume: 15000,
                margin: 20.0,
                taxRate: 0.0100
            };
        },
        getStationTier(station) {
            if (!station) return 3;
            if (station.tier) return Number(station.tier);
            const id = Number(station.station_id || station.id || 1);
            const spec = this.getStationSpec(id);
            return spec.tier;
        },
        getStationTierBadge(tier) {
            const t = Number(tier) || 3;
            switch (t) {
                case 1:
                    return { label: 'Tier 1 Metro Flagship', color: '#fbbf24', bg: 'rgba(251, 191, 36, 0.15)', border: 'rgba(251, 191, 36, 0.4)' };
                case 2:
                    return { label: 'Tier 2 Regional Hub', color: '#60a5fa', bg: 'rgba(96, 165, 250, 0.15)', border: 'rgba(96, 165, 250, 0.4)' };
                case 3:
                    return { label: 'Tier 3 Commercial Station', color: '#34d399', bg: 'rgba(52, 211, 153, 0.15)', border: 'rgba(52, 211, 153, 0.4)' };
                case 4:
                    return { label: 'Tier 4 Highway Outpost', color: '#f97316', bg: 'rgba(249, 115, 22, 0.15)', border: 'rgba(249, 115, 22, 0.4)' };
                case 5:
                    return { label: 'Tier 5 Rural Station', color: '#a78bfa', bg: 'rgba(167, 139, 250, 0.15)', border: 'rgba(167, 139, 250, 0.4)' };
                default:
                    return { label: `Tier ${t} Station`, color: '#94a3b8', bg: 'rgba(148, 163, 184, 0.15)', border: 'rgba(148, 163, 184, 0.3)' };
            }
        },
        getStationValuationBreakdown(station) {
            const val = Number(station.sale_price || station.price || 5000000);
            return [
                { name: 'Land & zoning', pct: 35, color: '#fbbf24' },
                { name: 'Pumps & hardware', pct: 25, color: '#38bdf8' },
                { name: 'Storage tanks', pct: 20, color: '#34d399' },
                { name: 'Location & traffic', pct: 20, color: '#a78bfa' }
            ].map(f => ({ ...f, amount: Math.round(val * f.pct / 100) }));
        },
        getStationEarnings(station) {
            const id = Number(station.station_id || station.id || 1);
            const spec = this.getStationSpec(id);
            const val = Number(station.sale_price || station.price || 5000000);
            
            const avgLiterPrice = 2.10;
            const dailyRevenue = Math.round(spec.baseVolume * avgLiterPrice);
            const dailyProfit = Math.round(dailyRevenue * (spec.margin / 100));
            const weeklyTax = Math.round(val * spec.taxRate);

            return {
                dailyVolume: spec.baseVolume,
                dailyRevenue: dailyRevenue,
                dailyProfit: dailyProfit,
                margin: spec.margin,
                weeklyTax: weeklyTax
            };
        },
        getStationUpgrades(station) {
            const spec = this.getStationSpec(station.station_id || station.id);
            return [
                { title: 'Pumps', value: `${spec.pumps} dispensers`, icon: 'fas fa-gas-pump' },
                { title: 'Tank capacity', value: `${spec.tankCapacity.toLocaleString('en-US')} L`, icon: 'fas fa-database' },
                { title: 'Price surcharge', value: `Level ${spec.maxPriceLevel} of 4`, icon: 'fas fa-sliders' },
                { title: 'Tanker fleet', value: `Class ${spec.maxTruckLevel} of 3`, icon: 'fas fa-truck-droplet' }
            ];
        },
        applyForStationLoan(station) {
            const price = Number(station.sale_price || station.price || 5000000);
            this.view = 'loans';
            this.selectedStation = null;
            this.openNewLoanModal();
            const available = this.getAvailableLimit();
            this.applyAmount = Math.min(price, Math.max(available, 100000));
        },
        updateTransactions(data) {
            this.history = data;
        },
        updateCreditHistory(data) {
            this.creditLogs = data;
        },
        updateTaxLogs(data) {
            this.taxLogs = data;
        },
        updatePlayerTaxData(data) {
            this.searchResult = data;
        },
        updateEconomyData(data) {
            this.isEconomyLoading = false; // Stop loading immediately when data arrives
            if (data) {
                // Update properties individually for Vue reactivity
                // Handle both field naming conventions
                if (data.reserve !== undefined) {
                    this.economyStats.reserve = data.reserve;
                    this.reserve = data.reserve; // Fix for Finance Tab UI binding
                }
                if (data.circulation !== undefined) {
                    this.economyStats.circulation = data.circulation;
                } else if (data.moneyInCirculation !== undefined) {
                    this.economyStats.circulation = data.moneyInCirculation;
                }
                if (data.taxRevenue !== undefined) this.economyStats.taxRevenue = data.taxRevenue;
                if (data.loans !== undefined) {
                    this.economyStats.loans = data.loans;
                } else if (data.outstandingLoans !== undefined) {
                    this.economyStats.loans = data.outstandingLoans;
                }

                // Inflation Rate (Real Data)
                if (data.inflation !== undefined) this.inflationRate = data.inflation;
                else if (data.inflationRate !== undefined) this.inflationRate = data.inflationRate;

                // Store chart data if available - ONLY update if data has the field AND it has values
                if (data.healthScore !== undefined) this.economyCharts.healthScore = data.healthScore;
                if (data.reserveRatio !== undefined) this.economyCharts.reserveRatio = data.reserveRatio;
                if (data.taxBreakdown && data.taxBreakdown.length > 0) this.economyCharts.taxBreakdown = data.taxBreakdown;
                if (data.topContributors && data.topContributors.length > 0) this.economyCharts.topContributors = data.topContributors;
                if (data.fuelStats) this.economyCharts.fuelStats = data.fuelStats;
                if (data.stationStats) this.economyCharts.stationStats = data.stationStats;
                if (data.loanStats) this.economyCharts.loanStats = data.loanStats;

                // Real GDP History Data
                if (data.gdpHistory && Array.isArray(data.gdpHistory) && data.gdpHistory.length > 0) {
                    // Expecting array of 7 numbers (Oldest -> Newest)
                    this.gdpData = data.gdpHistory;
                }

                // Calculate circulation change if we have previous value stored
                if (this.economyStats.circulation > 0 && this._previousCirculation && this._previousCirculation > 0) {
                    const change = ((this.economyStats.circulation - this._previousCirculation) / this._previousCirculation) * 100;
                    this.economyChanges.circulation = change;
                }
                // Store current as previous for next comparison
                if (this.economyStats.circulation > 0) {
                    this._previousCirculation = this.economyStats.circulation;
                }

                // Store 24-hour change percentages if server provides them
                if (data.changes) {
                    if (data.changes.reserve !== undefined) this.economyChanges.reserve = data.changes.reserve;
                    if (data.changes.circulation !== undefined) this.economyChanges.circulation = data.changes.circulation;
                    if (data.changes.taxRevenue !== undefined) this.economyChanges.taxRevenue = data.changes.taxRevenue;
                    if (data.changes.loans !== undefined) this.economyChanges.loans = data.changes.loans;
                }
            }
        },
        searchTaxpayer() {
            if (!this.searchCid) return;
            this.post('getPlayerTaxData', { cid: this.searchCid });
        },
        openCitizenModal(citizen) {
            this.citizenModal = citizen;
        },
        closeCitizenModal() {
            this.citizenModal = null;
        },
        trackPlayer(citizenid) {
            this.post('trackPlayer', { citizenid: citizenid });
        },
        markLocation(id) {
            const stationId = Number(id);
            this.activeGpsId = stationId;
            this.post('markLocation', { id: stationId });
            setTimeout(() => {
                if (this.activeGpsId === stationId) {
                    this.activeGpsId = null;
                }
            }, 3000);
        },
        close() {
            if (this.isClosing) return;
            this.isClosing = true;
            this.isVisible = false;
            this.showInvoiceModal = false;
            this.showApplyModal = false;
            this.showCustomLoanModal = false;
            this.showLoginModal = false;
            this.showSuccessModal = false;
            this.stopEconomyRefresh(); // Stop live updates when closing
            if (this._clock) {
                clearInterval(this._clock);
                this._clock = null;
            }
            this.citizenModal = null;
            this.closeConfirmation();

            // Allow smooth scale-out / fade-out exit animation (180ms) to complete before releasing NUI focus
            setTimeout(() => {
                this.post('close');
                this.isClosing = false;
            }, 180);
        },
        stopEconomyRefresh() {
            if (this.economyRefreshInterval) {
                clearInterval(this.economyRefreshInterval);
                this.economyRefreshInterval = null;
            }
        },
        openNewLoanModal() {
            this.showApplyModal = true;
            this.applyAmount = null;
            this.paymentType = '3day';
            this.tenure = 1;
            this.applyError = '';
        },
        submitApplication() {
            const availableLimit = this.getAvailableLimit();

            if (!this.applyAmount || this.applyAmount <= 0) {
                this.applyError = 'Please enter a valid amount';
                return;
            }
            if (this.applyAmount < 5000) {
                this.applyError = 'Minimum loan amount is $5,000';
                return;
            }
            if (this.applyAmount > availableLimit) {
                this.applyError = 'Amount exceeds available limit of $' + availableLimit.toLocaleString();
                return;
            }
            if (!this.tenure || this.tenure < 1) {
                this.applyError = 'Please enter a valid tenure';
                return;
            }

            this.applyError = '';
            this.post('applyLoan', {
                amount: this.applyAmount,
                paymentType: this.paymentType,
                tenure: this.tenure
            });
            this.showApplyModal = false;
            this.applyAmount = null;
            this.paymentType = '3day';
            this.tenure = 1;
        },
        submitCustomApplication() {
            if (!this.customLoanData.amount || this.customLoanData.amount <= 0) {
                // You might trigger a toast here, or bind an error message in the modal
                return;
            }
            if (!this.customLoanData.reason) {
                return;
            }
            if (!this.customLoanData.agreed) {
                return;
            }

            this.post('RequestCustomLoan', {
                amount: this.customLoanData.amount,
                reason: this.customLoanData.reason,
                contact: this.customLoanData.contact
            });

            this.showCustomLoanModal = false;
            this.showSuccessModal = true; // Show Success Feedback

            // Reset Data
            this.customLoanData = {
                amount: null,
                reason: '',
                contact: '',
                agreed: false
            };
        },
        submitLogin() {
            if (!this.loginCode) return;

            this.post('attemptLogin', {
                code: this.loginCode
            });
            this.showLoginModal = false;
            this.loginCode = '';
        },
        logout() {
            this.post('logout');
            // Optimistic update
            // this.isEmployee = false; // Now a computed property
            this.view = 'home';
        },
        repayLoan(id) {
            // Find loan and open invoice modal
            const loan = this.myLoans.find(l => l.id === id);
            if (loan) {
                this.openInvoiceModal(loan);
            }
        },
        openInvoiceModal(loan) {
            this.selectedLoan = loan;

            // Calculate Next Bill Amount for Display
            const interestRate = (loan.interest_rate || 8) / 100;
            this.selectedLoan.nextBillAmount = Math.floor(loan.remaining * interestRate);

            // Set default amount to Next Bill
            // Set default amount to Next Bill
            this.invoiceAmount = this.selectedLoan.nextBillAmount;

            // Fetch History
            this.history = []; // Reset
            this.post('getTransactions', { loanId: loan.id });

            this.showInvoiceModal = true;
        },
        submitInvoicePayment() {
            if (!this.invoiceAmount || this.invoiceAmount <= 0) return;

            // Prevent paying more than remaining
            if (this.invoiceAmount > this.selectedLoan.remaining) {
                this.invoiceAmount = this.selectedLoan.remaining;
            }

            this.post('repayLoan', {
                loanId: this.selectedLoan.id,
                amount: this.invoiceAmount
            });

            this.showInvoiceModal = false;
            this.invoiceAmount = null;
        },
        manageLoan(id, action) {
            this.post('manageLoan', {
                id: id,
                action: action
            });
        },
        staffAction(id, action) {
            let title = 'Confirm Action';
            let message = 'Are you sure you want to perform this action?';

            switch (action) {
                case 'remind':
                    title = 'Send payment reminder';
                    message = 'The borrower gets an in-game reminder that a payment is due.';
                    break;
                case 'seize':
                    title = 'Seize this loan?';
                    message = 'The loan is marked as defaulted and the borrower loses 200 credit score points. This cannot be undone.';
                    break;
                case 'restrict_garage':
                    title = 'Restrict Garage Access';
                    message = 'Confirm preventing this citizen from accessing their garage/warehouse?';
                    break;
                case 'forgive':
                    title = 'Forgive this loan?';
                    message = 'The remaining balance is written off and the reserve does not get it back.';
                    break;
            }

            this.confirmationModal = {
                show: true,
                danger: action === 'seize' || action === 'forgive',
                title: title,
                message: message,
                onConfirm: () => this.post('staffAction', { id: id, action: action })
            };
        },
        confirmAction() {
            if (typeof this.confirmationModal.onConfirm === 'function') {
                this.confirmationModal.onConfirm();
            }
            this.closeConfirmation();
        },
        closeConfirmation() {
            this.confirmationModal = {
                show: false,
                danger: false,
                title: '',
                message: '',
                onConfirm: null
            };
        },
        // EMI Calculation Methods
        // formatMoney moved to top methods to avoid duplication
        formatDate(timestamp) {
            if (!timestamp) return 'N/A';
            return new Date(timestamp * 1000).toLocaleDateString(undefined, {
                year: 'numeric', month: 'short', day: 'numeric'
            });
        },
        formatDateTime(timestamp) {
            if (!timestamp) return 'N/A';
            return new Date(timestamp * 1000).toLocaleString(undefined, {
                month: 'short',
                day: 'numeric',
                year: 'numeric',
                hour: 'numeric',
                minute: '2-digit',
                hour12: true
            });
        },
        isOverdue(timestamp) {
            return Date.now() / 1000 > timestamp;
        },
        getGaugeDashOffset() {
            // Arc length for radius 40 semi-circle is approx 126
            const maxDash = 126;
            const minScore = 300;
            const maxScore = 850;
            const totalRange = maxScore - minScore;

            // Clamp score
            let score = Math.max(minScore, Math.min(maxScore, this.creditScore));

            // Calculate percentage
            let percentage = (score - minScore) / totalRange;

            // Offset: Full (0) -> Empty (126)
            return maxDash * (1 - percentage);
        },
        getCountdown(timestamp) {
            if (!timestamp) return 'N/A';
            const now = Date.now() / 1000;
            const diff = timestamp - now;

            if (diff < 0) {
                const daysOver = Math.floor(Math.abs(diff) / 86400);
                return daysOver > 0 ? `OVERDUE ${daysOver}d` : 'OVERDUE';
            }

            if (diff < 3600) {
                const mins = Math.ceil(diff / 60);
                return `${mins}m Left`;
            }

            if (diff < 86400) {
                const hours = Math.ceil(diff / 3600);
                return `${hours}h Left`;
            }

            const days = Math.ceil(diff / 86400);
            return `${days} Days Left`;
        },
        getCountdownClass(timestamp) {
            if (!timestamp) return '';
            const now = Date.now() / 1000;
            const diff = timestamp - now;

            if (diff < 0) return 'text-danger'; // Overdue
            if (diff < 86400) return 'text-warning'; // Less than 1 day
            return 'text-success'; // Safe
        },
        getAvailableLimit() {
            // Deduct active loan amounts from total limit
            let usedAmount = 0;
            if (this.myLoans) {
                this.myLoans.forEach(loan => {
                    if (loan.status === 'active' || loan.status === 'pending') {
                        usedAmount += loan.remaining || loan.amount;
                    }
                });
            }
            return Math.max(0, this.loanLimit - usedAmount);
        },
        getTotalActiveDebt() {
            let usedAmount = 0;
            if (this.myLoans) {
                this.myLoans.forEach(loan => {
                    if (loan.status === 'active' || loan.status === 'pending') {
                        usedAmount += loan.remaining || loan.amount;
                    }
                });
            }
            return usedAmount;
        },
        // Carousel Methods
        getActiveLoans() {
            if (!this.myLoans) return [];
            return this.myLoans.filter(l => l.status === 'active');
        },
        prevLoan() {
            const loans = this.getActiveLoans();
            if (loans.length <= 1) return;
            this.currentLoanIndex = (this.currentLoanIndex - 1 + loans.length) % loans.length;
        },
        nextLoan() {
            const loans = this.getActiveLoans();
            if (loans.length <= 1) return;
            this.currentLoanIndex = (this.currentLoanIndex + 1) % loans.length;
        },
        getCurrentLoanProgress() {
            const loans = this.getActiveLoans();
            if (loans.length === 0) {
                return {
                    percent: 0,
                    offset: 251,
                    remaining: 0,
                    id: 0,
                    nextPayment: null,
                    paymentType: 'daily',
                    nextBillAmount: 0
                };
            }

            // Ensure index is valid
            if (this.currentLoanIndex >= loans.length) {
                this.currentLoanIndex = 0;
            }

            const loan = loans[this.currentLoanIndex];
            const paid = loan.amount - loan.remaining;
            const percent = loan.amount > 0 ? (paid / loan.amount) : 0;
            const circumference = 251;
            const offset = circumference * (1 - percent);

            // Calculate next bill amount (interest based on remaining)
            const interestRate = (loan.interest_rate || 8) / 100;
            const nextBillAmount = Math.floor(loan.remaining * interestRate);

            return {
                percent: Math.round(percent * 100),
                offset: offset,
                remaining: loan.remaining,
                id: loan.id,
                nextPayment: loan.next_payment_due,
                paymentType: loan.payment_type || 'daily',
                nextBillAmount: nextBillAmount
            };
        },

        // --- NEW ADMIN METHODS ---

        // 1. Reset Economy
        confirmResetEconomy() {
            this.confirmationModal = {
                show: true,
                danger: true,
                title: 'Reset economy history?',
                message: 'All GDP snapshots are deleted and the economy graphs restart from now. This cannot be undone.',
                onConfirm: () => this.resetEconomy()
            };
        },
        resetEconomy() {
            this.post('resetEconomy');
        },

        // 2. Delete Single Log
        confirmDeleteLog(id) {
            this.confirmationModal = {
                show: true,
                danger: true,
                title: 'Delete this ledger entry?',
                message: 'The entry is removed from the public ledger. Reserve balances are not changed.',
                onConfirm: () => this.deleteLog(id)
            };
        },
        deleteLog(id) {
            this.post('deleteTaxLog', { id: id });
        },

        // 3. Clear All Logs
        confirmClearAllLogs() {
            this.confirmationModal = {
                show: true,
                danger: true,
                title: 'Clear the whole ledger?',
                message: 'Every transaction record is permanently deleted. Reserve balances are not changed.',
                onConfirm: () => this.clearAllLogs()
            };
        },
        clearAllLogs() {
            this.post('clearAllTaxLogs');
        },

        openDashboard(data) {
            this.isClosing = false;
            this.isVisible = true;
            this.now = Date.now();
            if (!this._clock) this._clock = setInterval(() => { this.now = Date.now(); }, 15000);
            this.searchResult = null;
            this.searchCid = '';
            this.applyDashboardData(data);

            this.view = 'home'; // Default view

            // Staff also have their own personal credit score / loan history
            // as a citizen, not just admin access - fetch it regardless of
            // isEmployee so their home tab isn't missing it.
            this.post('getCreditHistory');

            this.$nextTick(() => {
                if (this._resetSmoothScroll) this._resetSmoothScroll();
            });
            this.updateNavIndicator();
            // Webfonts can shift item heights on first open
            if (document.fonts && document.fonts.ready) document.fonts.ready.then(() => this.updateNavIndicator());
        },

        // Fresh data after an action (repay, approve, login...) - keeps the
        // current tab and scroll position instead of jumping back to Home
        refreshDashboard(data) {
            if (!this.isVisible) return;
            this.applyDashboardData(data);
            if (!this.isEmployee && ['admin', 'accounts', 'payroll', 'mint'].includes(this.view)) {
                this.view = 'home';
            }
            if (this.view === 'finance') this.post('getTaxLogs');
            if (this.view === 'home') this.post('getCreditHistory');
        },

        applyDashboardData(data) {
            if (data.terms) this.terms = data.terms;
            this.isEmployee = data.isEmployee;
            this.playerData = data.playerData;
            this.mintRecent = data.mintRecent || 0;
            this.creditScore = data.creditScore || 500;
            this.creditRating = data.creditRating || 'Fair';
            this.loanLimit = data.loanLimit || 1500000;
            this.interestRate = data.interestRate || 8;
            this.revisionBonus = data.revisionBonus || 0;
            this.myLoans = data.myLoans || [];
            this.requests = data.requests || [];
            this.activeLoans = data.activeLoans || [];
            this.creditLogs = data.creditLogs || [];
            this.taxLogs = data.taxLogs || [];
            this.reserve = data.reserve || (data.economyData && data.economyData.reserve) || 0;
            if (data.stations) {
                this.stations = data.stations;
            }

            // Precompute next bill amount for the staff active-loans monitoring table
            this.activeLoans.forEach(loan => {
                const interestRate = (loan.interest_rate || 8) / 100;
                loan.nextBillAmount = Math.floor(loan.remaining * interestRate);
            });

            this.updateEconomyData(data.economyData);
        },
        initSmoothScroll() {
            // Time-based (frame-rate independent) smooth scroll engine.
            // A single managed rAF loop eases currentScroll toward targetScroll.
            let targetScroll = 0;
            let currentScroll = 0;
            let bounceY = 0;
            let bounceVelocity = 0; // px per second
            let rafId = 0;
            let lastTime = 0;
            let scrollingClassOn = false;

            const easeSpeed = 12;       // higher = snappier glide (per second)
            const wheelMultiplier = 0.9; // px travelled per wheel delta unit
            const springK = 170;        // bounce spring stiffness
            const springDamping = 24;   // bounce spring damping
            const maxBounce = 22;       // max rubber-band offset in px

            // Gesture & Drag Swipe State
            let isDragging = false;
            let hasMoved = false;
            let dragStartY = 0;
            let dragStartX = 0;
            let dragStartScrollTop = 0;
            let lastMoveY = 0;
            let lastMoveTime = 0;
            let dragVelocity = 0; // px per 60fps frame

            const getContainer = () => document.getElementById('rbiMainContent');
            const getInner = () => document.getElementById('rbiScrollInner');
            const getMaxScroll = (c) => Math.max(0, c.scrollHeight - c.clientHeight);
            const clamp = (v, min, max) => Math.max(min, Math.min(max, v));

            // Disable hover effects while content moves under the cursor (avoids repaint storms)
            const setScrollingClass = (on) => {
                if (scrollingClassOn === on) return;
                scrollingClassOn = on;
                const container = getContainer();
                if (container) container.classList.toggle('is-scrolling', on);
            };

            const applyBounce = () => {
                const inner = getInner();
                if (!inner) return;
                if (Math.abs(bounceY) > 0.05) {
                    inner.style.transform = `translate3d(0, ${bounceY.toFixed(2)}px, 0)`;
                } else if (inner.style.transform !== '') {
                    inner.style.transform = '';
                }
            };

            const stopLoop = () => {
                if (rafId) cancelAnimationFrame(rafId);
                rafId = 0;
                setScrollingClass(false);
            };

            const step = (now) => {
                rafId = 0;
                const container = getContainer();
                if (!container) {
                    setScrollingClass(false);
                    return;
                }

                const dt = Math.min(0.05, Math.max(0.001, (now - lastTime) / 1000));
                lastTime = now;

                const maxScroll = getMaxScroll(container);
                targetScroll = clamp(targetScroll, 0, maxScroll);

                // Exponential ease toward target - identical feel at any FPS
                const t = 1 - Math.exp(-easeSpeed * dt);
                currentScroll += (targetScroll - currentScroll) * t;
                if (Math.abs(targetScroll - currentScroll) < 0.3) currentScroll = targetScroll;
                container.scrollTop = currentScroll;

                // Rubber-band spring (semi-implicit Euler)
                if (bounceY !== 0 || bounceVelocity !== 0) {
                    bounceVelocity += (-springK * bounceY - springDamping * bounceVelocity) * dt;
                    bounceY = clamp(bounceY + bounceVelocity * dt, -maxBounce, maxBounce);
                    if (Math.abs(bounceY) < 0.1 && Math.abs(bounceVelocity) < 2) {
                        bounceY = 0;
                        bounceVelocity = 0;
                    }
                }
                applyBounce();

                if (currentScroll !== targetScroll || bounceY !== 0) {
                    rafId = requestAnimationFrame(step);
                } else {
                    setScrollingClass(false);
                }
            };

            const startLoop = () => {
                setScrollingClass(true);
                if (rafId) return;
                lastTime = performance.now();
                rafId = requestAnimationFrame(step);
            };

            const onWheel = (e) => {
                if (!this.isVisible || isDragging) return;

                const container = getContainer();
                if (!container || !container.contains(e.target)) return;

                // Respect nested scrollable elements (e.g. modals, lists, dropdowns)
                if (e.target.closest('.scrollable-list, .modal-backdrop, .modal-window, .modal-content, .modal-body, .calc-sidebar, .wealth-tax-modal')) {
                    return;
                }

                const maxScroll = getMaxScroll(container);
                if (maxScroll <= 0 && bounceY === 0) return;

                e.preventDefault();

                let delta = e.deltaY;
                if (e.deltaMode === 1) delta *= 16;
                else if (e.deltaMode === 2) delta *= container.clientHeight;
                delta = clamp(delta, -150, 150) * wheelMultiplier;

                // Resync if the page was scrolled natively while idle
                if (!rafId) {
                    currentScroll = container.scrollTop;
                    targetScroll = currentScroll;
                }

                const desired = targetScroll + delta;
                targetScroll = clamp(desired, 0, maxScroll);

                // Pushing against an edge that we've already reached -> soft bounce
                const overshoot = desired - targetScroll;
                if (overshoot !== 0 && Math.abs(currentScroll - targetScroll) < 2) {
                    bounceVelocity += -clamp(overshoot, -120, 120) * 2.2;
                }

                startLoop();
            };

            window.addEventListener('wheel', onWheel, { passive: false });

            // --- GESTURE / TOUCH & DRAG SWIPE ENGINE ---
            const onPointerDown = (e) => {
                if (!this.isVisible) return;
                // Only allow primary mouse button (0) or touch
                if (e.type === 'mousedown' && e.button !== 0) return;

                const container = getContainer();
                if (!container || !container.contains(e.target)) return;

                // Do not intercept interactive buttons, inputs, links, or modals
                if (e.target.closest('input, textarea, select, button, .close-btn, .btn, .btn-biz-action, .modal-backdrop, .modal-window, .wealth-tax-modal, .scrollable-list, .calc-sidebar')) {
                    return;
                }

                const clientY = e.clientY !== undefined ? e.clientY : (e.touches && e.touches[0] ? e.touches[0].clientY : 0);
                const clientX = e.clientX !== undefined ? e.clientX : (e.touches && e.touches[0] ? e.touches[0].clientX : 0);

                // Stop any ongoing glide immediately and resync
                stopLoop();
                bounceY = 0;
                bounceVelocity = 0;
                applyBounce();
                currentScroll = targetScroll = container.scrollTop;

                isDragging = true;
                hasMoved = false;
                dragStartY = clientY;
                dragStartX = clientX;
                dragStartScrollTop = container.scrollTop;
                lastMoveY = clientY;
                lastMoveTime = performance.now();
                dragVelocity = 0;
            };

            const onPointerMove = (e) => {
                if (!isDragging) return;

                const clientY = e.clientY !== undefined ? e.clientY : (e.touches && e.touches[0] ? e.touches[0].clientY : 0);
                const clientX = e.clientX !== undefined ? e.clientX : (e.touches && e.touches[0] ? e.touches[0].clientX : 0);
                const container = getContainer();
                if (!container) return;

                const moveDeltaY = clientY - dragStartY;
                const moveDeltaX = clientX - dragStartX;

                // Check drag movement threshold (5px)
                if (!hasMoved) {
                    if (Math.hypot(moveDeltaX, moveDeltaY) > 5) {
                        hasMoved = true;
                        container.classList.add('is-dragging');
                    } else {
                        return;
                    }
                }

                if (e.cancelable) e.preventDefault();

                const now = performance.now();
                const dt = Math.max(1, now - lastMoveTime);
                const dy = clientY - lastMoveY;
                const instantV = (dy / dt) * 16.6; // normalized px per frame at 60fps
                dragVelocity = dragVelocity * 0.5 + instantV * 0.5;
                lastMoveY = clientY;
                lastMoveTime = now;

                const maxScroll = getMaxScroll(container);
                const desired = dragStartScrollTop - moveDeltaY;
                const clamped = clamp(desired, 0, maxScroll);

                // Elastic resistance past the edges
                bounceY = clamp((clamped - desired) * 0.32, -maxBounce, maxBounce);
                container.scrollTop = clamped;
                currentScroll = targetScroll = clamped;
                applyBounce();
            };

            const onPointerUp = () => {
                if (!isDragging) return;
                isDragging = false;

                const container = getContainer();
                if (container) container.classList.remove('is-dragging');

                if (!hasMoved) return;

                // Suppress subsequent click events so releasing a swipe doesn't click cards
                const stopClick = (ce) => {
                    ce.stopPropagation();
                    ce.preventDefault();
                    window.removeEventListener('click', stopClick, true);
                };
                window.addEventListener('click', stopClick, true);
                setTimeout(() => {
                    window.removeEventListener('click', stopClick, true);
                }, 120);

                // Released during overscroll -> spring back
                if (bounceY !== 0) {
                    bounceVelocity = 0;
                    startLoop();
                    return;
                }

                // Released with a fling -> glide further in the swipe direction
                const timeSinceLastMove = performance.now() - lastMoveTime;
                if (container && timeSinceLastMove < 90 && Math.abs(dragVelocity) > 1.2) {
                    const fling = clamp(-dragVelocity, -30, 30) * 14;
                    targetScroll = clamp(currentScroll + fling, 0, getMaxScroll(container));
                    startLoop();
                }
            };

            window.addEventListener('mousedown', onPointerDown);
            window.addEventListener('mousemove', onPointerMove, { passive: false });
            window.addEventListener('mouseup', onPointerUp);

            window.addEventListener('touchstart', onPointerDown, { passive: true });
            window.addEventListener('touchmove', onPointerMove, { passive: false });
            window.addEventListener('touchend', onPointerUp);
            window.addEventListener('touchcancel', onPointerUp);

            // Synchronize on native scroll events (scrollbar thumb drag, pageup/pagedown, etc.)
            window.addEventListener('scroll', (e) => {
                const container = getContainer();
                if (!container || e.target !== container) return;
                if (!rafId && !isDragging) {
                    currentScroll = targetScroll = container.scrollTop;
                }
            }, true);

            this._resetSmoothScroll = () => {
                stopLoop();
                bounceY = 0;
                bounceVelocity = 0;
                isDragging = false;
                hasMoved = false;
                currentScroll = targetScroll = 0;
                const container = getContainer();
                if (container) {
                    container.scrollTop = 0;
                    container.classList.remove('is-dragging');
                }
                applyBounce();
            };
        },
        initScrollReveal() {
            // Cards/rows fade in once as they scroll into view. Uses IntersectionObserver,
            // which costs nothing while idle (no scroll listeners, no per-frame work).
            const root = document.getElementById('app');
            if (!root || !('IntersectionObserver' in window)) return;
            if (isBrowserMode && new URLSearchParams(window.location.search).has('static')) return;
            // List items only - page-level cards stagger in with CSS (see .page > * in style.css)
            const selector = '.trow, .tl-item, .station-card, .loan-card, .contrib-card, .request-card';

            const io = new IntersectionObserver((entries) => {
                let i = 0;
                for (const entry of entries) {
                    if (!entry.isIntersecting) continue;
                    const el = entry.target;
                    io.unobserve(el);
                    el.style.animationDelay = `${Math.min(i++ * 35, 245)}ms`;
                    el.classList.remove('rv-hidden');
                    el.classList.add('rv-in');
                }
            }, { threshold: 0.01 });

            const track = (el) => {
                if (el.dataset.rv || !el.closest('#rbiScrollInner')) return;
                el.dataset.rv = '1';
                el.classList.add('rv-hidden');
                io.observe(el);
            };

            root.addEventListener('animationend', (e) => {
                const el = e.target;
                if (e.animationName === 'rvIn' && el.classList.contains('rv-in')) {
                    el.classList.remove('rv-in');
                    el.style.animationDelay = '';
                }
            });

            new MutationObserver((mutations) => {
                for (const m of mutations) {
                    for (const node of m.addedNodes) {
                        if (node.nodeType !== 1) continue;
                        if (node.matches(selector)) track(node);
                        node.querySelectorAll(selector).forEach(track);
                    }
                }
            }).observe(root, { childList: true, subtree: true });
        }
    },
    mounted() {
        this.initSmoothScroll();
        this.initScrollReveal();
        window.addEventListener('resize', () => { if (this.isVisible) this.updateNavIndicator(); });

        if (isBrowserMode) {
            console.log('[RBI] Standalone Browser Mode Detected. Initializing mock dashboard...');
            const mock = getBrowserMockData();
            if (new URLSearchParams(window.location.search).has('citizen')) {
                mock.isEmployee = false;
                mock.requests = [];
                mock.activeLoans = [];
            }
            this.openDashboard(mock);
            this.stations = mock.stations;

            // ?tab=home|loans|business|finance|economy|admin|accounts|payroll|info
            // &sector=fuel &station=6 &desk=active &modal=apply|custom|repay|login|wealth|confirm|success
            const params = new URLSearchParams(window.location.search);
            if (params.has('static')) {
                // Screenshot mode: no reveal, no tweens, animations snap to their end state
                document.body.classList.add('no-anim');
                CountUp.instant = true;
            }
            if (params.has('bg')) {
                // Stand-in for the game world behind the UI (preview only)
                document.body.style.setProperty('background', '#0b0f18 url(img/stations/station_' + (params.get('bg') || '22') + '.webp) center / cover no-repeat', 'important');
            }
            const tab = params.get('tab') || 'home';
            this.go(tab);
            this.stations = mock.stations;
            if (params.has('desk')) this.deskTab = params.get('desk');

            if (tab === 'business' && (params.has('sector') || params.has('station'))) {
                this.selectedBusinessCategory = 'fuel';
                this.selectedFuelRegion = 'all';

                if (params.has('station')) {
                    const stId = parseInt(params.get('station'));
                    const found = this.stations.find(s => Number(s.station_id || s.id) === stId);
                    if (found) {
                        this.openStationDetails(found);
                    }
                }
            }

            if (params.has('loan')) {
                this.currentLoanIndex = parseInt(params.get('loan'));
            }

            const modal = params.get('modal');
            if (modal === 'apply') { this.openNewLoanModal(); this.applyAmount = 750000; this.tenure = 4; }
            else if (modal === 'custom') this.showCustomLoanModal = true;
            else if (modal === 'repay') this.repayLoan(41);
            else if (modal === 'login') this.showLoginModal = true;
            else if (modal === 'success') this.showSuccessModal = true;
            else if (modal === 'confirm') this.staffAction(57, 'seize');
            else if (modal === 'mint') setTimeout(() => this.openMintReceipt(this.mint.entries[2] || this.mint.entries[0]), 500);
            else if (modal === 'wealth') this.showWealthTaxPopup({ bankBalance: 182000000, taxRate: 10, weeklyTax: 18200000, bracket: '$100M - $250M', name: 'Bucky Forbes', citizenid: 'LYU84671' });
            if (params.has('signed')) setTimeout(() => { this.wealthTaxData.signed = true; }, 300);

            if (params.has('scroll')) {
                setTimeout(() => {
                    const c = document.getElementById('rbiMainContent');
                    if (c) c.scrollTop = parseInt(params.get('scroll'));
                }, 250);
            }
        }

        window.addEventListener('message', (event) => {
            const item = event.data;
            if (item.action === "openDashboard") {
                this.openDashboard(item.data);
            } else if (item.action === "refreshDashboard") {
                this.refreshDashboard(item.data);
            } else if (item.action === "logout") {
                this.logout();
            } else if (item.action === "updateStations") {
                this.updateStations(item.stations);
            } else if (item.action === "updateTransactions") {
                this.updateTransactions(item.transactions);
            } else if (item.action === "updateCreditHistory") {
                this.updateCreditHistory(item.logs);
            } else if (item.action === "updateTaxLogs") {
                this.updateTaxLogs(item.data);
            } else if (item.action === "updatePlayerTaxData") {
                this.updatePlayerTaxData(item.data);
            } else if (item.action === "trackingActive") {
                this.trackedCitizenId = item.citizenid;
            } else if (item.action === "trackingStopped") {
                this.trackedCitizenId = null;
            } else if (item.action === "updateEconomyData") {
                this.updateEconomyData(item.data);
            } else if (item.action === "updatePlayerAccounts") {
                this.updatePlayerAccounts(item.data);
            } else if (item.action === "updatePayrollHistory") {
                this.updatePayrollHistory(item.data);
            } else if (item.action === "updateMintLog") {
                this.updateMintLog(item.data);
            } else if (item.action === "mintEntry") {
                this.onMintEntry(item.data);
            } else if (item.action === "showWealthTaxPopup") {
                this.showWealthTaxPopup(item.data);
            }
        });

        window.addEventListener('keydown', (e) => {
            if (e.key !== 'Escape') return;
            if (this.showWealthTaxModal) return; // mandatory notice
            if (this.confirmationModal.show) return this.closeConfirmation();
            if (this.showSuccessModal) { this.showSuccessModal = false; return; }
            if (this.showLoginModal) { this.showLoginModal = false; return; }
            if (this.showInvoiceModal) { this.showInvoiceModal = false; return; }
            if (this.showApplyModal) { this.showApplyModal = false; return; }
            if (this.showCustomLoanModal) { this.showCustomLoanModal = false; return; }
            if (this.mintReceipt) { this.mintReceipt = null; return; }
            if (this.citizenModal) return this.closeCitizenModal();
            if (this.selectedStation) return this.closeStationDetails();
            if (this.isVisible) this.close();
        });
    }
});

app.component('count-up', CountUp);
app.mount('#app');
