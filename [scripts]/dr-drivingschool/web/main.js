(() => {
    'use strict';
    const query = new URLSearchParams(location.search);
    const dui = query.get('dui') === '1',
        preview = query.has('preview');
    const resource =
        typeof GetParentResourceName === 'function'
            ? GetParentResourceName()
            : query.get('resource') || 'vision-drivingschool';
    const $ = (id) => document.getElementById(id);
    const esc = (value) =>
        String(value ?? '').replace(
            /[&<>"']/g,
            (c) =>
                ({
                    '&': '&amp;',
                    '<': '&lt;',
                    '>': '&gt;',
                    '"': '&quot;',
                    "'": '&#39;',
                })[c],
        );
    const cash = (value) => '$' + Number(value || 0).toLocaleString('en-US');
    let config = {},
        page = 'licenses',
        mode = 'menu',
        questions = [],
        answers = [],
        index = 0,
        license = '',
        busy = false,
        session = 0,
        live = false,
        revision = 0;
    let road = {
            checkpoint: 1,
            total: 1,
            limit: 70,
            faults: 0,
            max: 5,
            time: 600,
            unit: 'KM/H',
        },
        toastTimer,
        resultTimer;
    async function post(name, data = {}) {
        if (preview) return { success: true };
        const controller = new AbortController(),
            timeout = setTimeout(() => controller.abort(), 15000);
        try {
            const response = await fetch(`https://${resource}/${name}`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(data),
                signal: controller.signal,
            });
            if (!response.ok)
                throw Error('The terminal could not connect. Please retry.');
            return await response.json();
        } finally {
            clearTimeout(timeout);
        }
    }
    function status(message = '', error = false) {
        $('status').textContent = message;
        $('status').classList.toggle('error', error);
    }
    function lock(value) {
        busy = value;
        document.querySelectorAll('#desktop button').forEach((button) => {
            if (value) {
                button.dataset.wasDisabled = String(button.disabled);
                button.disabled = true;
            } else if (button.dataset.wasDisabled !== undefined) {
                button.disabled = button.dataset.wasDisabled === 'true';
                delete button.dataset.wasDisabled;
            }
        });
        $('exit').disabled = false;
    }
    async function request(name, data = {}) {
        if (busy) return;
        const rev = revision,
            id = session;
        status('Processing your request…');
        lock(true);
        try {
            const response = await post(name, data);
            if (rev !== revision || id !== session) return;
            if (response.success === false || response.ok === false)
                throw Error(
                    response.message || 'Request could not be completed.',
                );
            status(response.message || '');
            return response;
        } catch (error) {
            if (rev === revision)
                status(
                    error.name === 'AbortError'
                        ? 'The request timed out. Refresh your record before retrying.'
                        : error.message,
                    true,
                );
        } finally {
            if (rev === revision) lock(false);
        }
    }
    function intro(eyebrow, heading, text) {
        $('eyebrow').textContent = eyebrow;
        $('heading').textContent = heading;
        $('intro').textContent = text;
    }
    function renderMenu() {
        mode = 'menu';
        status();
        document
            .querySelectorAll('[data-page]')
            .forEach((b) =>
                b.classList.toggle('selected', b.dataset.page === page),
            );
        $('refresh').hidden = false;
        if (page === 'licenses') {
            intro(
                'SOCIAL DRIVING SCHOOL',
                'PICK YOUR LICENCE',
                'Study the rules, pass the knowledge test, then drive with an examiner.',
            );
            $('content').innerHTML =
                `<div class="tiles">${(config.licenseTypes || [])
                    .map((entry) => {
                        const held = !!entry.hasLicense,
                            theory = held || !!entry.theoryPassed;
                        const service = held ? 'buyReplacementCard' : theory ? 'startPractical' : 'requestExam';
                        const action = held ? 'REPLACE CARD' : theory ? 'START PRACTICAL' : 'START TEST';
                        const price = held ? cash(config.replacementCardPrice) : theory ? 'PAID' : cash(entry.price);
                        const note = held ? 'Print fee' : theory ? 'Ready for your examiner' : 'Exam fee';
                        return `<article class="tile ${theory && !held ? 'active' : ''} ${held ? 'held' : ''}"><span class="ghost" aria-hidden="true">${esc(entry.class)}</span><div class="tile-top"><small>CLASS ${esc(entry.class)}${held ? ' · <em>LICENSED</em>' : ''}</small><h2>${esc(entry.label)}</h2><p>${esc(entry.description)}</p></div><ol class="steps"><li><i class="${theory ? 'done' : ''}"></i>Theory</li><li><i class="${held ? 'done' : ''}"></i>Practical</li><li><i class="${held ? 'done' : ''}"></i>Card</li></ol><div class="tile-foot"><div class="price"><b>${price}</b><small>${note}</small></div><button class="${held ? 'ghost-btn' : 'primary'}" data-service="${service}" data-license="${esc(entry.id)}">${action}</button></div><button class="study" data-study="${esc(entry.id)}">Read the handbook →</button></article>`;
                    })
                    .join('')}</div>`;
        } else if (page === 'identity') {
            intro(
                'CITIZEN SERVICES / OFFICIAL DOCUMENTS',
                'MAKE IT OFFICIAL.',
                'Order your state identity card. Your character’s registered identity is verified automatically.',
            );
            $('content').innerHTML =
                `<article class="identity-panel"><div class="identity-art"><img src="images/civic_id_card.png" alt="San Andreas identity card"><span>YOUR NAME. YOUR IDENTITY.</span></div><div><small>GOVERNMENT-ISSUED DOCUMENT</small><h2>SAN ANDREAS<br>IDENTITY CARD</h2><p>A physical card carrying your legal name, date of birth, citizen number, document number and issue / expiry dates.</p><dl><dt>ISSUED BY</dt><dd>San Andreas DMV</dd><dt>VALIDITY</dt><dd>5 years</dd><dt>PRINT FEE</dt><dd>${cash(config.identityCardPrice)}</dd></dl><button class="primary" data-service="buyIdentityCard">ISSUE MY IDENTITY CARD ↗</button><p class="cost">Make room in your inventory. Payment is taken in cash.</p></div></article>`;
        } else {
            intro(
                'DRIVER HANDBOOK / GETTING STARTED',
                'CONFIDENCE COMES PREPARED.',
                'Your assessment covers the road, the vehicle and the decisions you make along the way.',
            );
            $('content').innerHTML = `<div class="guide">${[
                [
                    'KNOW THE RULES',
                    'Read the handbook for your selected vehicle category. The knowledge test requires ' +
                        (config.exam?.passingScore || 70) +
                        '% to pass. Answer every question before submitting.',
                ],
                [
                    'RESPECT YOUR SURROUNDINGS',
                    'Watch for pedestrians, animals, intersections and changing speed limits. Your examiner may pause the vehicle to explain a hazard.',
                ],
                [
                    'FOLLOW YOUR EXAMINER',
                    'Use the map route and directional display to reach every checkpoint. Stay in the assigned vehicle, avoid damage and complete the route before time runs out.',
                ],
                [
                    'KEEP YOUR CREDENTIAL CURRENT',
                    'A passed assessment grants the matching category and issues a physical card. Replace a lost card here. Police may revoke a category; a fresh knowledge and practical assessment is required to regain it.',
                ],
            ]
                .map(
                    ([title, text], i) =>
                        `<article><b>0${i + 1}</b><div><h2>${title}</h2><p>${text}</p></div></article>`,
                )
                .join('')}</div>`;
        }
    }
    function renderQuestion() {
        const q = questions[index];
        if (!q) return;
        const study = mode === 'study';
        intro(
            study
                ? 'DRIVER HANDBOOK / STUDY MATERIAL'
                : 'KNOWLEDGE ASSESSMENT / ' + license.toUpperCase(),
            study ? 'LEARN BEFORE YOU DRIVE.' : 'TAKE YOUR TIME. GET IT RIGHT.',
            study
                ? 'Review the questions and their correct answers before taking your assessment.'
                : 'Choose one answer for every question. Your assessment is marked when you submit.',
        );
        $('refresh').hidden = true;
        $('content').innerHTML =
            `<div class="exam-head"><span>${study ? 'HANDBOOK' : 'QUESTION'} ${index + 1} / ${questions.length}</span><span>${study ? 'REFERENCE COPY' : answers.filter((a) => a > 0).length + ' ANSWERED'}</span></div><div class="exam-numbers">${questions.map((_, i) => `<button data-question="${i}" class="${i === index ? 'current' : answers[i] ? 'answered' : ''}" aria-label="Question ${i + 1}">${i + 1}</button>`).join('')}</div><h2 class="question">${esc(q.question)}</h2><div class="answers">${q.answers.map((answer, i) => `<button data-answer="${i + 1}" class="${answers[index] === i + 1 ? 'selected' : ''} ${study && q.correct === i + 1 ? 'correct' : ''}" ${study ? 'disabled' : ''}><b>${String.fromCharCode(65 + i)}</b>${esc(answer)}${study && q.correct === i + 1 ? ' ✓' : ''}</button>`).join('')}</div><div class="exam-controls"><button data-back>${study ? '← BACK TO SERVICES' : 'CANCEL ASSESSMENT'}</button><div><button data-prev ${index === 0 ? 'disabled' : ''}>← PREVIOUS</button>${index < questions.length - 1 ? '<button class="primary" data-next>NEXT QUESTION →</button>' : study ? '' : '<button class="primary" data-submit>SUBMIT ASSESSMENT ↗</button>'}</div></div>`;
    }
    function showResults(result) {
        lock(false);
        revision++;
        busy = false;
        mode = 'result';
        intro(
            'KNOWLEDGE ASSESSMENT / RESULT',
            result.passed ? 'ONE STEP CLOSER.' : 'A LITTLE MORE PREPARATION.',
            result.passed
                ? 'Your knowledge result has been recorded. Continue to your practical assessment.'
                : 'Review the handbook and try again. Your exam fee has been refunded.',
        );
        $('content').innerHTML =
            `<article class="result"><small>OFFICIAL KNOWLEDGE TEST RESULT</small><div class="score">${Number(result.score) || 0}%</div><h2>${result.passed ? 'ASSESSMENT PASSED' : 'ASSESSMENT NOT PASSED'}</h2><p>${Number(result.correct) || 0} correct / ${(Number(result.correct) || 0) + (Number(result.wrong) || 0)} questions · Pass mark ${config.exam?.passingScore || 70}%</p><button class="primary" data-return>RETURN TO SERVICES →</button></article>`;
        status();
    }
    function hideTerminal() {
        live = false;
        revision++;
        busy = false;
        $('desktop').hidden = true;
        $('idle').hidden = false;
        if (!dui) $('terminal').hidden = true;
    }
    async function exit() {
        hideTerminal();
        await post(
            dui ? 'schoolTerminalInput' : 'close',
            dui ? { session, action: 'close' } : {},
        ).catch(() => {});
    }
    function renderRoad() {
        $('time-left').textContent =
            `${String(Math.floor(Math.max(0, road.time) / 60)).padStart(2, '0')}:${String(Math.max(0, road.time) % 60).padStart(2, '0')}`;
        $('speed-limit').innerHTML =
            `${Number(road.limit)} <em>${esc(road.unit)}</em>`;
        $('faults').textContent = `${road.faults} / ${road.max}`;
        $('route-count').textContent =
            `CHECKPOINT ${Math.min(road.checkpoint, road.total)} / ${road.total}`;
        $('route-progress').style.width =
            `${Math.min(100, Math.max(0, ((road.checkpoint - 1) / road.total) * 100))}%`;
    }
    function showCard(card, readonly) {
        $('card-overlay').hidden = false;
        $('card-help').hidden = readonly;
        $('card-title').textContent =
            card.licenseLabel || 'OFFICIAL CREDENTIAL';
        $('card-holder').textContent = card.holder || 'UNKNOWN';
        $('card-class').textContent = card.licenseClass || '—';
        $('card-art').src =
            card.licenseType === 'identity'
                ? 'images/civic_id_card.png'
                : 'images/civic_driver_license.png';
        $('card-fields').innerHTML = [
            ['DATE OF BIRTH', card.birthdate],
            ['CITIZEN NUMBER', card.citizenid],
            ['DOCUMENT NUMBER', card.cardNumber],
            [
                'SEX / NATIONALITY',
                [card.sex, card.nationality].filter(Boolean).join(' / '),
            ],
            ['ISSUED', card.issuedAt],
            ['EXPIRES', card.expiresAt],
        ]
            .map(
                ([label, value]) =>
                    `<div><small>${label}</small><b>${esc(value || '—')}</b></div>`,
            )
            .join('');
        $('card-status').textContent = String(
            card.status || 'unverified',
        ).toUpperCase();
    }
    document.addEventListener('click', async (event) => {
        const button = event.target.closest('button');
        if (!button || button.disabled || busy) return;
        if (button.dataset.page) {
            page = button.dataset.page;
            renderMenu();
        }
        if (button.dataset.study) {
            license = button.dataset.study;
            await request('requestTheory', { licenseType: license });
        }
        if (button.dataset.service) {
            const action = button.dataset.service;
            license = button.dataset.license || '';
            // Starting a practical closes the DUI; the server validates theory first.
            if (action === 'startPractical') {
                await request(action, { licenseType: license });
                return;
            }
            await request(action, { licenseType: license });
        }
        if (button.dataset.question !== undefined) {
            index = Number(button.dataset.question);
            renderQuestion();
        }
        if (button.dataset.answer) {
            answers[index] = Number(button.dataset.answer);
            renderQuestion();
        }
        if (button.hasAttribute('data-next')) {
            index++;
            renderQuestion();
        }
        if (button.hasAttribute('data-prev')) {
            index--;
            renderQuestion();
        }
        if (button.hasAttribute('data-back')) {
            if (mode === 'exam') await request('cancelExam');
            await request('refreshMenu');
        }
        if (button.hasAttribute('data-submit')) {
            const missing = questions.findIndex((_, i) => !answers[i]);
            if (missing !== -1) {
                index = missing;
                renderQuestion();
                status('Answer every question before submitting.', true);
                return;
            }
            await request('finishExam', { licenseType: license, answers });
        }
        if (button.hasAttribute('data-return')) await request('refreshMenu');
    });
    $('exit').onclick = exit;
    $('refresh').onclick = () => request('refreshMenu');
    function keyboard(data) {
        if (data.key === 'Escape') {
            exit();
            return;
        }
        const el = document.activeElement;
        if (data.key === 'Tab') {
            const buttons = [...$('desktop').querySelectorAll('button')].filter(
                (b) => !b.disabled && b.getClientRects().length,
            );
            if (buttons.length)
                buttons[
                    (buttons.indexOf(el) +
                        (data.shift ? -1 : 1) +
                        buttons.length) %
                        buttons.length
                ].focus();
        } else if (data.key === 'Enter' || data.key === ' ') {
            if (el?.tagName === 'BUTTON') el.click();
        } else if (data.key === 'ArrowDown' || data.key === 'ArrowUp')
            $('content').scrollBy({
                top: data.key === 'ArrowDown' ? 140 : -140,
                behavior: 'smooth',
            });
    }
    window.addEventListener('keydown', (event) => {
        if (event.key === 'Escape' && !$('card-overlay').hidden) {
            $('card-overlay').hidden = true;
            post('closeLicenseCard').catch(() => {});
            return;
        }
        if (live) {
            event.preventDefault();
            keyboard(event);
        }
    });
    window.addEventListener('message', (event) => {
        const d = event.data;
        if (d.schoolTerminal === 'open' && dui) {
            if (d.session < session) return;
            session = d.session;
            live = true;
            post('schoolTerminalOpened', {
                session,
                generation: Number(query.get('generation')),
            }).catch(() => {});
            $('terminal').hidden = false;
            $('idle').hidden = true;
            $('desktop').hidden = false;
        }
        if (d.schoolTerminal === 'idle' && dui && d.session >= session) {
            session = d.session;
            hideTerminal();
        }
        if (d.schoolTerminal === 'key' && dui && live) keyboard(d);
        switch (d.action) {
            case 'showMenu':
                if (!dui && !preview && !d.npc) return;
                lock(false);
                revision++;
                busy = false;
                config = d.config || {};
                live = true;
                page = 'licenses';
                $('terminal').hidden = false;
                $('desktop').hidden = false;
                $('idle').hidden = true;
                renderMenu();
                break;
            case 'startExam':
                if (!live) return;
                lock(false);
                revision++;
                busy = false;
                license = d.licenseType;
                questions = d.questions;
                answers = [];
                index = 0;
                mode = 'exam';
                renderQuestion();
                status();
                break;
            case 'showTheory':
                if (!live) return;
                lock(false);
                revision++;
                busy = false;
                license = d.licenseType;
                questions = d.questions;
                answers = [];
                index = 0;
                mode = 'study';
                renderQuestion();
                break;
            case 'showResults':
                if (live) showResults(d.results);
                break;
            case 'examError':
                status(d.message || 'Unable to begin the assessment.', true);
                break;
            case 'close':
                hideTerminal();
                break;
            case 'updateTranslations':
                if (d.speedLabel) road.unit = d.speedLabel.toUpperCase();
                break;
            case 'startPracticalExam':
                if (dui) return;
                clearTimeout(resultTimer);
                $('road-result').hidden = true;
                road = {
                    ...road,
                    checkpoint: d.currentCheckpoint,
                    total: d.totalCheckpoints,
                    limit: d.speedLimit,
                    max: d.maxPenaltyPoints,
                    faults: d.penaltyPoints,
                    time: d.timeLeft,
                };
                $('road-class').textContent = String(
                    d.licenseType,
                ).toUpperCase();
                $('practical').hidden = false;
                renderRoad();
                break;
            case 'updatePracticalTimer':
                road.time = d.timeLeft;
                renderRoad();
                break;
            case 'updateSpeedLimit':
                road.limit = d.speedLimit;
                renderRoad();
                break;
            case 'updateCheckpoint':
                road.checkpoint = d.currentCheckpoint;
                road.total = d.totalCheckpoints;
                renderRoad();
                break;
            case 'updatePenaltyPoints':
                road.faults = d.penaltyPoints;
                road.max = d.maxPenaltyPoints;
                renderRoad();
                break;
            case 'routeDirection':
                $('direction').textContent =
                    {
                        left: '↰',
                        right: '↱',
                        straight: '↑',
                        back: '↶',
                        up: '↗',
                        down: '↘',
                    }[d.direction] || '↑';
                $('distance').textContent = Math.round(d.distance) + ' M';
                $('route-label').textContent =
                    d.direction === 'left'
                        ? 'BEAR LEFT'
                        : d.direction === 'right'
                          ? 'BEAR RIGHT'
                          : d.direction === 'back'
                            ? 'TURN BACK SAFELY'
                            : d.direction === 'up'
                              ? 'CLIMB TOWARD CHECKPOINT'
                              : d.direction === 'down'
                                ? 'DESCEND TOWARD CHECKPOINT'
                                : 'CONTINUE AHEAD';
                break;
            case 'showPracticalNotification':
                clearTimeout(toastTimer);
                $('instruction').textContent = d.message;
                toastTimer = setTimeout(
                    () =>
                        ($('instruction').textContent =
                            'Follow the examiner’s directions. Drive safely.'),
                    d.duration || 4000,
                );
                break;
            case 'finishPracticalExam':
                $('practical').hidden = true;
                $('road-result').textContent =
                    'ASSESSMENT COMPLETE · VERIFYING…';
                $('road-result').hidden = false;
                break;
            case 'verifiedPracticalResult':
                $('practical').hidden = true;
                $('road-result').innerHTML = d.passed
                    ? 'ASSESSMENT PASSED.<small>Your entitlement is recorded. Your card is issued if inventory space is available.</small>'
                    : 'ASSESSMENT NOT PASSED.<small>Return to the classroom computer when you are ready to try again.</small>';
                $('road-result').hidden = false;
                clearTimeout(resultTimer);
                resultTimer = setTimeout(
                    () => ($('road-result').hidden = true),
                    7000,
                );
                break;
            case 'abortPractical':
                $('practical').hidden = true;
                $('road-result').hidden = true;
                break;
            case 'showLicenseCard':
                showCard(d.card || {}, d.readonly);
                break;
            case 'hideLicenseCard':
                $('card-overlay').hidden = true;
                break;
        }
    });
    function clock() {
        const date = new Date();
        $('clock').textContent =
            date.toLocaleDateString((window.AdminConfig?.settings.language || 'en'), {
                month: 'short',
                day: '2-digit',
                year: 'numeric',
            }) +
            ' / ' +
            date.toLocaleTimeString((window.AdminConfig?.settings.language || 'en'), {
                hour: '2-digit',
                minute: '2-digit',
                hour12: false,
            });
    }
    clock();
    setInterval(clock, 60000);
    if (dui) {
        $('terminal').hidden = false;
        window.addEventListener('load', async () => {
            for (let i = 0; i < 100; i++) {
                try {
                    if (
                        (
                            await post('schoolTerminalReady', {
                                generation: Number(query.get('generation')),
                            })
                        ).ok
                    )
                        return;
                } catch {}
                await new Promise((resolve) => setTimeout(resolve, 100));
            }
        });
    } else post('ready').catch(() => {});
    if (preview) {
        live = true;
        config = {
            licenseTypes: [
                ['car', 'CAR', 'B', 10000],
                ['motorcycle', 'MOTORCYCLE', 'A', 5000],
                ['truck', 'COMMERCIAL', 'C', 15000],
                ['helicopter', 'HELICOPTER', 'H', 25000],
                ['plane', 'FIXED-WING AIRCRAFT', 'P', 30000],
                ['boat', 'MARINE OPERATOR', 'M', 8000],
            ].map(([id, label, cl, price], i) => ({
                id,
                label,
                class: cl,
                price,
                description: [
                    'Passenger vehicles and everyday travel.',
                    'Two wheels. Full responsibility.',
                    'Heavy vehicles and commercial transport.',
                    'Rotorcraft and controlled flight.',
                    'Fixed-wing aviation and safe landings.',
                    'Safe operation on San Andreas waterways.',
                ][i],
                theoryPassed: i === 1,
                hasLicense: i === 2,
            })),
            replacementCardPrice: 500,
            identityCardPrice: 500,
            exam: { passingScore: 70 },
        };
        $('terminal').hidden = false;
        $('desktop').hidden = false;
        $('idle').hidden = true;
        renderMenu();
    }
})();
