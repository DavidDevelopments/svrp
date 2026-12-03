(function () {
    function paintFromPayload(payload) {
        if (!payload) return;

        var w = parseInt(payload.w, 10) || 256;
        var h = parseInt(payload.h, 10) || 256;
        var canvas = document.getElementById('c');
        canvas.width = w;
        canvas.height = h;
        var ctx = canvas.getContext('2d');
        ctx.clearRect(0, 0, w, h);

        var polys = payload.polys || [];
        for (var p = 0; p < polys.length; p++) {
            var poly = polys[p];
            var pts = poly.pts || [];
            if (pts.length < 3) continue;

            var col = poly.col || [255, 0, 0];
            var fa = (poly.fa != null ? Number(poly.fa) : 150) / 255;
            var ba = (poly.ba != null ? Number(poly.ba) : 255) / 255;
            var bw = Number(poly.bw) || 0;

            ctx.beginPath();
            ctx.moveTo(pts[0][0], pts[0][1]);
            for (var i = 1; i < pts.length; i++) {
                ctx.lineTo(pts[i][0], pts[i][1]);
            }
            ctx.closePath();

            ctx.fillStyle = 'rgba(' + col[0] + ',' + col[1] + ',' + col[2] + ',' + fa + ')';
            ctx.fill();

            if (bw > 0) {
                ctx.lineWidth = bw;
                ctx.lineJoin = 'round';
                ctx.strokeStyle = 'rgba(' + col[0] + ',' + col[1] + ',' + col[2] + ',' + ba + ')';
                ctx.stroke();
            }
        }
    }

    // Back-compat: single-colour polys from URL query (DrawZone).
    var q = new URLSearchParams(location.search);
    if (q.get('polys')) {
        var col = (q.get('col') || '255,0,0').split(',').map(Number);
        var fa = parseFloat(q.get('fa'));
        if (isNaN(fa)) fa = 150;
        var bw = parseFloat(q.get('bw'));
        if (isNaN(bw)) bw = 0;
        var ba = parseFloat(q.get('ba'));
        if (isNaN(ba)) ba = 255;

        var polys = (q.get('polys') || '')
            .split('|')
            .filter(Boolean)
            .map(function (poly) {
                return {
                    col: col,
                    fa: fa,
                    bw: bw,
                    ba: ba,
                    pts: poly.split(';').filter(Boolean).map(function (s) {
                        return s.split(',').map(Number);
                    }),
                };
            });

        paintFromPayload({
            w: parseInt(q.get('w'), 10) || 256,
            h: parseInt(q.get('h'), 10) || 256,
            polys: polys,
        });
    }

    window.addEventListener('message', function (event) {
        var data = event.data;
        if (typeof data === 'string') {
            try {
                data = JSON.parse(data);
            } catch (e) {
                return;
            }
        }
        if (!data || data.action !== 'paint') return;
        paintFromPayload(data);
    });
})();
