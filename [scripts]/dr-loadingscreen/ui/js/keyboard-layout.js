/* ═══════════════════════════════════════════════════════════════════
   DRACULA LOADINGSCREEN — keyboard layout data (full ANSI + nav + mouse)
   ─────────────────────────────────────────────────────────────────
   Each key: { id, label, w }  — w is the width in key-units (1u).
   { sp: n } inserts a gap of n units. Row widths sum to 15u (main).
   You normally never edit this file — binds live in ui/config.js.
   ═══════════════════════════════════════════════════════════════ */

window.OXKeyboardLayout = {

    main: [
        [
            { id: 'ESC', label: 'esc' }, { sp: 1 },
            { id: 'F1', label: 'F1' }, { id: 'F2', label: 'F2' }, { id: 'F3', label: 'F3' }, { id: 'F4', label: 'F4' },
            { sp: 0.5 },
            { id: 'F5', label: 'F5' }, { id: 'F6', label: 'F6' }, { id: 'F7', label: 'F7' }, { id: 'F8', label: 'F8' },
            { sp: 0.5 },
            { id: 'F9', label: 'F9' }, { id: 'F10', label: 'F10' }, { id: 'F11', label: 'F11' }, { id: 'F12', label: 'F12' },
        ],
        [
            { id: 'GRAVE', label: '`' },
            { id: '1', label: '1' }, { id: '2', label: '2' }, { id: '3', label: '3' }, { id: '4', label: '4' },
            { id: '5', label: '5' }, { id: '6', label: '6' }, { id: '7', label: '7' }, { id: '8', label: '8' },
            { id: '9', label: '9' }, { id: '0', label: '0' },
            { id: 'MINUS', label: '-' }, { id: 'EQUALS', label: '=' },
            { id: 'BACKSPACE', label: '⌫', w: 2 },
        ],
        [
            { id: 'TAB', label: 'tab', w: 1.5 },
            { id: 'Q', label: 'Q' }, { id: 'W', label: 'W' }, { id: 'E', label: 'E' }, { id: 'R', label: 'R' },
            { id: 'T', label: 'T' }, { id: 'Y', label: 'Y' }, { id: 'U', label: 'U' }, { id: 'I', label: 'I' },
            { id: 'O', label: 'O' }, { id: 'P', label: 'P' },
            { id: 'LBRACKET', label: '[' }, { id: 'RBRACKET', label: ']' },
            { id: 'BACKSLASH', label: '\\', w: 1.5 },
        ],
        [
            { id: 'CAPS', label: 'caps', w: 1.75 },
            { id: 'A', label: 'A' }, { id: 'S', label: 'S' }, { id: 'D', label: 'D' }, { id: 'F', label: 'F' },
            { id: 'G', label: 'G' }, { id: 'H', label: 'H' }, { id: 'J', label: 'J' }, { id: 'K', label: 'K' },
            { id: 'L', label: 'L' },
            { id: 'SEMICOLON', label: ';' }, { id: 'APOSTROPHE', label: "'" },
            { id: 'ENTER', label: 'enter ⏎', w: 2.25 },
        ],
        [
            { id: 'LSHIFT', label: '⇧ shift', w: 2.25 },
            { id: 'Z', label: 'Z' }, { id: 'X', label: 'X' }, { id: 'C', label: 'C' }, { id: 'V', label: 'V' },
            { id: 'B', label: 'B' }, { id: 'N', label: 'N' }, { id: 'M', label: 'M' },
            { id: 'COMMA', label: ',' }, { id: 'PERIOD', label: '.' }, { id: 'SLASH', label: '/' },
            { id: 'RSHIFT', label: '⇧ shift', w: 2.75 },
        ],
        [
            { id: 'LCTRL', label: 'ctrl', w: 1.25 },
            { id: 'LWIN', label: '⌘', w: 1.25 },
            { id: 'LALT', label: 'alt', w: 1.25 },
            { id: 'SPACE', label: '', w: 6.25 },
            { id: 'RALT', label: 'alt', w: 1.25 },
            { id: 'FN', label: 'fn', w: 1.25 },
            { id: 'MENU', label: '☰', w: 1.25 },
            { id: 'RCTRL', label: 'ctrl', w: 1.25 },
        ],
    ],

    /* Navigation cluster — 6 rows aligned with the 6 main rows */
    nav: [
        [ { id: 'PRTSC', label: 'prt' }, { id: 'SCRLK', label: 'scr' }, { id: 'PAUSE', label: 'pse' } ],
        [ { id: 'INSERT', label: 'ins' }, { id: 'HOME', label: 'home' }, { id: 'PAGEUP', label: 'pgup' } ],
        [ { id: 'DELETE', label: 'del' }, { id: 'END', label: 'end' }, { id: 'PAGEDOWN', label: 'pgdn' } ],
        [ ],
        [ { sp: 1 }, { id: 'ARROWUP', label: '▲' }, { sp: 1 } ],
        [ { id: 'ARROWLEFT', label: '◀' }, { id: 'ARROWDOWN', label: '▼' }, { id: 'ARROWRIGHT', label: '▶' } ],
    ],

    /* Mouse — rendered as a stylised mouse figure with hot zones */
    mouse: [
        { id: 'MOUSE1', label: 'LMB' },
        { id: 'MOUSE2', label: 'RMB' },
        { id: 'MOUSE3', label: 'MMB' },
        { id: 'MWHEELUP', label: 'Wheel ▲' },
        { id: 'MWHEELDOWN', label: 'Wheel ▼' },
        { id: 'MOUSE4', label: 'M4' },
        { id: 'MOUSE5', label: 'M5' },
    ],
};

/* ─────────────────────────────────────────────────────────────────
   VALID KEY IDs for Config.keyboard.binds[].key  (quick reference)

   Function row : ESC  F1 … F12
   Number row   : GRAVE 1 2 3 4 5 6 7 8 9 0 MINUS EQUALS BACKSPACE
   Top row      : TAB Q W E R T Y U I O P LBRACKET RBRACKET BACKSLASH
   Home row     : CAPS A S D F G H J K L SEMICOLON APOSTROPHE ENTER
   Bottom row   : LSHIFT Z X C V B N M COMMA PERIOD SLASH RSHIFT
   Modifiers    : LCTRL LWIN LALT SPACE RALT FN MENU RCTRL
   Nav cluster  : PRTSC SCRLK PAUSE INSERT HOME PAGEUP DELETE END PAGEDOWN
   Arrows       : ARROWUP ARROWDOWN ARROWLEFT ARROWRIGHT
   Mouse        : MOUSE1 MOUSE2 MOUSE3 MWHEELUP MWHEELDOWN MOUSE4 MOUSE5
   ──────────────────────────────────────────────────────────────── */
