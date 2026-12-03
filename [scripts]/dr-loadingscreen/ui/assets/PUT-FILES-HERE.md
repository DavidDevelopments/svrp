# ui/assets/ — put your media files here

**This folder is the only place your media goes.** Full path on your server:

```
your-server/resources/[your-folder]/oxlyn-loadingscreen/ui/assets/
```

Then reference every file in `ui/config.js` as `assets/<filename>` — a path
relative to `ui/`, never a full `C:\…` / `/home/…` path and never a link.

```js
background: { video: { src: 'assets/background.mp4' } }   // the VIDEO
music:      { playlist: [{ file: 'assets/music1.mp3' }] }  // the MUSIC
server:     { logo: 'assets/logo.png' }                    // the LOGO
```

Only LOCAL files are supported — there is no video/music link field of any
kind, because a streaming link cannot play in the FiveM loading screen browser.

| File | Used by | Config key |
| --- | --- | --- |
| `logo.png` | server logo (example ships pre-wired) | `server.logo` |
| `staff-*.png` | team card pictures (examples included) | `staff[].image` |
| `background.mp4` | **video background** — codec/client support must be checked | `background.mode = 'video'`, `background.video.src` |
| `background.webm` | optional separately encoded VP8/VP9 fallback | `background.video.fallbackSrc` |
| `background.jpg` | image background | `background.mode = 'image'` |
| `shot1.jpg`, `shot2.jpg`, … | slideshow | `background.mode = 'slideshow'` |
| `*.mp3` (`.ogg`, `.wav`) | music player tracks | `music.playlist[].file` |
| `*.jpg` covers | optional track artwork | `music.playlist[].cover` |

## After adding or replacing ANY file

1. Server console: `restart oxlyn-loadingscreen`
   (the server re-scans the files — without this, players keep getting the
   OLD file even though you replaced it).
2. In-game: `/loadingtest` — the HUD at the top lists every file as **OK** or
   **NOT FOUND** / **can't be decoded**, with the fix.
3. To see it on a real join: fully close FiveM and reconnect (the loading
   screen is cached when you connect).

The server console also prints a **media check** on every start
(`/loadingcheck` re-runs it). Server `[OK]` confirms the file exists, not that
the client can decode or play it. Test playback in-game and on a fresh join.

## Video rules (the #1 support question)

- MP4 is a container. Playback depends on the video/audio codecs and the
  player's CEF build. H.264 + AAC (or no audio) is a common MP4 encoding,
  but is not a guarantee of support on every client.
- If the MP4 fails to decode, convert to WebM VP8/VP9. For silent VP9:
  `ffmpeg -i input.mp4 -c:v libvpx-vp9 -pix_fmt yuv420p -b:v 0 -crf 32 -vf "scale=1920:-2,fps=30" -an background.webm`
- Put the converted file here. Set `background.video.src` to
  `'assets/background.webm'`, or keep the primary MP4 and set
  `background.video.fallbackSrc: 'assets/background.webm'`.
  The fallback defaults to `''` (disabled) and runs after all primary URL
  candidates fail. It must exist already; this setting does not convert files.
- To keep the video's audio, replace `-an` with `-c:a libopus -b:a 128k`
  and set `background.video.sound: true`.
- Keep it ~10–30 MB (players download it on every connect).
- Filenames: no spaces, no accents, no apostrophes — `background.mp4`.
- Linux hosts are case-sensitive: `Background.MP4` ≠ `background.mp4`.
