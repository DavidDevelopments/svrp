shared_script '@adminconfig/shared/runtime.lua'
-- Quiet policy runs before framework imports and resource scripts.
shared_script 'dr_quiet_runtime.lua'

author 'Dracula'
description 'Loadingscreen for Dracula V6'
fx_version 'cerulean'
game 'gta5'
lua54 'yes'
name 'dr-loadingscreen'
version '1.2.2'

--[[ 1.2.2 — video becomes visible only after decoded playback starts.
     Slow joins keep retrying autoplay beyond the old 4 s / 30 s limits;
     source retries reset visibility and ignore stale playback callbacks.
     Media retries use plain URLs. Optional video.fallbackSrc supports a
     second local encoding (e.g. WebM) when the primary video fails.
     1.2.1 — server media check no longer dies with "bad argument #1 to
     'format' (number has no integer representation)" on lua54 when a
     file is between 1 KB and 1 MB (float division fed to '%d').
     1.2.0 — local media starts without waiting for an existence probe;
     plain resource URLs and autoplay retries were introduced. ]]

--[[ ───────────────────────────────────────────────────────────────
  DO NOT TOUCH the four lines below — each one is load-bearing:

  loadscreen                 → the actual loading screen page
  loadscreen_manual_shutdown → we decide when the screen closes
  loadscreen_cursor          → REQUIRED for the mouse cursor /
                               any clicking to work at all
  ui_page (shell page)       → REQUIRED for NUI callbacks (saved
                               layout, ready signal), the
                               /loadingtest preview and /loadingeditor
──────────────────────────────────────────────────────────────── ]]
loadscreen 'ui/index.html'
loadscreen_manual_shutdown 'yes'
loadscreen_cursor 'yes'
ui_page 'ui/uipage.html'

client_script 'client.lua'
server_script 'server.lua'

--[[ ───────────────────────────────────────────────────────────────
  FILES — everything listed here is downloaded by every player.
  Your media goes in ui/assets/ (background.mp4, *.mp3, logo.png…)
  and is covered by the two asset patterns — you never need to edit
  this list. BOTH patterns are required: on some FiveM builds
  '**/*' only matches files inside SUBFOLDERS of ui/assets/, so the
  plain 'ui/assets/*' pattern is what ships the files you drop
  directly in there.

  After adding/replacing a file:  restart dr-loadingscreen
  (the server re-scans this list on start — without a restart,
  players keep downloading the OLD file).
──────────────────────────────────────────────────────────────── ]]
files {
    'ui/index.html',
    'ui/uipage.html',
    'ui/config.js',
    'ui/locales.js',
    'ui/css/*.css',
    'ui/js/*.js',
    'ui/assets/*',
    'ui/assets/**/*',
}

--[[ Escrow: buyers can read/edit everything they need to customize —
     configuration, translations, their own media assets and the saved
     editor layout (layout.json is created at runtime by server.lua).
     NOTE: if a buyer ever reports a black loading screen caused by
     the escrow layer, add 'ui/**/*' to this list (known FiveM
     escrow + NUI edge case). ]]

-- Customer-editable settings, translations, catalogs and integration hooks.
-- Other supported files are protected when processed through Cfx Asset Escrow.
escrow_ignore {
    'ui/config.js',
    'ui/locales.js',
}

dependency '/assetpacks'


dependency 'adminconfig'

client_script '@adminconfig/client/bridge.lua'
files { 'adminconfig-bridge.js' }

dependency '/assetpacks'