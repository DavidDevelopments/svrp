/* ═══════════════════════════════════════════════════════════════════
   ██████╗ ██╗  ██╗██╗  ██╗   ██╗███╗   ██╗
  ██╔═══██╗╚██╗██╔╝██║  ╚██╗ ██╔╝████╗  ██║
  ██║   ██║ ╚███╔╝ ██║   ╚████╔╝ ██╔██╗ ██║
  ██║   ██║ ██╔██╗ ██║    ╚██╔╝  ██║╚██╗██║
  ╚██████╔╝██╔╝ ██╗███████╗██║   ██║ ╚████║
   ╚═════╝ ╚═╝  ╚═╝╚══════╝╚═╝   ╚═╝  ╚═══╝   LOADINGSCREEN «LIQUID»

   EVERYTHING is configured in this single file.

   ╔═════════════════════════════════════════════════════════════════╗
   ║  📁  WHERE DO MY VIDEO AND MY MUSIC GO?  → ui/assets/           ║
   ╠═════════════════════════════════════════════════════════════════╣
   ║  ONE folder holds every file you provide. Drop them here:       ║
   ║                                                                 ║
   ║     your-server/resources/[your-folder]/oxlyn-loadingscreen/    ║
   ║                                        └── ui/                  ║
   ║                                            └── assets/  ← HERE  ║
   ║                                                                 ║
   ║   ui/assets/background.mp4   ← the background VIDEO (.mp4)      ║
   ║   ui/assets/music1.mp3       ← the background MUSIC (.mp3)      ║
   ║   ui/assets/logo.png         ← your server logo                 ║
   ║   ui/assets/after_dark.jpg   ← optional cover art for a track   ║
   ║                                                                 ║
   ║  Then WRITE THE SAME NAME in this file, always prefixed with    ║
   ║  "assets/" (the path is relative to ui/, never a full           ║
   ║  C:\... or /home/... path, and never a website link):           ║
   ║                                                                 ║
   ║     background.video.src : 'assets/background.mp4'   ← VIDEO    ║
   ║     music.playlist[].file: 'assets/music1.mp3'       ← MUSIC    ║
   ║     server.logo          : 'assets/logo.png'         ← LOGO     ║
   ║                                                                 ║
   ║  RULES for every file you put in ui/assets/                     ║
   ║   • name it WITHOUT spaces and WITHOUT accents                  ║
   ║       ✔ background.mp4   city_anthem.mp3                        ║
   ║       ✖ my video (1).mp4   música.mp3                           ║
   ║   • the name here must match the file EXACTLY, extension        ║
   ║     included (Linux hosts are case-sensitive: Background.mp4    ║
   ║     is NOT background.mp4). Windows hides extensions, so        ║
   ║     "background.mp4.mp4" is a classic mistake.                  ║
   ║   • VIDEO playback depends on its codec and the client — see  ║
   ║     BACKGROUND for codec advice and a WebM fallback recipe.    ║
   ║   • AUDIO: .mp3 (safest), .ogg or .wav.                         ║
   ║   • every player downloads these files on every connect —       ║
   ║     keep the video ~10-30 MB and each track ~3-8 MB.            ║
   ║                                                                 ║
   ║  Only LOCAL files from ui/assets/ are supported. There is no    ║
   ║  video/music "link" field of any kind — a streaming link        ║
   ║  cannot play inside the FiveM loading screen browser.           ║
   ╚═════════════════════════════════════════════════════════════════╝

   ┌─────────────────────────────────────────────────────────────────┐
   │  QUICK START — 5 steps                                          │
   ├─────────────────────────────────────────────────────────────────┤
   │ 1. server:      name / nameAccent / tagline / brandText below   │
   │ 2. logo:        put your logo.png in  ui/assets/                │
   │ 3. video:       put  background.mp4  in  ui/assets/             │
   │                 (codec advice in the BACKGROUND section)       │
   │ 4. music:       put .mp3 files in ui/assets/ and list them in   │
   │                 music.playlist  (MUSIC section)                  │
   │ 5. in the server console:   restart dr-loadingscreen         │
   │    then in-game:  /loadingtest  (preview + media check)         │
   │                   /loadingeditor (admins: move, resize, colors) │
   └─────────────────────────────────────────────────────────────────┘

   ┌─────────────────────────────────────────────────────────────────┐
   │  ⚠ AFTER EVERY CHANGE TO THIS FILE OR TO ui/assets/            │
   ├─────────────────────────────────────────────────────────────────┤
   │  a) server console:  restart dr-loadingscreen                │
   │     (the server re-scans the files — without this, players     │
   │      keep downloading the OLD file even if you replaced it)    │
   │  b) preview instantly in-game with  /loadingtest                │
   │  c) to see it on a real join: fully close FiveM and reconnect  │
   │     (the loading screen files are cached when you connect)     │
   │  The server console prints a MEDIA CHECK on every start — it   │
   │  tells you exactly which file is missing or misnamed.          │
   │  Run it again any time with  /loadingcheck  (admins/console).  │
   └─────────────────────────────────────────────────────────────────┘
   ═══════════════════════════════════════════════════════════════ */

window.OXConfig = {

    /* ─────────────────────────────────────────────────────────────
       LANGUAGE — interface strings (buttons, tabs, labels…)
       'en' | 'pt' | 'es' | 'fr' | 'pl'
       Override any single string via textOverrides below.
       ──────────────────────────────────────────────────────────── */
    locale: 'en',

    /* ─────────────────────────────────────────────────────────────
       TEMPLATE — the whole design language of the screen.
       'liquid' → Apple frosted glass (the original)
       'nebula' → neon cyberwave: purple/cyan/magenta, sharp corners,
                  glowing borders, scanlines
       'onyx'   → black & gold luxury: serif display type, hairlines,
                  solid dark panels
       Individual ELEMENT designs (music player, socials, dock,
       progress bar, updates/keyboard/team/rules panels…) and the
       COLOR THEME are also chosen in-game with /loadingeditor and
       saved for everyone (stored in <resource>/layout.json).
       ──────────────────────────────────────────────────────────── */
    template: 'liquid',

    textOverrides: {
        // Examples (uncomment to use):
        // 'enter': 'ENTER LOS SANTOS',
        // 'music.clickToStart': 'Click to vibe',
        // 'tabs.updates': 'Changelog',
    },

    /* ─────────────────────────────────────────────────────────────
       SERVER IDENTITY
       ──────────────────────────────────────────────────────────── */
    server: {
        name: 'SOCIAL V',                        // big hero title
        nameAccent: 'ROLEPLAY',                   // second word, tinted with the accent color ('' to disable)
        tagline: 'Be Social. Be Iconic', // subtitle under the title
        logo: '',              // file in ui/assets/ — '' hides the logo image
        showLogoInTopbar: true,               // small logo + brand pill, top-left
        brandText: 'SOCIAL V', // text next to the logo, top-left
    },

    /* ─────────────────────────────────────────────────────────────
       THEME — liquid glass appearance
       preset: 'liquid-dark' | 'liquid-light' | 'aurora' | 'midnight'
               | 'crimson' | 'emerald' | 'gold' | 'violet' | 'custom'
       When preset = 'custom', the values in `custom` are used.
       Any custom value ALSO works on top of a preset (it overrides
       just that variable) — leave '' to keep the preset value.

       NOTE: a theme picked in /loadingeditor (swatches / color picker
       + "Save for everyone") overrides this section for every player
       until you press "Default" in the editor or delete layout.json.
       ──────────────────────────────────────────────────────────── */
    theme: {
        preset: 'liquid-dark',

        custom: {
            accent: '#42e1e7',            // main accent            e.g. '#0A84FF'
            accentSoft: 'rgba(66,225,231,.35)',        // soft accent glow       e.g. 'rgba(10,132,255,.35)'
            textPrimary: '',       // e.g. 'rgba(255,255,255,.96)'
            textSecondary: '',     // e.g. 'rgba(255,255,255,.55)'
            glassTint: 'rgba(8,11,13,.55)',         // glass surface tint     e.g. 'rgba(18,20,28,.55)'
            glassBorder: '',       // e.g. 'rgba(255,255,255,.14)'
        },

        /* Frosted glass engine. `frosted:false` swaps every surface to a
           solid translucent style (for very weak PCs). */
        glass: {
            frosted: true,
            blur: 26,              // px of backdrop blur
            saturation: 1.55,      // color richness behind the glass
            radius: null,          // px corner radius — null lets the TEMPLATE decide
                                   // (liquid 22 / nebula 10 / onyx 6)
        },

        font: {
            useCDN: true,          // load 'Inter' from Google Fonts (needs internet at connect)
            family: 'Inter',       // any Google Font name; ignored if useCDN=false
        },
    },

    /* ─────────────────────────────────────────────────────────────
       BACKGROUND
       mode: 'video' | 'image' | 'slideshow' | 'gradient'
       Every mode uses LOCAL files from ui/assets/. If the configured
       file is missing or cannot be decoded, the animated gradient is
       shown instead. The SERVER media check verifies file existence;
       decoding/playback diagnostics appear in /loadingtest and F8.

       ═══ HOW TO SET UP A VIDEO BACKGROUND (step by step) ═══════════
       1. Get an .mp4 or .webm file. MP4 is a container, not a codec:
          playback depends on its video/audio codecs and the client CEF
          build. H.264 + AAC (or no audio) is a common MP4 encoding,
          but an MP4 is not guaranteed to decode on every client.
       2. If the MP4 fails to decode, convert it to WebM VP8/VP9.
          For a silent VP9 background, run this as one ffmpeg command:
            ffmpeg -i input.mp4 -c:v libvpx-vp9 -pix_fmt yuv420p
                   -b:v 0 -crf 32 -vf "scale=1920:-2,fps=30" -an background.webm
          To retain audio, replace -an with -c:a libopus -b:a 128k.
          Put background.webm in ui/assets/ and set video.src to it,
          OR keep the MP4 and set fallbackSrc: 'assets/background.webm'.
          The optional fallback is tried after all primary URL candidates
          fail. It must already exist; this setting does not convert files.
       3. Keep it short and small: a 20–60 s loop at 1080p, ~10–30 MB.
          Players download it every time they connect.
       4. ▶ PUT THE FILE IN  ui/assets/  ◀ — the folder right next to
          this config file:  oxlyn-loadingscreen/ui/assets/
          Name it without spaces or accents (background.mp4 is perfect)
          and write that exact name in  video.src  below, prefixed with
          "assets/" →  src: 'assets/background.mp4'
          (never a full disk path, never a website link)
       5. Server console:  restart dr-loadingscreen
          → [OK] confirms file existence, not decoding or playback
       6. In-game:  /loadingtest  → the HUD at the top shows
          "BACKGROUND VIDEO · assets/background.mp4 → OK 1920×1080".
          To see it on a real join, fully close FiveM and reconnect.

       "I replaced the .mp4 and players still see the old one / nothing":
         → the resource was NOT restarted after the file changed (step 5)
         → the file is not in ui/assets/ (step 4)
         → the filename in video.src does not match the file EXACTLY
           (case-sensitive on Linux hosts; "background.mp4.mp4" happens
            when Windows hides extensions)
         → the client cannot decode the file's codecs (step 1–2)
         → you tested with the OLD loading screen cached: close FiveM
           completely and reconnect
       ──────────────────────────────────────────────────────────── */
    background: {
        mode: 'video',

        video: {
            src: 'assets/background.webm', // VP8 WebM — plays in every FiveM CEF build
            fallbackSrc: 'assets/background.mp4',     // optional existing file, e.g. 'assets/background.webm' (VP8/VP9)
            sound: true,          // true = play the video's own audio track (the music player is
                                   // usually the better choice). If the browser blocks unmuted
                                   // autoplay, it starts muted and unmutes on the first click/key.
            volume: 50,            // 0–100, only when sound = true
            muteKey: 'SPACE',      // key that mutes/unmutes the video sound ('SPACE', 'M', 'F5'…) · false = off
            loop: true,
        },

        image: {
            src: 'assets/background.jpg', // file in ui/assets/ (.jpg / .png / .webp)
        },

        slideshow: {
            images: [
                'assets/shot1.jpg',
                'assets/shot2.jpg',
                'assets/shot3.jpg',
            ],
            interval: 8,           // seconds per image
            kenburns: true,        // slow cinematic zoom/pan
        },

        gradient: {
            colors: ['#080b0d', '#10272a', '#10332c', '#080b0d'], // 2–4 colors
            animated: true,
        },

        /* Layers applied on top of every background mode */
        overlay: {
            dim: 0.45,             // 0–1 dark dim (keeps text readable)
            tint: '',              // e.g. 'rgba(10,20,60,.25)' — '' disables
            vignette: true,        // darkened edges
            grain: false,          // subtle film grain
        },

        parallax: true,            // background drifts subtly with the mouse
    },

    /* ─────────────────────────────────────────────────────────────
       MUSIC PLAYER — playlist of LOCAL audio files with real sound.

       ═══ HOW TO SET IT UP (step by step) ═══════════════════════════
       1. ▶ COPY YOUR .mp3 FILES INTO  ui/assets/  ◀ — the same folder
          as the background video:  oxlyn-loadingscreen/ui/assets/
          (.ogg and .wav work too; filenames without spaces or
           accents — city_anthem.mp3, not "City Anthem (1).mp3")
       2. Add one entry per file to `playlist` below, with the name
          prefixed by "assets/" — never a full disk path or a link:
              { title: 'City Anthem', artist: 'Me', file: 'assets/city_anthem.mp3' }
          • file   → REQUIRED, must match the file in ui/assets/ exactly
          • title  → shown on the player ('' = the filename is shown)
          • artist → small line under the title (optional)
          • cover  → optional artwork, also in ui/assets/:
                     cover: 'assets/city_anthem.jpg'
       3. Server console:  restart dr-loadingscreen
       4. In-game:  /loadingtest  → the HUD lists every track as OK /
          NOT FOUND. A missing file is skipped silently for players
          (no error toast) — only you see the warning.
       Keep files reasonable (~3–8 MB per track): players download them.
       ──────────────────────────────────────────────────────────── */
    music: {
        enabled: false,
        autoplay: true,            // starts by itself (falls back to first click if the browser blocks it)
        volume: 35,                // 0–100 default volume
        shuffle: false,            // random order
        loopPlaylist: true,        // restart playlist when it ends
        visualizer: true,          // animated EQ bars while playing

        playlist: [], // Add local music before enabling playback.
    },

    /* ─────────────────────────────────────────────────────────────
       MODULES / DOCK — the glass dock at the bottom.
       Reorder or disable freely. Available: keyboard, updates,
       staff, rules.
       ──────────────────────────────────────────────────────────── */
    modules: {
        enabled: true,             // master switch — false hides the whole dock
        order: ['keyboard', 'updates', 'staff', 'rules'],
        keyboard: true,
        updates: false,
        staff: false,
        rules: true,
    },

    /* ─────────────────────────────────────────────────────────────
       KEYBOARD — the interactive keyboard panel.
       key: use key IDs like 'F1', 'E', '1', 'TAB', 'LSHIFT', 'LCTRL',
            'LALT', 'SPACE', 'ENTER', 'BACKSPACE', 'CAPS', 'HOME',
            'ARROWUP'… plus mouse: 'MOUSE1' (left), 'MOUSE2' (right),
            'MOUSE3' (middle), 'MWHEELUP', 'MWHEELDOWN', 'MOUSE4', 'MOUSE5'.
       Full ID list: ui/js/keyboard-layout.js (bottom of the file).
       Categories get automatic colors; set your own with `color`.
       ──────────────────────────────────────────────────────────── */
    keyboard: {
        showMouse: true,
        categories: [
            { id: 'general',   label: 'General',   color: '#0A84FF' },
            { id: 'phone',     label: 'Phone',     color: '#30D158' },
            { id: 'vehicle',   label: 'Vehicles',  color: '#FF9F0A' },
            { id: 'combat',    label: 'Combat',    color: '#FF453A' },
            { id: 'social',    label: 'Social',    color: '#BF5AF2' },
        ],
        binds: [
            { key: 'E',       action: 'Interact with the world',   category: 'general' },
            { key: 'TAB',     action: 'Open inventory',            category: 'general' },
            { key: 'F1',      action: 'Radial menu',               category: 'general' },
            { key: 'F2',      action: 'Emotes menu',               category: 'social' },
            { key: 'M',       action: 'Phone',                     category: 'phone' },
            { key: 'Z',       action: 'Quick settings',            category: 'general' },
            { key: 'H',       action: 'Handsup',                   category: 'social' },
            { key: 'B',       action: 'Point finger',              category: 'social' },
            { key: 'T',       action: 'Chat',                      category: 'social' },
            { key: 'Y',       action: 'Voice range',               category: 'social' },
            { key: 'L',       action: 'Lock vehicle',              category: 'vehicle' },
            { key: 'G',       action: 'Engine on / off',           category: 'vehicle' },
            { key: 'X',       action: 'Seatbelt',                  category: 'vehicle' },
            { key: 'LSHIFT',  action: 'Sprint',                    category: 'general' },
            { key: 'LALT',    action: 'Walk / eagle eye',          category: 'general' },
            { key: 'R',       action: 'Reload weapon',             category: 'combat' },
            { key: 'MOUSE2',  action: 'Aim weapon',                category: 'combat' },
            { key: 'MWHEELUP',action: 'Next weapon',               category: 'combat' },
            { key: 'F5',      action: 'Clothing menu',             category: 'general' },
            { key: 'HOME',    action: 'Scoreboard',                category: 'general' },
        ],
    },

    /* ─────────────────────────────────────────────────────────────
       UPDATES / CHANGELOG — newest first; the first entry gets the
       "LATEST" badge. types: added | improved | fixed | removed |
       balance | security
       banner: optional image in ui/assets/ shown at the top of the entry.
       ──────────────────────────────────────────────────────────── */
    updates: [
        {
            version: '2.4.0',
            date: '2026-08-01',
            title: 'Summer in the City',
            banner: '',
            changes: [
                { type: 'added',    text: 'Jet-ski rentals and beach activities at Vespucci' },
                { type: 'added',    text: 'New criminal enterprise: container smuggling' },
                { type: 'improved', text: 'Police MDT redesigned with live dispatch map' },
                { type: 'balance',  text: 'Drug sale prices rebalanced across all districts' },
                { type: 'fixed',    text: 'Garage vehicles no longer despawn on server restart' },
            ],
        },
        {
            version: '2.3.2',
            date: '2026-07-18',
            title: 'Quality of Life',
            banner: '',
            changes: [
                { type: 'improved', text: 'Inventory drag & drop is smoother' },
                { type: 'fixed',    text: 'Fixed phone calls dropping after 2 minutes' },
                { type: 'security', text: 'Hardened anti-cheat on money transactions' },
                { type: 'removed',  text: 'Removed legacy jobs menu (F9)' },
            ],
        },
    ],

    /* ─────────────────────────────────────────────────────────────
       STAFF / MEET THE TEAM — showcase cards.
       role   → big title on the card (e.g. 'CEO', 'Lead Developer')
       name   → smaller line under it (person/org name)
       image  → BIG card image (file in ui/assets/). '' shows initials instead.
       logo   → small logo top-right ('' = uses server.logo)
       color  → card accent
       ──────────────────────────────────────────────────────────── */
    staff: [
        { role: '', name: '', description: '', image: '', logo: '', color: '#42e1e7' },
        { role: '', name: '', description: '', image: '', logo: '', color: '#42e1e7' },
        { role: '', name: '', description: '', image: '', logo: '', color: '#42e1e7' },
        { role: '', name: '', description: '', image: '', logo: '', color: '#42e1e7' },
        { role: '', name: '', description: '', image: '', logo: '', color: '#42e1e7' }
    ],

    /* ─────────────────────────────────────────────────────────────
       RULES
       ──────────────────────────────────────────────────────────── */
    rules: [
        { title: 'Stay in character', text: 'Breaking character ruins scenes for everyone. Use /ooc for out-of-character talk.' },
        { title: 'No RDM / VDM', text: 'Killing or ramming players without a story reason is a bannable offense.' },
        { title: 'Value your life', text: 'Fear roleplay is mandatory — act like your life is your only one.' },
        { title: 'No metagaming', text: 'Information from Discord, streams or OOC sources cannot be used in-game.' },
        { title: 'Respect above all', text: 'Toxicity, hate speech or harassment ends your journey here instantly.' },
    ],

    /* ─────────────────────────────────────────────────────────────
       TIPS — rotating ticker under the title.
       ──────────────────────────────────────────────────────────── */
    tips: {
        enabled: true,
        interval: 6,               // seconds per tip
        list: [
            'Press E near NPCs and objects to discover interactions.',
            'Join our Discord to appeal bans and report bugs.',
            'You can rob the bank only with 4+ police officers online.',
            'Your driving license can be revoked — drive carefully.',
            'Businesses are player-owned. Ask around to get hired!',
            'Hold TAB to open your inventory and drag items to hotbar slots.',
            'Use /me and /do to enrich your roleplay scenes.',
            'Crashed your car? Call a mechanic instead of respawning it.',
            'Houses are purchasable — check the real-estate agency downtown.',
            'Talk to the taxi depot if you want a legal first job.',
            'Your phone works offline: notes, camera and contacts always available.',
            'Gangs control territories — watch the map colors before you wander.',
        ],
    },

    /* ─────────────────────────────────────────────────────────────
       SOCIALS — bottom-right glass buttons.
       icon: discord | x | instagram | tiktok | youtube | twitch |
             store | web
       If `copy` is set, clicking copies that text; otherwise it's
       just informational (loading screens can't open a browser).
       ──────────────────────────────────────────────────────────── */
    socials: [], // Add your own links.

    /* ─────────────────────────────────────────────────────────────
       PROGRESS & ENTER
       progress.style: 'liquid' (glass bar) | 'ring' (around the hero)
                       | 'minimal' (hairline at the very bottom)
       enter.mode: 'button'   → shows an ENTER button when ready
                   'keypress' → “press SPACE to enter”
                   'auto'     → closes alone after enter.autoDelay ms
       ──────────────────────────────────────────────────────────── */
    progress: {
        style: 'liquid',
        showPercent: true,
        showStages: true,          // localized stage texts while loading
        showLogLine: false,        // raw engine log line (technical, tiny)
    },

    enter: {
        mode: 'auto',              // 'auto' = closes alone when loaded (no button)
        key: 'SPACE',              // only for mode 'keypress'
        autoDelay: 1200,           // only for mode 'auto' (ms after ready)
    },

    /* ─────────────────────────────────────────────────────────────
       WIDGETS & EFFECTS
       ──────────────────────────────────────────────────────────── */
    clock: {
        enabled: true,
        format24: true,
        showDate: true,
    },

    effects: {
        particles: { enabled: true, count: 45, speed: 0.35 }, // floating glass dust
        aurora: true,              // soft moving color blobs behind the UI
        frame: true,               // thin accent corner brackets framing the screen
        sfx: { enabled: true, volume: 0.5 },                  // UI hover/click sounds (WebAudio, no files)
    },

    /* ─────────────────────────────────────────────────────────────
       TEST MODE (/loadingtest) — simulated load for previewing.
       The media check HUD at the top of the screen reports every
       configured file (video / images / music) as OK or with the
       exact reason it cannot be used.
       ──────────────────────────────────────────────────────────── */
    test: {
        duration: 110,             // seconds to go 0 → 100% (1m50s)
    },

    /* ─────────────────────────────────────────────────────────────
       ADVANCED — touch only if you know what you're doing.
       ──────────────────────────────────────────────────────────── */
    advanced: {
        maxLoadingTime: 600,       // seconds: UI-side ceiling → forces the ready state
        softReadyAfter: 8,         // seconds at ~100% without a ready signal → assume ready
    },
};
