const https = require('https');

on('kartik-policejob:k9voiceHttp', (src, audio, mime, query, key) => {
  const body = Buffer.from(String(audio), 'base64');
  const reply = (text) => emitNet('kartik-policejob:client:k9VoiceText', src, text);
  const fail = (why) => {
    console.log(`[kartik-policejob] K9 voice (${src}): ${why}`);
    reply(null);
  };

  const req = https.request({
    host: 'api.deepgram.com',
    path: `/v1/listen?${query}`,
    method: 'POST',
    headers: { Authorization: `Token ${key}`, 'Content-Type': mime, 'Content-Length': body.length },
    timeout: 15000,
  }, (res) => {
    const chunks = [];
    res.on('data', (c) => chunks.push(c));
    res.on('end', () => {
      const text = Buffer.concat(chunks).toString('utf8');
      if (res.statusCode === 401 || res.statusCode === 403) return fail('Deepgram rejected the key in shared/server_config.lua');
      if (res.statusCode !== 200) return fail(`Deepgram HTTP ${res.statusCode} ${text.slice(0, 200)}`);
      try {
        const alt = JSON.parse(text).results.channels[0].alternatives[0];
        reply(String(alt.transcript || '').slice(0, 200));
      } catch (e) {
        fail(`bad Deepgram reply ${text.slice(0, 200)}`);
      }
    });
  });
  req.on('timeout', () => req.destroy(new Error('timeout')));
  req.on('error', (e) => fail(`request failed ${e.message}`));
  req.end(body);
});
