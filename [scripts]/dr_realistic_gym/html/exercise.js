// This script was leaked inside at TCHub Website so check that out https://tchub.st/dashboard

/* ------------------------------------------------------------------------------------------------
   WHAT THE PLAYER IS ON

   Supplements. This lived in its own boosts.js for about an hour and that was a mistake: the file
   has to load before this one, and a cached ui.html without the script tag left every call in here
   pointing at nothing. It is one file now, because the minigame reads these numbers on every frame
   and the two were never really separate anyway.

   The countdown runs on this side rather than being pushed from Lua every second -- the server
   sends how many seconds were left when it sent the list, and this counts down from that.
------------------------------------------------------------------------------------------------ */

var GYM_BOOSTS = {
   active: [],

   // What the minigame reads. 1 means nothing is changing it, which is what it is when he is on
   // nothing at all. The extra weight in here is not used on this side -- the exercise card is
   // built in Lua and the allowance is added there, so the steppers and the prop agree.
   setup: { window: 1, staminadrain: 1, weight: 0, charge: 0 },

   stamp: 0,
   training: false
};

function gymBoostClock(seconds) {
   var left = Math.max(0, Math.round(seconds));
   var mins = Math.floor(left / 60);
   var secs = left % 60;

   if (mins > 0) {
      return mins + ":" + (secs < 10 ? "0" : "") + secs;
   }

   return secs + "s";
}

function gymActivityGain(gaindata) {
   // Running, swimming and diving pay in the open world, where there is no HUD and no card -- so
   // without this the stat quietly went up in a menu nobody had open and the player never learnt
   // the system existed. One pill, in the corner, gone in a second and a half.
   var $strip = $("#gym-activity");
   var amount = Number(gaindata.xp) || 0;

   if ($strip.length === 0 || amount <= 0) {
      return;
   }

   // Small gains keep a decimal, or a tick worth 0.4 reads as "+0" and looks like nothing landed.
   var shown = amount < 9.5 ? amount.toFixed(1) : String(Math.round(amount));

   var $pop = $('<div class="gyma-pop"><i class="fa-solid ' + gymEscape(gaindata.icon || "fa-dumbbell")
      + '"></i><span>' + gymEscape(gaindata.label || gaindata.stat) + "</span><b>+" + shown + "</b></div>");

   $strip.append($pop);

   // Three at a time. Ticks are ten seconds apart so it should never come to this, but a server
   // that has turned every one of them up gets a tidy corner rather than a column of pills.
   while ($strip.children().length > 3) {
      $strip.children().first().remove();
   }

   window.setTimeout(function () { $pop.addClass("is-on"); }, 10);
   window.setTimeout(function () { $pop.removeClass("is-on"); }, 1800);
   window.setTimeout(function () { $pop.remove(); }, 2200);
}

function gymBoostRender() {
   var strip = $("#gym-boosts");

   // Not while an exercise screen is up. The card and the HUD are what the player -- and anybody
   // recording him -- is looking at, and a row of supplement chips sitting under them is a second
   // interface in the same corner saying nothing about the set he is doing. They come back the
   // moment he is off the machine, which is when the countdown matters again.
   if (GYM_BOOSTS.training === true) {
      strip.removeClass("is-open").empty();
      return;
   }

   if (GYM_BOOSTS.active.length === 0) {
      strip.removeClass("is-open").empty();
      return;
   }

   var gone = (Date.now() - GYM_BOOSTS.stamp) / 1000;
   var html = "";
   var shown = 0;

   for (var i = 0; i < GYM_BOOSTS.active.length; i++) {
      var boost = GYM_BOOSTS.active[i];
      var left = boost.left - gone;

      if (left <= 0) {
         continue;
      }

      shown = shown + 1;

      html += '<div class="gymb-chip' + (boost.after === true ? " is-after" : "") + '">';
      html += '<i class="fa-solid ' + (boost.icon || "fa-pills") + '"></i>';
      html += '<span class="gymb-chip-name">' + gymEscape(boost.label || boost.item) + "</span>";
      html += '<span class="gymb-chip-left">' + gymBoostClock(left) + "</span>";
      html += "</div>";
   }

   if (shown === 0) {
      strip.removeClass("is-open").empty();
      return;
   }

   // is-training was toggled here and styled nowhere, so it did nothing at all. Removed rather
   // than given a look I would be guessing at: if the supplement strip should read differently
   // while a set is running, that is one rule in styles.css and the toggle comes back with it.
   strip.html(html).addClass("is-open");

   // Nothing to sit above any more -- the strip is hidden for as long as there is an exercise
   // screen on the corner it would have had to move out of the way of.
   strip.css("bottom", "");
}

function gymBoostSet(data) {
   GYM_BOOSTS.active = (data && data.active) || [];
   GYM_BOOSTS.setup = (data && data.setup) || { window: 1, staminadrain: 1, weight: 0, charge: 0 };
   GYM_BOOSTS.stamp = Date.now();

   if (EXERCISE_SESSION.running === true) {
      exerciseTune();
      exerciseDrawZone();
   }
   gymBoostRender();
}

function gymBoostCharge() {
   // The refill he is carrying, or 0. Sent with the boosts, so it is current before a set starts
   // and it goes back to 0 the moment the server hears it was spent.
   var value = Number(GYM_BOOSTS.setup ? GYM_BOOSTS.setup.charge : 0);

   if (!isFinite(value) || value <= 0) {
      return 0;
   }

   return Math.max(1, Math.min(100, value));
}

function gymBoostMultiplier(name) {
   // Read by the minigame. Anything missing or silly is "no change" rather than a broken bar.
   var value = Number(GYM_BOOSTS.setup ? GYM_BOOSTS.setup[name] : 1);

   if (!isFinite(value) || value <= 0) {
      return 1;
   }

   return Math.max(0.1, Math.min(5, value));
}

// The clock. One second is fine for a countdown and it costs nothing while the strip is empty.
setInterval(function () {
   if (GYM_BOOSTS.active.length > 0) {
      gymBoostRender();
   }
}, 1000);

var EXERCISE_FAMILIES = {
   legpress: "sync", chestpress: "press", pulldown: "press", cable: "press", leg: "press", bench: "press",
   deadlift: "lift", barbell: "lift", curlbarbell: "lift",
   pushups: "tempo", situps: "tempo", chinups: "tempo",
   thread: "cardio", cardiostairs: "cardio", bike: "cardio", rowing: "cardio",
   punchingbag: "bag", bob: "bag",
   yoga: "tempo"
};

var EXERCISE_STATE = {
   machineid: null,
   stopkey: "BACKSPACE",
   type: null,
   family: "press",
   variant: "",
   control: null,
   label: "",
   image: null,
   icon: null,
   weight: { min: 20, max: 200, step: 5, value: 60, unit: "kg" },
   speed: { min: 4, max: 18, step: 1, value: 8, unit: "km/h" },
   styles: ["punches", "kicks", "combo"],
   styleeffort: null,
   style: "punches",
   reps: 10,
   repms: 1200,
   repdelay: 120,
   energy: 8,
   stamina: { perrep: 5, permiss: 4.5, regen: 1.5 },
   pace: null,
   bag: null
};

// How much the player has left in the tank today. Filled by Lua, read by the exercise screen and by
// the stats menu, so both always agree.
var GYM_ENERGY = {
   enabled: false,
   value: 100,
   max: 100,
   min: 10
};

var EXERCISE_SESSION = {
   running: false,
   resting: false,
   rep: 0,
   stamina: 100,
   streak: 0,
   best: 0,
   misses: 0,
   stumbles: 0
};

var EXERCISE_GAME = {
   raf: null,
   repstart: 0,
   last: 0,
   phase: "idle",
   until: 0,
   sweep: 0,
   dir: 1,
   zone: 0.5,
   width: 0.2,
   speed: 0.9,
   holding: false,
   hold: 0,
   bounce: 0,
   expect: "down",
   beat: 0,
   bpm: 150,
   pulse: 0,
   foot: "a",
   side: "a",
   armed: 0,
   live: 0,
   window: 0.6,
   burst: 1,
   hits: 0,
   lastms: 0,
   bestms: 0,
   balance: 0,
   drift: 0,
   held: 0,
   block: 0,
   pace: 0,
   sentreps: 0,
   half: 0,
   lock: 0,
   zonedrift: 0,
   waittimer: null,

   // sync: two markers closing on the middle, one key each, both inside the zone and close together
   syncl: 0,
   syncr: 1,
   syncspeedl: 0.5,
   syncspeedr: 0.5,
   synchitl: 0,
   synchitr: 0,
   syncwindow: 220,

   tempowindow: 0.22,
   tempospeed: 0.62,
   paceband: 0.6,
   pacewidth: 0.16,
   pacegain: 0.16,
   pacedecay: 0.4,
   outside: 0,
   warned: false
};

/* ---------- sound ---------- */

var EXERCISE_AUDIO = null;

function exerciseAudio() {
   if (EXERCISE_AUDIO === null) {
      try {
         EXERCISE_AUDIO = new (window.AudioContext || window.webkitAudioContext)();
      } catch (e) {
         EXERCISE_AUDIO = false;
      }
   }

   return EXERCISE_AUDIO;
}

function exerciseTone(freqfrom, freqto, lengthdata, typedata, volumedata) {
   var ctx = exerciseAudio();

   if (!ctx) {
      return;
   }

   var osc = ctx.createOscillator();
   var gain = ctx.createGain();
   var now = ctx.currentTime;

   osc.type = typedata || "sine";
   osc.frequency.setValueAtTime(freqfrom, now);
   osc.frequency.exponentialRampToValueAtTime(Math.max(30, freqto), now + lengthdata);

   gain.gain.setValueAtTime(0.0001, now);
   gain.gain.exponentialRampToValueAtTime(volumedata || 0.14, now + 0.012);
   gain.gain.exponentialRampToValueAtTime(0.0001, now + lengthdata);

   osc.connect(gain);
   gain.connect(ctx.destination);
   osc.start(now);
   osc.stop(now + lengthdata + 0.02);
}

function exerciseSound(namedata) {
   if (namedata === "good") { exerciseTone(760, 1180, 0.09, "triangle", 0.13); return; }
   if (namedata === "miss") { exerciseTone(210, 96, 0.2, "sawtooth", 0.1); return; }
   if (namedata === "call") { exerciseTone(1500, 1500, 0.05, "square", 0.08); return; }
   if (namedata === "step") { exerciseTone(430, 330, 0.05, "sine", 0.07); return; }
   if (namedata === "tick") { exerciseTone(900, 900, 0.035, "square", 0.05); return; }

   if (namedata === "rest") {
      exerciseTone(620, 620, 0.1, "triangle", 0.11);
      setTimeout(function () { exerciseTone(930, 930, 0.15, "triangle", 0.11); }, 105);
   }
}

/* ---------- helpers ---------- */

function exerciseIs(namedata) {
   return EXERCISE_STATE.family === namedata;
}

function exerciseVariant(namedata) {
   return EXERCISE_STATE.variant === namedata;
}

function exerciseStamina(namedata, fallbackdata) {
   var value = Number((EXERCISE_STATE.stamina || {})[namedata]);

   if (!isFinite(value) || value < 0) {
      value = fallbackdata;
   }

   // What he drank. regen is a gain, so it is not slowed down by the same number that slows the
   // drain -- only the two costs are.
   if (namedata === "perrep" || namedata === "permiss") {
      value = value * gymBoostMultiplier("staminadrain");
   }

   return value;
}

function exerciseControl() {
   if (EXERCISE_STATE.control) {
      return EXERCISE_STATE.control;
   }

   if (exerciseIs("cardio")) { return "speed"; }
   if (exerciseIs("bag")) { return "style"; }
   if (exerciseIs("tempo") || exerciseIs("hold")) { return "none"; }

   return "weight";
}

function exerciseEffort() {
   // A machine the player sets up by picking a style has no number to read the difficulty off, so
   // it comes out of styleeffort in configs/exercises.lua. This is checked before the family,
   // because it is true of a bag and of a skipping rope alike -- the two are not the same game.
   if (exerciseControl() === "style") {
      var perstyle = EXERCISE_STATE.styleeffort || {};
      var effort = Number(perstyle[EXERCISE_STATE.style]);

      return isFinite(effort) ? Math.max(0, Math.min(1, effort)) : 0.5;
   }

   if (exerciseIs("cardio")) {
      // A cardio machine the player cannot set a speed on -- jumping jacks -- has nothing to read.
      // Falling through to EXERCISE_STATE.speed here would use whatever the last machine left in
      // it, which is a difficulty nobody chose.
      if (exerciseControl() !== "speed") {
         return 0.5;
      }

      var s = EXERCISE_STATE.speed;

      return (s.value - s.min) / Math.max(1, s.max - s.min);
   }

   if (exerciseIs("tempo") || exerciseIs("hold")) {
      return 0.5;
   }

   var w = EXERCISE_STATE.weight;

   return (w.value - w.min) / Math.max(1, w.max - w.min);
}

function exerciseArt() {
   if (EXERCISE_STATE.image === false) {
      return '<i class="fa-solid fa-dumbbell"></i>';
   }

   // Same fallback the creator's picker and the store rows use: if the file is not there, swap the
   // whole thumb for the machine's icon. An empty grey square on the card looks like a bug.
   var icon = EXERCISE_STATE.icon || "fa-dumbbell";
   var src = EXERCISE_STATE.image || "img/machines/" + EXERCISE_STATE.type + ".webp";

   return '<img src="' + src + '" alt="" onerror="this.parentNode.innerHTML = \'<i class=&quot;fa-solid ' + icon + '&quot;></i>\'"/>';
}

function exerciseValueLabel() {
   var control = exerciseControl();

   if (control === "speed") {
      return EXERCISE_STATE.speed.value + " " + EXERCISE_STATE.speed.unit;
   }

   if (control === "style") {
      return t("exercise.style" + EXERCISE_STATE.style);
   }

   if (control === "weight") {
      return EXERCISE_STATE.weight.value + " " + EXERCISE_STATE.weight.unit;
   }

   return t("exercise.bodyweight");
}

function exerciseDisplayKey(namedata) {
   var key = String(namedata || "").toUpperCase();
   var azerty = {
      "W": "Z",
      "A": "Q",
      "S": "S",
      "D": "D",
      "SPACE": "ESPACE",
      "BACK": "RETOUR",
      "BACKSPACE": "RETOUR"
   };

   return window.LANG === "fr" ? (azerty[key] || key) : key;
}

function exerciseKey(namedata) {
   return '<kbd class="gymx-key">' + exerciseDisplayKey(namedata) + "</kbd>";
}

/* ---------- setup card ---------- */

function exerciseRenderCard() {
   $("#gymx-title").text(EXERCISE_STATE.label);
   $("#gymx-art").html(exerciseArt());

   var control = exerciseControl();

   if (control === "speed") {
      $("#gymx-meta-label").text(t("exercise.speed"));
      $("#gymx-meta-value").text(EXERCISE_STATE.speed.value + " " + EXERCISE_STATE.speed.unit);
      exerciseRenderStepper("speed");
   } else if (control === "style") {
      $("#gymx-meta-label").text(t("exercise.style"));
      $("#gymx-meta-value").text(t("exercise.style" + EXERCISE_STATE.style));
      exerciseRenderStyles();
   } else if (control === "weight") {
      $("#gymx-meta-label").text(t("exercise.weight"));
      $("#gymx-meta-value").text(EXERCISE_STATE.weight.value + " " + EXERCISE_STATE.weight.unit);
      exerciseRenderStepper("weight");
   } else {
      $("#gymx-meta-label").text(t("exercise.plan"));
      $("#gymx-meta-value").text(t("exercise.repsPlan", { reps: EXERCISE_STATE.reps }));
      $("#gymx-tune").removeClass("gymx-tune-styles").html("");
   }
}

function exerciseRenderStepper(keydata) {
   var data = EXERCISE_STATE[keydata];
   var html = "";

   html += '<button class="gymx-step-btn" data-tune="' + keydata + '" data-dir="-1"><i class="fa-solid fa-minus"></i></button>';
   html += '<div class="gymx-tune-track"><span id="gymx-tune-fill"></span></div>';
   html += '<button class="gymx-step-btn" data-tune="' + keydata + '" data-dir="1"><i class="fa-solid fa-plus"></i></button>';

   $("#gymx-tune").removeClass("gymx-tune-styles").html(html);
   $("#gymx-tune-fill").css("width", ((data.value - data.min) / Math.max(1, data.max - data.min)) * 100 + "%");
}

function exerciseRenderStyles() {
   var html = "";

   for (var i = 0; i < EXERCISE_STATE.styles.length; i++) {
      var name = EXERCISE_STATE.styles[i];

      html += '<button class="gymx-style' + (name === EXERCISE_STATE.style ? " active" : "") + '" data-style="' + name + '">' + t("exercise.style" + name) + "</button>";
   }

   $("#gymx-tune").addClass("gymx-tune-styles").html(html);
}

/* ---------- hud ---------- */

function exerciseRenderRunning() {
   var session = EXERCISE_SESSION;

   $("#gymx-hud-title").text(EXERCISE_STATE.label);
   $("#gymx-hud-sub").text(exerciseValueLabel());

   // The way out, printed where the cross that could not be clicked used to be. The key works
   // whether or not there is a cursor, so it is right in both settings of mousewhiletraining.
   $("#gymx-stopkey").text(exerciseDisplayKey(EXERCISE_STATE.stopkey || "BACKSPACE"));
   $("#gymx-stoplabel").text(t("exercise.stopHint"));
   $("#gymx-hud-art").html(exerciseArt());
   $("#gymx-stamina").css("width", session.stamina + "%");

   if (exerciseIs("cardio")) {
      $("#gymx-count-value").text((session.rep / 100).toFixed(2) + " km");
      $("#gymx-count-label").text(t("exercise.distance"));
   } else {
      $("#gymx-count-value").text(session.rep + " / " + EXERCISE_STATE.reps);
      $("#gymx-count-label").text(t("exercise.reps"));
   }
}

function exerciseFlash(classdata, textdata) {
   var $flash = $("#gymx-flash");

   $flash.removeClass("is-good is-bad").addClass(classdata).text(textdata).addClass("is-on");

   setTimeout(function () { $flash.removeClass("is-on"); }, 400);
}

/* ---------- layouts ---------- */

function exerciseGameLayout() {
   if (exerciseIs("lift")) {
      return '<div class="gymx-lift"><div class="gymx-lift-band" id="gymx-lift-band"></div><div class="gymx-lift-fill" id="gymx-lift-fill"></div></div>';
   }

   if (exerciseIs("tempo")) {
      // The pads say what the body is doing, not which way the dot is going. On a chin up "down"
      // first is simply wrong: he pulls himself up and then lowers back down.
      var downlabel = exerciseVariant("pull") ? t("exercise.padLower") : t("exercise.down");
      var uplabel = exerciseVariant("pull") ? t("exercise.padPull") : t("exercise.up");

      return '<div class="gymx-two">' +
         '<div class="gymx-two-pad" data-end="down" id="gymx-pad-down"><kbd class="gymx-key">' + exerciseDisplayKey("S") + '</kbd><span>' + downlabel + "</span></div>" +
         '<div class="gymx-two-track">' +
         '<div class="gymx-two-zone" id="gymx-two-zone-down"></div>' +
         '<div class="gymx-two-zone" id="gymx-two-zone-up"></div>' +
         '<div class="gymx-two-dot" id="gymx-two-dot"></div>' +
         "</div>" +
         '<div class="gymx-two-pad" data-end="up" id="gymx-pad-up"><kbd class="gymx-key">' + exerciseDisplayKey("W") + '</kbd><span>' + uplabel + "</span></div>" +
         "</div>";
   }

   if (exerciseIs("sync")) {
      return '<div class="gymx-two gymx-sync">' +
         '<div class="gymx-two-pad" id="gymx-sync-pad-l"><kbd class="gymx-key">' + exerciseDisplayKey("A") + '</kbd><span>' + t("exercise.syncLeft") + "</span></div>" +
         '<div class="gymx-two-track">' +
         '<div class="gymx-sync-zone" id="gymx-sync-zone"></div>' +
         '<div class="gymx-sync-dot is-left" id="gymx-sync-dot-l"></div>' +
         '<div class="gymx-sync-dot is-right" id="gymx-sync-dot-r"></div>' +
         "</div>" +
         '<div class="gymx-two-pad" id="gymx-sync-pad-r"><kbd class="gymx-key">' + exerciseDisplayKey("D") + '</kbd><span>' + t("exercise.syncRight") + "</span></div>" +
         "</div>" +
         '<div class="gymx-run-info"><span id="gymx-sync-stat"></span></div>';
   }

   if (exerciseIs("cardio")) {
      return '<div class="gymx-pace">' +
         '<div class="gymx-run-foot" id="gymx-foot-a"><kbd class="gymx-key">' + exerciseDisplayKey("A") + '</kbd></div>' +
         '<div class="gymx-pace-track">' +
         '<div class="gymx-pace-band" id="gymx-pace-band"></div>' +
         '<div class="gymx-pace-fill" id="gymx-pace-fill"></div>' +
         '<div class="gymx-pace-mark" id="gymx-pace-mark"></div>' +
         "</div>" +
         '<div class="gymx-run-foot" id="gymx-foot-d"><kbd class="gymx-key">' + exerciseDisplayKey("D") + '</kbd></div>' +
         "</div>" +
         '<div class="gymx-run-info"><span id="gymx-run-bpm"></span><span class="gymx-stumbles" id="gymx-stumbles"></span></div>';
   }

   if (exerciseIs("bag")) {
      var sides = EXERCISE_STATE.style === "combo"
         ? [["a", exerciseDisplayKey("A")], ["s", exerciseDisplayKey("S")], ["d", exerciseDisplayKey("D")]]
         : [["a", exerciseDisplayKey("A")], ["d", exerciseDisplayKey("D")]];
      var html = "";

      for (var i = 0; i < sides.length; i++) {
         html += '<div class="gymx-side" id="gymx-side-' + sides[i][0] + '"><kbd class="gymx-key">' + sides[i][1] + "</kbd></div>";
      }

      return '<div class="gymx-sides" id="gymx-sides">' + html + "</div>" +
         '<div class="gymx-run-info"><span id="gymx-react-stat"></span></div>';
   }

   if (exerciseIs("hold")) {
      return '<div class="gymx-balance"><div class="gymx-balance-zone"></div><div class="gymx-balance-needle" id="gymx-balance-needle"></div></div>' +
         '<div class="gymx-balance-hold"><div class="gym-meter"><span id="gymx-balance-fill"></span></div></div>';
   }

   return '<div class="gymx-bar"><div class="gymx-bar-zone" id="gymx-bar-zone"></div><div class="gymx-bar-marker" id="gymx-bar-marker"></div></div>';
}

function exerciseHintText() {
   if (exerciseIs("lift")) {
      if (exerciseVariant("lockout")) { return t("exercise.hintLockout", { key: exerciseKey("SPACE") }); }
      if (exerciseVariant("grip")) { return t("exercise.hintGrip", { key: exerciseKey("SPACE") }); }

      return t("exercise.hintLift", { key: exerciseKey("SPACE") });
   }

   if (exerciseIs("tempo")) {
      // One sentence for both ways round. The old one talked the player through a movement he
      // cannot see instead of the dot and the two pads he is actually looking at, and on a chin up
      // it named the two halves in the wrong order.
      if (exerciseVariant("pull")) { return t("exercise.hintPull", { down: exerciseKey("S"), up: exerciseKey("W") }); }

      return t("exercise.hintTempo", { down: exerciseKey("S"), up: exerciseKey("W") });
   }
   if (exerciseIs("sync")) { return t("exercise.hintSync", { left: exerciseKey("A"), right: exerciseKey("D") }); }
   if (exerciseIs("cardio")) { return t("exercise.hintCardio", { left: exerciseKey("A"), right: exerciseKey("D") }); }
   if (exerciseIs("bag")) { return t("exercise.hintBag"); }
   if (exerciseIs("hold")) { return t("exercise.hintHold", { left: exerciseKey("A"), right: exerciseKey("D") }); }

   if (exerciseVariant("double")) { return t("exercise.hintDouble", { key: exerciseKey("SPACE") }); }
   if (exerciseVariant("drift")) { return t("exercise.hintDrift", { key: exerciseKey("SPACE") }); }
   if (exerciseVariant("shrink")) { return t("exercise.hintShrink", { key: exerciseKey("SPACE") }); }

   return t("exercise.hintPress", { key: exerciseKey("SPACE") });
}

/* ---------- arming ---------- */

function exerciseMultiplier(valuedata) {
   // A multiplier out of a config file. Zero or a negative number would make a minigame
   // unwinnable, so anything silly falls back to the default.
   var number = Number(valuedata);

   if (!isFinite(number) || number <= 0) {
      return 1;
   }

   return Math.max(0.2, Math.min(4, number));
}

function exerciseTune() {
   var effort = exerciseEffort();

   // Anything that makes the target easier to hit -- pre workout, and a little from testosterone.
   // It only ever widens what he has to hit, it never slows anything down, so the machine still
   // feels like the machine.
   var focus = gymBoostMultiplier("window");

   EXERCISE_GAME.width = (0.3 - effort * 0.17) * focus;
   EXERCISE_GAME.speed = 0.6 + effort * 0.95;
   EXERCISE_GAME.window = (0.62 - effort * 0.16) * focus;
   EXERCISE_GAME.bpm = 96 + Math.round(effort * 74);

   // The dot has to be catchable. A window of 0.22 at a speed of 0.62 is about a third of a second
   // to react in, which is fair, and both ends of it are drawn on the track so nothing is guessed.
   EXERCISE_GAME.tempowindow = (0.22 - effort * 0.06) * focus;
   EXERCISE_GAME.tempospeed = 0.62 + effort * 0.3;

   // Sync: the heavier it is set, the faster the two sides close and the tighter the two presses
   // have to land together. The zone stays wide enough to see, the difficulty is in the pair.
   EXERCISE_GAME.syncbase = 0.42 + effort * 0.34;
   EXERCISE_GAME.syncwidth = (0.26 - effort * 0.09) * focus;

   // Grip: how fast the bar slides out of your hands while you are holding it. Heavier slips
   // faster, which is the one thing everybody already knows about heavy weights.
   EXERCISE_GAME.gripslip = 0.10 + effort * 0.26;

   // Cardio is about holding a pace, not about hitting a beat. The faster the machine is set, the
   // higher the pace has to sit and the narrower the band gets, but nothing here asks for timing
   // down to the millisecond.
   // Every cardio machine can be tuned on its own in configs/exercises.lua, a rowing stroke is
   // slower and heavier than a treadmill step even at the same setting.
   var pace = EXERCISE_STATE.pace || {};

   EXERCISE_GAME.paceband = 0.45 + effort * 0.42;
   EXERCISE_GAME.pacewidth = (0.24 - effort * 0.07) * exerciseMultiplier(pace.window) * focus;
   EXERCISE_GAME.pacegain = 0.23 * exerciseMultiplier(pace.gain);
   EXERCISE_GAME.pacedecay = (0.30 + effort * 0.44) * exerciseMultiplier(pace.decay);
}

function exerciseDrawZone() {
   var width = exerciseZoneWidth();

   $("#gymx-bar-zone").css("left", (EXERCISE_GAME.zone - width / 2) * 100 + "%").css("width", width * 100 + "%");
   $("#gymx-lift-band").css("bottom", (EXERCISE_GAME.zone - EXERCISE_GAME.width / 2) * 100 + "%").css("height", EXERCISE_GAME.width * 100 + "%");
}

function exerciseNewZone() {
   if (exerciseVariant("grip") === true) {
      // The bar starts up where you have to get it to, and from the moment you take the weight it
      // starts sliding down out of your hands. There is nothing random about where it begins --
      // the whole rep is the race against it, and a random start would only make that unfair.
      EXERCISE_GAME.zone = 0.74;
      EXERCISE_GAME.slipped = false;

      $("#gymx-lift-band").removeClass("is-slipping");

      exerciseDrawZone();

      return;
   }

   EXERCISE_GAME.zone = 0.16 + Math.random() * 0.68;

   exerciseDrawZone();
}

function exerciseBagSettings() {
   var tune = EXERCISE_STATE.bag || {};
   var gap = exerciseMultiplier(tune.gap);
   var window = exerciseMultiplier(tune.window);
   var base;

   if (EXERCISE_STATE.style === "kicks") {
      base = { min: 0.85, max: 2.1, window: 0.56, burst: 1 };
   } else if (EXERCISE_STATE.style === "combo") {
      base = { min: 0.65, max: 1.6, window: 0.58, burst: Math.max(2, Math.round(3 * exerciseMultiplier(tune.burst))) };
   } else {
      base = { min: 0.5, max: 1.5, window: 0.64, burst: 1 };
   }

   // A body bag hits back quicker than a hanging bag, that difference lives in the config.
   base.min = base.min * gap;
   base.max = base.max * gap;
   base.window = base.window * window * gymBoostMultiplier("window");

   return base;
}

function exerciseBagArm(nowdata, burstdata) {
   var cfg = exerciseBagSettings();
   var sides = EXERCISE_STATE.style === "combo" ? ["a", "s", "d"] : ["a", "d"];
   var wait = burstdata === true ? 0.2 + Math.random() * 0.28 : cfg.min + Math.random() * (cfg.max - cfg.min);

   EXERCISE_GAME.side = sides[Math.floor(Math.random() * sides.length)];
   EXERCISE_GAME.armed = nowdata + wait * 1000;
   EXERCISE_GAME.live = 0;
   EXERCISE_GAME.window = cfg.window - exerciseEffort() * 0.12;

   if (burstdata !== true) {
      EXERCISE_GAME.burst = cfg.burst;
      EXERCISE_GAME.hits = 0;
   }

   exerciseRenderBag();
}

function exerciseRenderBag(msdata) {
   $(".gymx-side").removeClass("is-live");

   if (EXERCISE_GAME.live > 0) {
      $("#gymx-side-" + EXERCISE_GAME.side).addClass("is-live");
   }

   if (msdata) {
      EXERCISE_GAME.lastms = msdata;

      if (!EXERCISE_GAME.bestms || msdata < EXERCISE_GAME.bestms) {
         EXERCISE_GAME.bestms = msdata;
      }
   }

   var stat = t("exercise.statLast") + " " + (EXERCISE_GAME.lastms ? EXERCISE_GAME.lastms + " ms" : "â€”");

   if (EXERCISE_GAME.bestms) {
      stat = stat + "  Â·  " + t("exercise.statBest") + " " + EXERCISE_GAME.bestms + " ms";
   }

   if (EXERCISE_GAME.burst > 1) {
      stat = stat + "  Â·  " + EXERCISE_GAME.hits + "/" + EXERCISE_GAME.burst;
   }

   $("#gymx-react-stat").text(stat);
}

function exercisePaceScale() {
   return 1.35;
}

function exerciseInPace() {
   return Math.abs(EXERCISE_GAME.pace - EXERCISE_GAME.paceband) <= EXERCISE_GAME.pacewidth;
}

function exerciseRenderFoot() {
   $(".gymx-run-foot").removeClass("is-next");
   $("#gymx-foot-" + EXERCISE_GAME.foot).addClass("is-next");

   var scale = exercisePaceScale();
   var low = Math.max(0, EXERCISE_GAME.paceband - EXERCISE_GAME.pacewidth) / scale;
   var high = Math.min(scale, EXERCISE_GAME.paceband + EXERCISE_GAME.pacewidth) / scale;
   var pace = Math.max(0, Math.min(1, EXERCISE_GAME.pace / scale));
   var inside = exerciseInPace();

   $("#gymx-pace-band").css("left", low * 100 + "%").css("width", Math.max(0, high - low) * 100 + "%");
   $("#gymx-pace-fill").css("width", pace * 100 + "%");
   $("#gymx-pace-mark").css("left", pace * 100 + "%");
   $(".gymx-pace-track").toggleClass("is-good", inside).toggleClass("is-bad", !inside && EXERCISE_GAME.warned === true);

   $("#gymx-run-bpm").text(inside
      ? t("exercise.paceGood")
      : (EXERCISE_GAME.pace > EXERCISE_GAME.paceband ? t("exercise.paceFast") : t("exercise.paceSlow")));

   var dots = "";

   for (var i = 0; i < 3; i++) {
      dots += '<span class="gymx-stumble' + (i < EXERCISE_SESSION.stumbles ? " is-on" : "") + '"></span>';
   }

   $("#gymx-stumbles").html(dots);
}

function exerciseArm() {
   EXERCISE_GAME.phase = "active";
   EXERCISE_GAME.sentreps = 0;
   EXERCISE_GAME.pace = EXERCISE_GAME.paceband;
   EXERCISE_GAME.outside = 0;
   EXERCISE_GAME.warned = false;
   EXERCISE_GAME.sweep = 0;
   EXERCISE_GAME.dir = 1;
   EXERCISE_GAME.hold = 0;
   EXERCISE_GAME.holding = false;
   EXERCISE_GAME.bounce = 0;
   EXERCISE_GAME.half = 0;
   EXERCISE_GAME.lock = 0;
   EXERCISE_GAME.slipped = false;
   EXERCISE_GAME.zonedrift = (Math.random() < 0.5 ? -1 : 1) * (0.16 + exerciseEffort() * 0.2);

   if (exerciseIs("tempo")) {
      exerciseTempoReset();
   }

   if (exerciseIs("sync")) {
      exerciseSyncReset();
   }

   $("#gymx-game").removeClass("is-cooldown");

   if (exerciseIs("bag")) {
      exerciseBagArm(window.performance.now(), false);
   } else if (exerciseIs("cardio")) {
      exerciseRenderFoot();
   } else if (exerciseIs("tempo")) {
      $("#gymx-two-zone-down").css("left", "0%").css("width", EXERCISE_GAME.tempowindow * 100 + "%");
      $("#gymx-two-zone-up").css("left", (1 - EXERCISE_GAME.tempowindow) * 100 + "%").css("width", EXERCISE_GAME.tempowindow * 100 + "%");
   } else if (!exerciseIs("hold") && !exerciseIs("sync")) {
      // Sync has already placed its own zone in the middle. Handing it to the general one would
      // move it somewhere random, and the whole game is that both sides meet in the same place.
      exerciseNewZone();
   }
}

/* ---------- loop ---------- */

function exerciseTick(now) {
   // THE LOOP IS WRAPPED, AND THIS IS THE ONLY REASON WHY.
   //
   // requestAnimationFrame does not survive a throw: the loop re-arms itself at the end of the
   // body, so a single thrown line anywhere in it means the frame after never happens. The set
   // then sits there -- running on this side, running on the game's side, the machine still in its
   // animation -- with nothing counting reps and nothing anywhere noticing. setInterval would have
   // carried on; this does not.
   //
   // So it is caught here and reported, the same way the card and the list already report.
   try {
      exerciseTickBody(now);
   } catch (err) {
      window.cancelAnimationFrame(EXERCISE_GAME.raf);

      EXERCISE_SESSION.running = false;
      EXERCISE_SESSION.resting = false;

      $("#gymx-root").removeClass("is-open");
      $("#gymx-hud").removeClass("is-open");

      gymSendNui("gymx_failed", {
         error: (err && err.message) || String(err),
         where: "tick"
      });
   }
}

function exerciseTickBody(now) {
   if (EXERCISE_SESSION.running !== true) {
      return;
   }

   var delta = EXERCISE_GAME.last === 0 ? 0 : (now - EXERCISE_GAME.last) / 1000;

   EXERCISE_GAME.last = now;

   // A frame that took longer than a tenth of a second is counted as a tenth of a second.
   //
   // Not for smoothness -- for fairness. Every game in here moves by delta, so a hitch of a second
   // and a half (a texture streaming in, alt tabbing, a big scene loading) advances a whole rep in
   // one frame: the two sync markers teleport straight past the zone and the rep is missed before
   // it was ever drawn. From the player's side that is the markers "bugging out", and there is
   // nothing he could have done differently.
   //
   // Below ten frames a second the games run in slow motion instead of skipping. That is the right
   // way round: a stutter should cost you nothing, not a rep.
   if (delta > 0.1) {
      delta = 0.1;
   }

   if (EXERCISE_GAME.phase === "rep") {
      var left = EXERCISE_GAME.until - now;

      EXERCISE_SESSION.stamina = Math.min(100, EXERCISE_SESSION.stamina + delta * exerciseStamina("regen", 1.5));
      $("#gymx-stamina").css("width", EXERCISE_SESSION.stamina + "%");
      $("#gymx-cooldown").css("width", Math.max(0, 1 - left / exerciseRepWait(EXERCISE_STATE.repms)) * 100 + "%");

      if (left <= 0) {
         if (EXERCISE_SESSION.rep >= EXERCISE_STATE.reps) {
            exerciseRest();
            return;
         }
         exerciseArm();
      }

      EXERCISE_GAME.raf = window.requestAnimationFrame(exerciseTick);
      return;
   }

   if (exerciseIs("lift")) {
      var locked = exerciseVariant("lockout") === true
         && EXERCISE_GAME.holding === true
         && Math.abs(EXERCISE_GAME.hold - EXERCISE_GAME.zone) <= EXERCISE_GAME.width / 2;

      if (locked === true) {
         // The bar is locked out at the top, it stops climbing so it can actually be held there.
      } else if (EXERCISE_GAME.holding === true) {
         EXERCISE_GAME.hold = Math.min(1.12, EXERCISE_GAME.hold + delta * EXERCISE_GAME.speed);
      } else {
         EXERCISE_GAME.hold = Math.max(0, EXERCISE_GAME.hold - delta * 1.9);
      }

      if (exerciseVariant("grip") === true && EXERCISE_GAME.holding === true) {
         EXERCISE_GAME.zone = EXERCISE_GAME.zone - delta * EXERCISE_GAME.gripslip;

         var floor = EXERCISE_GAME.width / 2;

         if (EXERCISE_GAME.zone <= floor) {
            // It got away from him. Nothing to release into any more.
            EXERCISE_GAME.holding = false;
            EXERCISE_GAME.hold = 0;
            EXERCISE_GAME.slipped = true;

            exerciseFlash("is-bad", t("exercise.slipped"));
            exerciseMissRep();
            exerciseNewZone();
         } else {
            // Low enough that he is about to lose it.
            $("#gymx-lift-band").toggleClass("is-slipping", EXERCISE_GAME.zone < 0.34);

            exerciseDrawZone();
         }
      }

      if (exerciseVariant("lockout") === true) {
         if (EXERCISE_GAME.holding === true && Math.abs(EXERCISE_GAME.hold - EXERCISE_GAME.zone) <= EXERCISE_GAME.width / 2) {
            EXERCISE_GAME.lock = Math.min(1.4, EXERCISE_GAME.lock + delta * 2.2);
         } else {
            EXERCISE_GAME.lock = 0;
         }

         $("#gymx-lift-band").toggleClass("is-locked", EXERCISE_GAME.lock >= 1);
      }

      $("#gymx-lift-fill").css("height", Math.min(1, EXERCISE_GAME.hold) * 100 + "%");
   } else if (exerciseIs("tempo")) {
      EXERCISE_GAME.bounce = EXERCISE_GAME.bounce + delta * EXERCISE_GAME.tempospeed * EXERCISE_GAME.dir;

      if (EXERCISE_GAME.bounce > 1.12) {
         exerciseFlash("is-bad", t("exercise.offTempo"));
         exerciseMissRep();
         exerciseTempoReset();
      }

      if (EXERCISE_GAME.bounce < -0.12) {
         exerciseFlash("is-bad", t("exercise.offTempo"));
         exerciseMissRep();
         exerciseTempoReset();
      }

      $("#gymx-two-dot").css("left", Math.max(0, Math.min(1, EXERCISE_GAME.bounce)) * 100 + "%");
      $("#gymx-pad-down").toggleClass("is-next", EXERCISE_GAME.expect === "down");
      $("#gymx-pad-up").toggleClass("is-next", EXERCISE_GAME.expect === "up");
      $("#gymx-two-zone-down").toggleClass("is-next", EXERCISE_GAME.expect === "down");
      $("#gymx-two-zone-up").toggleClass("is-next", EXERCISE_GAME.expect === "up");
   } else if (exerciseIs("sync")) {
      // A side that has been caught stops where it was caught, so you can see what you did while
      // the other one is still coming.
      if (EXERCISE_GAME.synchitl === 0) {
         EXERCISE_GAME.syncl = EXERCISE_GAME.syncl + delta * EXERCISE_GAME.syncspeedl;
      }

      if (EXERCISE_GAME.synchitr === 0) {
         EXERCISE_GAME.syncr = EXERCISE_GAME.syncr - delta * EXERCISE_GAME.syncspeedr;
      }

      var halfzone = EXERCISE_GAME.width / 2;
      var gonel = EXERCISE_GAME.synchitl === 0 && EXERCISE_GAME.syncl > EXERCISE_GAME.zone + halfzone;
      var goner = EXERCISE_GAME.synchitr === 0 && EXERCISE_GAME.syncr < EXERCISE_GAME.zone - halfzone;

      if (gonel === true || goner === true) {
         exerciseSyncMiss(t("exercise.syncOff"));
      } else {
         $("#gymx-sync-dot-l").css("left", Math.max(0, Math.min(1, EXERCISE_GAME.syncl)) * 100 + "%");
         $("#gymx-sync-dot-r").css("left", Math.max(0, Math.min(1, EXERCISE_GAME.syncr)) * 100 + "%");

         $("#gymx-sync-pad-l").toggleClass("is-next", EXERCISE_GAME.synchitl === 0 && exerciseSyncInZone(EXERCISE_GAME.syncl));
         $("#gymx-sync-pad-r").toggleClass("is-next", EXERCISE_GAME.synchitr === 0 && exerciseSyncInZone(EXERCISE_GAME.syncr));
      }
   } else if (exerciseIs("cardio")) {
      EXERCISE_GAME.pace = Math.max(0, EXERCISE_GAME.pace - delta * EXERCISE_GAME.pacedecay);

      if (exerciseInPace() === true) {
         EXERCISE_GAME.outside = 0;
         EXERCISE_GAME.warned = false;

         // Every second at the right pace counts, exactly like a rep on the other machines.
         EXERCISE_SESSION.rep = EXERCISE_SESSION.rep + delta * (1 + exerciseEffort() * 0.9);
         exerciseDrain(delta * exerciseStamina("perrep", 1.6) * (1 + exerciseEffort() * 2));

         while (EXERCISE_GAME.sentreps < Math.floor(EXERCISE_SESSION.rep)) {
            EXERCISE_GAME.sentreps = EXERCISE_GAME.sentreps + 1;

            gymSendNui("gymx_rep", {
               machineid: EXERCISE_STATE.machineid,
               clean: true,
               streak: EXERCISE_SESSION.streak
            });
         }

         if (EXERCISE_SESSION.rep >= EXERCISE_STATE.reps) {
            exerciseRenderFoot();
            exerciseRenderRunning();
            exerciseRest();

            return;
         }
      } else {
         EXERCISE_GAME.outside = EXERCISE_GAME.outside + delta;
         exerciseDrain(delta * exerciseStamina("perrep", 1.6) * 0.4);

         if (EXERCISE_GAME.outside > 0.9 && EXERCISE_GAME.warned !== true) {
            EXERCISE_GAME.warned = true;

            exerciseFlash("is-bad", EXERCISE_GAME.pace > EXERCISE_GAME.paceband ? t("exercise.paceFast") : t("exercise.paceSlow"));
            exerciseSound("tick");
         }

         if (EXERCISE_GAME.outside > 2.2) {
            EXERCISE_GAME.outside = 0;
            EXERCISE_GAME.warned = false;

            // Put the pace back on the edge of the band so a stumble is something you can run off.
            EXERCISE_GAME.pace = EXERCISE_GAME.pace > EXERCISE_GAME.paceband
               ? EXERCISE_GAME.paceband + EXERCISE_GAME.pacewidth * 0.8
               : Math.max(0, EXERCISE_GAME.paceband - EXERCISE_GAME.pacewidth * 0.8);

            if (exerciseStumble(t("exercise.lostPace")) === true) {
               return;
            }
         }
      }

      exerciseRenderFoot();
      exerciseRenderRunning();
   } else if (exerciseIs("bag")) {
      if (EXERCISE_GAME.live === 0 && now >= EXERCISE_GAME.armed) {
         EXERCISE_GAME.live = now;
         exerciseSound("call");
         exerciseRenderBag();
      } else if (EXERCISE_GAME.live > 0 && now - EXERCISE_GAME.live > EXERCISE_GAME.window * 1000) {
         exerciseFlash("is-bad", t("exercise.tooSlow"));
         exerciseMissRep();

         if (EXERCISE_SESSION.running === true) {
            exerciseBagArm(now, false);
         }
      }
   } else if (exerciseIs("hold")) {
      EXERCISE_GAME.drift = EXERCISE_GAME.drift + (Math.random() - 0.5) * delta * 2.8;
      EXERCISE_GAME.drift = Math.max(-0.8, Math.min(0.8, EXERCISE_GAME.drift));
      EXERCISE_GAME.balance = Math.max(-1, Math.min(1, EXERCISE_GAME.balance + EXERCISE_GAME.drift * delta));

      $("#gymx-balance-needle").css("left", (EXERCISE_GAME.balance * 0.5 + 0.5) * 100 + "%");

      if (Math.abs(EXERCISE_GAME.balance) < 0.22) {
         EXERCISE_GAME.held = EXERCISE_GAME.held + delta;
         exerciseDrain(delta * exerciseStamina("perrep", 1.5));
      } else {
         EXERCISE_GAME.held = Math.max(0, EXERCISE_GAME.held - delta * 1.4);
      }

      $("#gymx-balance-fill").css("width", Math.min(1, EXERCISE_GAME.held / 3) * 100 + "%");

      if (EXERCISE_GAME.held >= 3) {
         EXERCISE_GAME.held = 0;
         EXERCISE_GAME.balance = 0;
         EXERCISE_GAME.drift = 0;
         exerciseGoodRep();
      } else if (Math.abs(EXERCISE_GAME.balance) >= 1) {
         EXERCISE_GAME.held = 0;
         EXERCISE_GAME.balance = 0;
         EXERCISE_GAME.drift = 0;
         exerciseFlash("is-bad", t("exercise.lostBalance"));
         exerciseMissRep();
      }
   } else {
      EXERCISE_GAME.sweep = EXERCISE_GAME.sweep + delta * EXERCISE_GAME.speed * EXERCISE_GAME.dir;

      if (EXERCISE_GAME.sweep > 1) { EXERCISE_GAME.sweep = 1; EXERCISE_GAME.dir = -1; }
      if (EXERCISE_GAME.sweep < 0) { EXERCISE_GAME.sweep = 0; EXERCISE_GAME.dir = 1; }

      $("#gymx-bar-marker").css("left", EXERCISE_GAME.sweep * 100 + "%");

      if (exerciseVariant("drift") === true) {
         // The cable never sits still, the zone slides while you are chasing it.
         EXERCISE_GAME.zone = EXERCISE_GAME.zone + delta * EXERCISE_GAME.zonedrift;

         if (EXERCISE_GAME.zone > 0.86) { EXERCISE_GAME.zone = 0.86; EXERCISE_GAME.zonedrift = -EXERCISE_GAME.zonedrift; }
         if (EXERCISE_GAME.zone < 0.14) { EXERCISE_GAME.zone = 0.14; EXERCISE_GAME.zonedrift = -EXERCISE_GAME.zonedrift; }

         exerciseDrawZone();
      } else if (exerciseVariant("shrink") === true) {
         exerciseDrawZone();
      }
   }

   EXERCISE_GAME.raf = window.requestAnimationFrame(exerciseTick);
}

/* ---------- reps ---------- */

function exerciseDrain(amount) {
   EXERCISE_SESSION.stamina = Math.max(0, EXERCISE_SESSION.stamina - amount);

   if (EXERCISE_SESSION.stamina <= 0) {
      // THE BOTTLE HE DRANK BEFORE THE SET, SPENDING ITSELF.
      //
      // A set always starts on a full bar, so drinking water beforehand had nothing to top up, and
      // drinking it during a set is not something a player can do -- this page has the keyboard and
      // the mouse for the whole set. So the refill is carried instead, and this is the moment it is
      // for: the bar has just reached zero and the set is about to end.
      //
      // Spent here rather than asked for. The stamina bar has always lived on this side, and going
      // to the server for permission would end the set while the answer was in flight.
      if (EXERCISE_GAME.charged !== true && gymBoostCharge() > 0) {
         EXERCISE_GAME.charged = true;

         EXERCISE_SESSION.stamina = Math.min(100, gymBoostCharge());
         GYM_BOOSTS.setup.charge = 0;

         exerciseFlash("is-good", t("exercise.staminaBack"));
         exerciseSound("rest");
         exerciseRenderRunning();

         gymSendNui("gymx_charge", {});

         return;
      }

      exerciseFlash("is-bad", t("exercise.spent"));
      exerciseStop("spent");
   }
}

function exerciseGoodRep() {
   var session = EXERCISE_SESSION;

   session.rep = session.rep + 1;
   session.streak = session.streak + 1;

   if (session.streak > session.best) {
      session.best = session.streak;
   }

   // The rep is reported first, the drain right after it can end the session and the last clean
   // rep of a session still has to count.
   gymSendNui("gymx_rep", { machineid: EXERCISE_STATE.machineid, clean: true, streak: session.streak });

   exerciseDrain(exerciseStamina("perrep", 5) * (0.7 + exerciseEffort() * 0.9));
   exerciseFlash("is-good", t("exercise.good"));
   exerciseSound("good");
   exerciseRenderRunning();

   if (EXERCISE_SESSION.running !== true) {
      return;
   }

   // Let the final rep finish its animation before showing the completed set.
   exerciseCooldown();
}

function exerciseMissRep() {
   EXERCISE_SESSION.streak = 0;
   EXERCISE_SESSION.misses = EXERCISE_SESSION.misses + 1;
   EXERCISE_GAME.block = window.performance.now() + 420;

   exerciseDrain(exerciseStamina("permiss", 4.5) * (0.8 + exerciseEffort() * 0.7));
   exerciseSound("miss");
   gymSendNui("gymx_rep", { machineid: EXERCISE_STATE.machineid, clean: false, streak: 0 });
   exerciseRenderRunning();
}

function exerciseRepWait(repms) {
   // How long the minigame stays locked after a rep: the length of the clip, plus the margin the
   // machine itself holds the animation for. Waiting only repms let the next rep land while the ped
   // was still finishing the last one, and starting a rep restarts the clip -- so every rep cut the
   // one before it. Barely visible on a bench press, very visible on anything with a rhythm.
   var wait = Number(repms);

   if (!isFinite(wait) || wait <= 0) {
      wait = EXERCISE_STATE.repms;
   }

   return wait + (Number(EXERCISE_STATE.repdelay) || 0);
}

function exerciseCooldown() {
   EXERCISE_GAME.phase = "rep";
   // Kept so the wait can be corrected if the game tells us this rep's clip is a different length.
   EXERCISE_GAME.repstart = window.performance.now();
   EXERCISE_GAME.until = EXERCISE_GAME.repstart + exerciseRepWait(EXERCISE_STATE.repms);

   $("#gymx-game").addClass("is-cooldown");
   $("#gymx-cooldown").css("width", "0%");
}

function exerciseEarnedHtml() {
   // The same numbers as the little chips above, but laid out so they read as the reward for the
   // set rather than as a running total. This is the part people actually came for.
   //
   // One row per stat, name left, number right. They used to be pills that wrapped, so four of
   // them came out as a ragged two-by-two with a hole in the corner and no two numbers under one
   // another -- the one thing you want to do with four numbers is compare them.
   var html = "";
   var rows = 0;
   var key;

   // The icons carry the accent, the numbers do not. Four pink numbers under four pink icons was
   // the house colour used twice on the same row, and figures are read, not looked at -- they only
   // need to line up and be legible.
   for (key in EXERCISE_GAINS) {
      if (!Object.prototype.hasOwnProperty.call(EXERCISE_GAINS, key)) {
         continue;
      }

      var gain = EXERCISE_GAINS[key];
      var amount = gain.xp < 9.5 ? gain.xp.toFixed(1) : String(Math.round(gain.xp));

      html += '<div class="gymx-gain-row">';
      html += '<i class="fa-solid ' + gymEscape(gain.icon) + '"></i>';
      html += '<span class="gymx-gain-name">' + gymEscape(gain.label) + "</span>";
      html += '<b class="gymx-gain-value">+' + gymEscape(amount) + "</b>";
      html += "</div>";

      rows = rows + 1;
   }

   if (rows === 0) {
      return "";
   }

   return '<div class="gym-kicker gymx-gain-kicker">' + t("exercise.gainedKicker") + "</div>" + html;
}

function exerciseRest() {
   EXERCISE_SESSION.resting = true;
   EXERCISE_SESSION.running = false;
   window.cancelAnimationFrame(EXERCISE_GAME.raf);
   exerciseSound("rest");

   $("#gymx-game").addClass("gym-hidden");
   $("#gymx-hint").addClass("gym-hidden");
   $("#gymx-rest").removeClass("gym-hidden");
   $("#gymx-rest-earned").html(exerciseEarnedHtml());

   // The two bars at the top go away. The stamina bar is a leftover of a set that is over, and
   // the energy bar is drawn again inside the card below -- leaving them up meant three accent
   // coloured bars stacked in one 300px card, which is what made the whole thing shout.
   $("#gymx-hud-stamina").addClass("gym-hidden");
   $("#gymx-energy-wrap").addClass("gym-hidden");

   // Whatever was waiting for the next window is on the card now, so it is dropped rather than
   // popping up over the card a few seconds after the set is over.
   exerciseGainReset();

   // The mouse comes back on. Without this the buttons are on screen and nothing happens when you
   // click them, which is exactly what it looked like before.
   gymSendNui("gymx_rest", {
      reps: Math.floor(EXERCISE_SESSION.rep),
      best: EXERCISE_SESSION.best,
      misses: EXERCISE_SESSION.misses
   });

   var done = Math.floor(EXERCISE_SESSION.rep);

   $("#gymx-rest-sub").text(t(EXERCISE_SESSION.misses > 0 ? "exercise.doneSub" : "exercise.doneSubClean", {
      reps: done,
      target: EXERCISE_STATE.reps,
      misses: EXERCISE_SESSION.misses
   }));

   $("#gymx-rest-icon").removeClass().addClass("fa-solid fa-flag-checkered");
   $("#gymx-rest-text").text(t("exercise.setDone"));
   $("#gymx-rest-meter").addClass("gym-hidden");

   exerciseRenderRestEnergy();
}

function exerciseCanAfford() {
   // A go costs energy. If there is not enough left the button says so instead of letting him start
   // something the server is going to refuse.
   //
   // This used to gate only the go-again button on the finish screen. The start button on the card
   // had no check at all, so a worn out player could open a set, play the whole minigame and find
   // that nothing had counted, because the server had turned the session away at the first word.
   if (GYM_ENERGY.enabled !== true) {
      return true;
   }

   return GYM_ENERGY.value >= Math.max(GYM_ENERGY.min, EXERCISE_STATE.energy);
}

function exerciseCanGoAgain() {
   return exerciseCanAfford();
}

function exerciseRenderStartButton() {
   var afford = exerciseCanAfford();

   $("#gymx-start").toggleClass("is-disabled", afford === false);
   $("#gymx-start span").text(t(afford ? "exercise.start" : "exercise.tooTired"));
}

function exerciseRenderRestEnergy() {
   var again = exerciseCanGoAgain();

   $("#gymx-next").toggleClass("is-disabled", again === false);
   $("#gymx-next-label").text(t(again ? "exercise.goAgain" : "exercise.tooTired"));

   if (GYM_ENERGY.enabled !== true) {
      $("#gymx-rest-energy").addClass("gym-hidden");

      return;
   }

   $("#gymx-rest-energy").removeClass("gym-hidden");
   $("#gymx-rest-energy-fill")
      .css("width", Math.max(0, Math.min(100, GYM_ENERGY.value)) + "%")
      .toggleClass("is-low", GYM_ENERGY.value < GYM_ENERGY.min * 2);

   // The bar and the words were saying the same thing twice, in a sentence -- "That took 10 energy.
   // 45% left in the tank." A cost and a level are two numbers, so they are written as two numbers
   // over the bar that draws them, and the only sentence left is the one that says he cannot go
   // again, which is the only part he has to read.
   $("#gymx-rest-energy-read").text(t("exercise.energyRead", {
      cost: Math.round(EXERCISE_STATE.energy),
      left: Math.round(GYM_ENERGY.value)
   }));

   $("#gymx-rest-energy-note").toggleClass("gym-hidden", again === true);
}

function exerciseNextSet() {
   if (exerciseCanGoAgain() === false) {
      exerciseFlash("is-bad", t("exercise.tooTired"));

      return;
   }

   // A machine you set up by picking a style gets the card back instead of starting itself. On a
   // bag the style IS the setup -- it is what the whole set is -- so going again without being
   // asked locks him into whatever he chose the first time and gives him no way to change his mind
   // short of getting off the machine and back on it.
   //
   // Everything else keeps going straight into the next set: a weight or a speed is still sitting
   // on the card exactly as he left it, and stopping to confirm a number that has not changed is
   // a click for nothing.
   var pickagain = exerciseControl() === "style";

   // He wants another round on the same machine. The server closes the go that just finished so it
   // has its numbers and takes the energy, but the player is not thrown off the bench in between.
   gymSendNui("gymx_again", {
      machineid: EXERCISE_STATE.machineid,
      reps: Math.floor(EXERCISE_SESSION.rep),
      best: EXERCISE_SESSION.best,
      misses: EXERCISE_SESSION.misses,
      pick: pickagain
   });

   $("#gymx-rest").addClass("gym-hidden");

   if (pickagain === true) {
      // The card is put back by the game, through the same open-and-confirm it always uses. All
      // that happens here is getting the running screen out of the way for it.
      $("#gymx-hud").removeClass("is-open");

      return;
   }

   exerciseStart(false);
}

function exerciseStart(keepdata) {
   if (keepdata !== true) {
      EXERCISE_GAINS = {};
      EXERCISE_SESSION.rep = 0;
      EXERCISE_SESSION.stamina = 100;
      EXERCISE_SESSION.streak = 0;
      EXERCISE_SESSION.best = 0;
      EXERCISE_SESSION.misses = 0;
      EXERCISE_GAME.lastms = 0;
      EXERCISE_GAME.bestms = 0;
   }

   EXERCISE_SESSION.running = true;
   EXERCISE_SESSION.resting = false;
   EXERCISE_SESSION.stumbles = 0;
   EXERCISE_GAME.last = 0;
   // One bottle, one set. Reset here rather than when it is spent, so a refill that saved him once
   // cannot save him again on the same set with a charge the server has already cleared.
   EXERCISE_GAME.charged = false;

   EXERCISE_GAME.beat = 0;
   EXERCISE_GAME.pulse = 0;
   EXERCISE_GAME.foot = "a";
   EXERCISE_GAME.balance = 0;
   EXERCISE_GAME.drift = 0;
   EXERCISE_GAME.held = 0;
   EXERCISE_GAME.block = 0;

   exerciseTune();

   $("#gymx-root").removeClass("is-open");
   $("#gymx-hud").addClass("is-open");
   $("#gymx-rest").addClass("gym-hidden");

   exerciseGainReset();
   $("#gymx-hud-stamina").removeClass("gym-hidden");
   $("#gymx-energy-wrap").toggleClass("gym-hidden", GYM_ENERGY.enabled !== true);
   $("#gymx-game").removeClass("gym-hidden").html('<div class="gymx-cooldown"><span id="gymx-cooldown"></span></div>' + exerciseGameLayout());
   $("#gymx-hint").removeClass("gym-hidden").html(exerciseHintText());

   exerciseArm();
   exerciseRenderRunning();

   window.cancelAnimationFrame(EXERCISE_GAME.raf);
   EXERCISE_GAME.raf = window.requestAnimationFrame(exerciseTick);

   if (keepdata !== true) {
      // Keep the minigame paused until the server accepts the set.
      EXERCISE_GAME.phase = "wait";

      window.clearTimeout(EXERCISE_GAME.waittimer);
      EXERCISE_GAME.waittimer = window.setTimeout(function () {
         if (EXERCISE_GAME.phase !== "wait") { return; }
         gymSendNui("gymx_failed", { where: "start", error: "Workout start was not confirmed" });
         exerciseStop("unconfirmed");
      }, 5000);

      gymSendNui("gymx_start", {
         machineid: EXERCISE_STATE.machineid,
         weight: EXERCISE_STATE.weight.value,
         speed: EXERCISE_STATE.speed.value,
         style: EXERCISE_STATE.style
      });
   }
}

function exerciseBegin() {
   // The server has opened the session and taken the energy. Until this arrives the minigame is on
   // screen but not live, so a set the server turned away can never be played out to the end and
   // then count for nothing.
   if (EXERCISE_GAME.phase !== "wait") {
      return;
   }

   window.clearTimeout(EXERCISE_GAME.waittimer);
   EXERCISE_GAME.waittimer = null;

   exerciseArm();
   exerciseRenderRunning();
}

var EXERCISE_GAINS = {};

// Gains arrive every rep, so showing one every time is a bubble every second and a half for the
// whole set -- something blinking away in the corner of a screen the player is trying to play a
// rhythm game on. They are collected instead and shown together once every gainpop seconds: quiet,
// then one short group, then quiet again.
var EXERCISE_POPS = { pending: {}, timer: null };

function exerciseGainQueue(gaindata, amountdata) {
   var every = Number(EXERCISE_STATE.gainpop);

   if (!(every > 0)) {
      return;
   }

   var name = gaindata.stat || gaindata.label;

   if (EXERCISE_POPS.pending[name] === undefined) {
      EXERCISE_POPS.pending[name] = { xp: 0, label: gaindata.label, icon: gaindata.icon };
   }

   EXERCISE_POPS.pending[name].xp = EXERCISE_POPS.pending[name].xp + amountdata;

   if (EXERCISE_POPS.timer !== null) {
      return;
   }

   // The first gain of a window starts the clock rather than showing at once, so the group that
   // appears is always a whole window's worth and never one lonely bubble followed by three.
   EXERCISE_POPS.timer = window.setTimeout(exerciseGainFlush, every * 1000);
}

function exerciseGainFlush() {
   EXERCISE_POPS.timer = null;

   for (var key in EXERCISE_POPS.pending) {
      if (!Object.prototype.hasOwnProperty.call(EXERCISE_POPS.pending, key)) {
         continue;
      }

      var pending = EXERCISE_POPS.pending[key];

      if (pending.xp > 0) {
         exerciseGainPop(pending, pending.xp < 9.5 ? pending.xp.toFixed(1) : String(Math.round(pending.xp)));
      }
   }

   EXERCISE_POPS.pending = {};
}

function exerciseGainReset() {
   window.clearTimeout(EXERCISE_POPS.timer);

   EXERCISE_POPS.timer = null;
   EXERCISE_POPS.pending = {};

   $("#gymx-pops").empty();
}

function exerciseGainPop(gaindata, amountdata) {
   // A gain floats up beside the card for a moment and is gone. It is not part of the card, so the
   // card cannot change size because of it -- the chips it replaces were inside the layout, they
   // wrapped onto a second line as the fourth stat arrived, and the whole HUD grew under the
   // player's hands in the middle of a set.
   var $pops = $("#gymx-pops");

   if ($pops.length === 0) {
      return;
   }

   var $pop = $('<div class="gymx-pop"><i class="fa-solid ' + gymEscape(gaindata.icon || "fa-dumbbell")
      + '"></i><span>' + gymEscape(gaindata.label || gaindata.stat) + "</span><b>+"
      + gymEscape(amountdata) + "</b></div>");

   $pops.append($pop);

   // Four at a time is plenty. On a machine that trains everything they would otherwise stack up
   // the side of the screen.
   while ($pops.children().length > 4) {
      $pops.children().first().remove();
   }

   window.setTimeout(function () { $pop.addClass("is-on"); }, 10);
   window.setTimeout(function () { $pop.removeClass("is-on"); }, 2200);
   window.setTimeout(function () { $pop.remove(); }, 2600);
}

function exerciseGain(gaindata) {
   // Totals are kept for the card that comes up when the set is over. While the set is running the
   // player gets a pop beside the card and nothing else -- he is playing a rhythm game, he is not
   // reading four running totals.
   var name = gaindata.stat;

   if (!name || (EXERCISE_SESSION.running !== true && EXERCISE_SESSION.resting !== true)) {
      return;
   }

   if (EXERCISE_GAINS[name] === undefined) {
      EXERCISE_GAINS[name] = { xp: 0, label: gaindata.label || name, icon: gaindata.icon || "fa-dumbbell" };
   }

   var addeddata = Number(gaindata.xp) || 0;

   EXERCISE_GAINS[name].xp = EXERCISE_GAINS[name].xp + addeddata;
   EXERCISE_GAINS[name].level = gaindata.level;

   if (EXERCISE_SESSION.resting === true) {
      $("#gymx-rest-earned").html(exerciseEarnedHtml());
      return;
   }

   if (addeddata > 0) {
      exerciseGainQueue(EXERCISE_GAINS[name], addeddata);
   }

   if (gaindata.levelup === true) {
      exerciseFlash("is-good", t("exercise.levelUp", { stat: gaindata.label, level: gaindata.level }));
      exerciseSound("rest");
   }
}

function exerciseStop(reasondata) {
   EXERCISE_SESSION.running = false;
   EXERCISE_SESSION.resting = false;

   window.cancelAnimationFrame(EXERCISE_GAME.raf);

   $("#gymx-root").removeClass("is-open");
   $("#gymx-hud").removeClass("is-open");

   GYM_BOOSTS.training = false;
   gymBoostRender();

   gymSendNui("gymx_stop", {
      machineid: EXERCISE_STATE.machineid,
      reason: reasondata || "player",
      reps: Math.floor(EXERCISE_SESSION.rep),
      best: EXERCISE_SESSION.best,
      misses: EXERCISE_SESSION.misses
   });
}

/* ---------- input ---------- */

function exerciseSpaceDown() {
   if (exerciseIs("lift")) {
      EXERCISE_GAME.holding = true;
      return;
   }

   if (exerciseIs("press")) {
      if (Math.abs(EXERCISE_GAME.sweep - EXERCISE_GAME.zone) > exerciseZoneWidth() / 2) {
         exerciseFlash("is-bad", t("exercise.miss"));
         exerciseMissRep();
         EXERCISE_GAME.half = 0;
         exerciseNewZone();

         return;
      }

      if (exerciseVariant("double") === true && EXERCISE_GAME.half === 0) {
         // A bench press is two halves, the bar has to be caught going down and again coming up.
         EXERCISE_GAME.half = 1;

         exerciseFlash("is-good", t("exercise.halfway"));
         exerciseSound("tick");
         exerciseNewZone();

         return;
      }

      EXERCISE_GAME.half = 0;

      exerciseGoodRep();
   }
}

function exerciseZoneWidth() {
   if (exerciseVariant("shrink") !== true) {
      return EXERCISE_GAME.width;
   }

   // The zone closes up as the marker walks towards it, so waiting costs you.
   var distance = Math.abs(EXERCISE_GAME.sweep - EXERCISE_GAME.zone);

   return EXERCISE_GAME.width * (0.55 + Math.min(1, distance * 2.2) * 0.45);
}

function exerciseSpaceUp() {
   if (exerciseIs("lift") !== true || EXERCISE_GAME.holding !== true) {
      return;
   }

   EXERCISE_GAME.holding = false;

   var inband = Math.abs(EXERCISE_GAME.hold - EXERCISE_GAME.zone) <= EXERCISE_GAME.width / 2;

   if (inband === true && exerciseVariant("lockout") === true && EXERCISE_GAME.lock < 1) {
      // A deadlift is not finished the moment the bar is up, it has to be held there.
      exerciseFlash("is-bad", t("exercise.holdIt"));
      exerciseMissRep();
      EXERCISE_GAME.hold = 0;
      EXERCISE_GAME.lock = 0;
      exerciseNewZone();

      return;
   }

   if (inband === true) {
      exerciseGoodRep();
   } else {
      exerciseFlash("is-bad", t("exercise.miss"));
      exerciseMissRep();
      exerciseNewZone();
   }

   EXERCISE_GAME.hold = 0;
   EXERCISE_GAME.lock = 0;
}

/* ---------- sync: push evenly with both sides ---------- */

function exerciseSyncReset() {
   // Two markers set off towards each other and MEET. One key each, both have to be caught inside
   // the middle zone, and the two presses have to land close together.
   //
   // THEY ARE AIMED AT A MEETING POINT, NOT GIVEN TWO SPEEDS.
   //
   // The speeds used to be picked first -- one a bit faster, one a bit slower -- and where they
   // ended up was whatever fell out of that. Two markers travelling the same distance at different
   // speeds never arrive together, so on plenty of reps they were simply never near each other, and
   // the one thing the game asks you to do could not be done. Clamping the speeds afterwards made
   // the rep winnable on paper and changed nothing about what it looked like: you still sat there
   // waiting for a moment that was never coming.
   //
   // So the meeting is chosen first and the speeds come out of it. A point inside the zone, a time
   // to be there, and each side gets the speed that puts it there then. They arrive together
   // because they were sent to arrive together.
   //
   // The difficulty is still not one beat you can learn. The meeting point moves around inside the
   // zone, so the two sides never have the same distance to cover and one is always visibly quicker
   // than the other, and the two arrivals are deliberately set a little apart -- never more than
   // half the window, so a player who takes each marker as it lands always has the rep.
   var effort = exerciseEffort();

   EXERCISE_GAME.syncl = 0;
   EXERCISE_GAME.syncr = 1;
   EXERCISE_GAME.synchitl = 0;
   EXERCISE_GAME.synchitr = 0;

   EXERCISE_GAME.zone = 0.5;
   EXERCISE_GAME.width = EXERCISE_GAME.syncwidth;
   EXERCISE_GAME.syncwindow = Math.max(90, 260 - effort * 130);

   var half = EXERCISE_GAME.width / 2;
   var windowdata = EXERCISE_GAME.syncwindow / 1000;

   // How long the whole approach takes. Straight out of syncbase, so a heavier setting still closes
   // faster exactly as it did before.
   var travel = 0.5 / Math.max(0.05, EXERCISE_GAME.syncbase);

   // Where they meet. Inside the zone and off centre, either side, which is what gives the two
   // sides different distances to cover and therefore different speeds.
   var side = Math.random() < 0.5 ? -1 : 1;
   var meet = 0.5 + side * half * (0.14 + Math.random() * 0.21);

   // And how far apart the two arrivals are. Capped at half the window: a player who presses each
   // side as it lands is inside the window with room to spare, on every rep, at every weight.
   var skew = (Math.random() < 0.5 ? -1 : 1) * windowdata * (0.15 + Math.random() * 0.35);

   EXERCISE_GAME.syncspeedl = meet / Math.max(0.2, travel - skew / 2);
   EXERCISE_GAME.syncspeedr = (1 - meet) / Math.max(0.2, travel + skew / 2);

   $("#gymx-sync-zone")
      .css("left", (EXERCISE_GAME.zone - half) * 100 + "%")
      .css("width", EXERCISE_GAME.width * 100 + "%")
      .removeClass("is-done");

   $("#gymx-sync-dot-l").removeClass("is-hit");
   $("#gymx-sync-dot-r").removeClass("is-hit");
   $("#gymx-sync-pad-l").removeClass("is-next is-hit");
   $("#gymx-sync-pad-r").removeClass("is-next is-hit");
   $("#gymx-sync-stat").text("");
}

function exerciseSyncInZone(valuedata) {
   return Math.abs(valuedata - EXERCISE_GAME.zone) <= EXERCISE_GAME.width / 2;
}

function exerciseSyncMiss(textdata) {
   exerciseFlash("is-bad", textdata);
   exerciseMissRep();
   exerciseSyncReset();
}

function exerciseSyncKey(sidedata) {
   if (exerciseIs("sync") !== true) {
      return;
   }

   var now = window.performance.now();
   var mine = sidedata === "l" ? EXERCISE_GAME.syncl : EXERCISE_GAME.syncr;
   var already = sidedata === "l" ? EXERCISE_GAME.synchitl : EXERCISE_GAME.synchitr;

   if (already > 0) {
      // That side is already down. Pressing it again is not worth failing the rep over.
      return;
   }

   if (exerciseSyncInZone(mine) !== true) {
      exerciseSyncMiss(t("exercise.syncOff"));

      return;
   }

   if (sidedata === "l") {
      EXERCISE_GAME.synchitl = now;
      $("#gymx-sync-dot-l").addClass("is-hit");
      $("#gymx-sync-pad-l").addClass("is-hit");
   } else {
      EXERCISE_GAME.synchitr = now;
      $("#gymx-sync-dot-r").addClass("is-hit");
      $("#gymx-sync-pad-r").addClass("is-hit");
   }

   if (EXERCISE_GAME.synchitl === 0 || EXERCISE_GAME.synchitr === 0) {
      exerciseSound("tick");

      return;
   }

   var apart = Math.round(Math.abs(EXERCISE_GAME.synchitl - EXERCISE_GAME.synchitr));

   if (apart > EXERCISE_GAME.syncwindow) {
      exerciseSyncMiss(t("exercise.syncApart"));

      return;
   }

   $("#gymx-sync-zone").addClass("is-done");
   $("#gymx-sync-stat").text(t("exercise.syncGap", { ms: apart }));

   exerciseFlash("is-good", apart <= EXERCISE_GAME.syncwindow * 0.35 ? t("exercise.syncPerfect") : t("exercise.good"));

   exerciseSyncReset();
   exerciseGoodRep();
}

function exerciseTempoReset() {
   // The dot always starts at the far end of the rep and travels towards the end you have to hit,
   // so every half gives the player the same amount of time to react.
   EXERCISE_GAME.expect = exerciseVariant("pull") ? "up" : "down";
   EXERCISE_GAME.bounce = EXERCISE_GAME.expect === "down" ? 1 : 0;
   EXERCISE_GAME.dir = EXERCISE_GAME.expect === "down" ? -1 : 1;
}

function exerciseTempoKey(enddata) {
   if (EXERCISE_GAME.expect !== enddata) {
      exerciseFlash("is-bad", t("exercise.wrongWay"));
      exerciseMissRep();
      exerciseTempoReset();
      return;
   }

   var near = enddata === "down" ? EXERCISE_GAME.bounce : 1 - EXERCISE_GAME.bounce;

   if (near > EXERCISE_GAME.tempowindow) {
      exerciseFlash("is-bad", t("exercise.offTempo"));
      exerciseMissRep();
      exerciseTempoReset();
      return;
   }

   var finishes = exerciseVariant("pull") ? "down" : "up";

   if (enddata !== finishes) {
      EXERCISE_GAME.expect = finishes;
      EXERCISE_GAME.dir = finishes === "up" ? 1 : -1;
      EXERCISE_GAME.bounce = finishes === "up" ? 0 : 1;
      exerciseSound("tick");
      return;
   }

   exerciseTempoReset();
   exerciseGoodRep();
}

function exerciseStumble(textdata) {
   // A stumble costs one of the three chances. The short lockout after it is what keeps a single
   // fumbled key from eating the whole run in one burst.
   EXERCISE_SESSION.stumbles = EXERCISE_SESSION.stumbles + 1;
   EXERCISE_SESSION.streak = 0;
   EXERCISE_GAME.block = window.performance.now() + 420;

   exerciseFlash("is-bad", textdata);
   exerciseSound("miss");
   exerciseRenderFoot();

   if (EXERCISE_SESSION.stumbles >= 3) {
      exerciseFlash("is-bad", t("exercise.fellOff"));
      exerciseStop("fell");

      return true;
   }

   return false;
}

function exerciseFootKey(footdata) {
   if (exerciseIs("cardio") !== true) {
      return;
   }

   // Every step pushes the pace up. Stepping with the foot the machine is asking for pushes it up
   // more, but a wrong foot is never a stumble on its own, the only way to fall off is to let the
   // pace drift out of the band and stay there.
   var rightfoot = footdata === EXERCISE_GAME.foot;
   var gain = rightfoot ? EXERCISE_GAME.pacegain : EXERCISE_GAME.pacegain * 0.55;

   EXERCISE_GAME.pace = Math.min(exercisePaceScale(), EXERCISE_GAME.pace + gain);
   EXERCISE_GAME.foot = footdata === "a" ? "d" : "a";

   if (rightfoot === true) {
      EXERCISE_SESSION.streak = EXERCISE_SESSION.streak + 1;

      if (EXERCISE_SESSION.streak > EXERCISE_SESSION.best) {
         EXERCISE_SESSION.best = EXERCISE_SESSION.streak;
      }
   } else {
      EXERCISE_SESSION.streak = 0;
   }

   exerciseSound("step");
   exerciseRenderFoot();
}

function exerciseSideKey(sidedata) {
   if (exerciseIs("bag") !== true) {
      return;
   }

   var now = window.performance.now();

   if (EXERCISE_GAME.live === 0) {
      exerciseFlash("is-bad", t("exercise.tooEarly"));
      exerciseMissRep();
      exerciseBagArm(now, false);
      return;
   }

   if (sidedata !== EXERCISE_GAME.side) {
      exerciseFlash("is-bad", t("exercise.wrongSide"));
      exerciseMissRep();
      exerciseBagArm(now, false);
      return;
   }

   var ms = Math.round(now - EXERCISE_GAME.live);

   EXERCISE_GAME.hits = EXERCISE_GAME.hits + 1;
   EXERCISE_GAME.live = 0;
   exerciseFlash("is-good", ms + " ms");
   exerciseRenderBag(ms);

   if (EXERCISE_GAME.hits < EXERCISE_GAME.burst) {
      exerciseBagArm(now, true);
      return;
   }

   exerciseGoodRep();
}

function exerciseLean(directiondata) {
   EXERCISE_GAME.drift = EXERCISE_GAME.drift + directiondata * 0.6;
   EXERCISE_GAME.balance = EXERCISE_GAME.balance + directiondata * 0.05;
}

var EXERCISE_LASTKEY = { key: null, at: 0 };

function exerciseKeyDown(codedata) {
   if (EXERCISE_SESSION.running !== true || EXERCISE_GAME.phase !== "active") {
      return;
   }

   var now = window.performance.now();

   if (now < EXERCISE_GAME.block) {
      return;
   }

   // The same press can arrive twice, once from the page itself and once forwarded from Lua.
   // Whichever gets here first wins, the other one is dropped.
   if (EXERCISE_LASTKEY.key === codedata && now - EXERCISE_LASTKEY.at < 70) {
      return;
   }

   EXERCISE_LASTKEY.key = codedata;
   EXERCISE_LASTKEY.at = now;

   if (codedata === "space") {
      EXERCISE_LASTKEY.key = "space";
      exerciseSpaceDown();
      return;
   }

   if (codedata === "w") {
      if (exerciseIs("tempo")) { exerciseTempoKey("up"); }

      return;
   }

   if (codedata === "s") {
      if (exerciseIs("bag")) { exerciseSideKey("s"); return; }
      if (exerciseIs("tempo")) { exerciseTempoKey("down"); }

      return;
   }

   if (codedata === "a") {
      if (exerciseIs("sync")) { exerciseSyncKey("l"); return; }
      if (exerciseIs("cardio")) { exerciseFootKey("a"); return; }
      if (exerciseIs("bag")) { exerciseSideKey("a"); return; }
      if (exerciseIs("hold")) { exerciseLean(-1); }

      return;
   }

   if (codedata === "d") {
      if (exerciseIs("sync")) { exerciseSyncKey("r"); return; }
      if (exerciseIs("cardio")) { exerciseFootKey("d"); return; }
      if (exerciseIs("bag")) { exerciseSideKey("d"); return; }
      if (exerciseIs("hold")) { exerciseLean(1); }
   }
}

function exerciseWantsKeys(eventdata) {
   if (EXERCISE_SESSION.running !== true) {
      return false;
   }

   var target = eventdata.target;

   if (target && (target.tagName === "INPUT" || target.tagName === "TEXTAREA" || target.isContentEditable === true)) {
      // Somebody is typing a gym name, those letters are not exercise keys.
      return false;
   }

   return true;
}

document.addEventListener("keydown", function (event) {
   if (event.repeat === true) {
      return;
   }

   // Mode clavier franÃ§ais AZERTY :
   // Z = avancer/haut, Q = gauche, S = bas, D = droite.
   // event.key suit la lettre rÃ©ellement imprimÃ©e sur le clavier, tandis que
   // event.code sert de secours pour les NUI qui remontent seulement la position physique.
   var frenchKey = String(event.key || "").toLowerCase();
   var azerty = { "z": "w", "q": "a", "s": "s", "d": "d", " ": "space" };
   var physicalFallback = { Space: "space", KeyW: "w", KeyA: "a", KeyS: "s", KeyD: "d" };
   var mapped = azerty[frenchKey] || physicalFallback[event.code];

   if (mapped && exerciseWantsKeys(event) === true) {
      event.preventDefault();
      exerciseKeyDown(mapped);
   }
});

function exerciseSpaceRelease() {
   var now = window.performance.now();

   if (EXERCISE_LASTKEY.key === "spaceup" && now - EXERCISE_LASTKEY.at < 70) {
      return;
   }

   EXERCISE_LASTKEY.key = "spaceup";
   EXERCISE_LASTKEY.at = now;

   if (EXERCISE_SESSION.running === true && EXERCISE_GAME.phase === "active") {
      exerciseSpaceUp();
   }
}

document.addEventListener("keyup", function (event) {
   if (event.code === "Space" && exerciseWantsKeys(event) === true) {
      event.preventDefault();
      exerciseSpaceRelease();
   }
});

$(document).on("click", ".gymx-step-btn", function () {
   var key = $(this).data("tune");
   var data = EXERCISE_STATE[key];

   data.value = Math.max(data.min, Math.min(data.max, data.value + data.step * Number($(this).data("dir"))));
   exerciseRenderCard();
});

$(document).on("click", ".gymx-style", function () {
   EXERCISE_STATE.style = $(this).data("style");
   exerciseRenderCard();
});

$(document).on("click", "#gymx-start", function () {
   if (exerciseCanAfford() === false) {
      exerciseFlash("is-bad", t("exercise.tooTired"));

      return;
   }

   exerciseStart(false);
});
$(document).on("click", "#gymx-next", function () { exerciseNextSet(); });
$(document).on("click", "#gymx-finish", function () { exerciseStop("finished"); });
$(document).on("click", "#gymx-close", function () { exerciseStop("player"); });

function gymSetEnergy(datadata) {
   // One place where the energy lands, whoever asked for it. The exercise screen and the stats menu
   // both read it straight out of here, so they can never drift apart.
   GYM_ENERGY.enabled = datadata.enabled === true;
   GYM_ENERGY.value = Math.max(0, Math.min(100, Number(datadata.value) || 0));
   GYM_ENERGY.max = Number(datadata.max) > 0 ? Number(datadata.max) : 100;
   GYM_ENERGY.min = Number(datadata.min) >= 0 ? Number(datadata.min) : 10;

   // Not while the done card is up -- it draws its own. See exerciseRest.
   $("#gymx-energy-wrap").toggleClass("gym-hidden", GYM_ENERGY.enabled !== true || EXERCISE_SESSION.resting === true);
   $("#gymx-energy").css("width", GYM_ENERGY.value + "%");
   $("#gymx-energy").toggleClass("is-low", GYM_ENERGY.value < GYM_ENERGY.min * 2);
   $("#gymx-energy-value").text(Math.round(GYM_ENERGY.value) + "%");

   if (typeof gymStatsSetEnergy === "function") {
      gymStatsSetEnergy(GYM_ENERGY);
   }

   if (EXERCISE_SESSION.resting === true) {
      exerciseRenderRestEnergy();
   }

   // The card is on screen while energy comes back on the clock, so the start button has to keep up
   // with it: worn out it says so, and the moment there is enough again it turns back into start.
   if (EXERCISE_SESSION.running !== true && EXERCISE_SESSION.resting !== true) {
      exerciseRenderStartButton();
   }
}

function exerciseOpenCard(item) {
   var data = item.state || {};

   EXERCISE_STATE.machineid = data.machineid || null;
   EXERCISE_STATE.type = data.type || null;
   EXERCISE_STATE.family = data.family || EXERCISE_FAMILIES[data.type] || "press";
   EXERCISE_STATE.control = data.control || null;
   EXERCISE_STATE.variant = data.variant || "";
   EXERCISE_STATE.label = data.label || "";
   EXERCISE_STATE.image = data.image;
   EXERCISE_STATE.weight = data.weight || EXERCISE_STATE.weight;
   EXERCISE_STATE.speed = data.speed || EXERCISE_STATE.speed;
   EXERCISE_STATE.styles = data.styles || EXERCISE_STATE.styles;
   EXERCISE_STATE.styleeffort = data.styleeffort || null;
   EXERCISE_STATE.icon = data.icon || null;
   EXERCISE_STATE.style = EXERCISE_STATE.styles[0];
   EXERCISE_STATE.reps = data.reps || 10;
   EXERCISE_STATE.repms = data.repms || 1200;
   EXERCISE_STATE.repdelay = Number(data.repdelay) >= 0 ? Number(data.repdelay) : 120;
   EXERCISE_STATE.energy = Number(data.energy) >= 0 ? Number(data.energy) : 8;
   EXERCISE_STATE.stamina = data.stamina || EXERCISE_STATE.stamina;
   EXERCISE_STATE.pace = data.pace || null;
   EXERCISE_STATE.bag = data.bag || null;

   // The key that ends a set, so the HUD can print it. Config.Keys.machinestop, whatever the server
   // set it to -- printing BACKSPACE at somebody who rebound it is worse than printing nothing.
   EXERCISE_STATE.stopkey = data.stopkey || "BACKSPACE";

   // How often the gains are allowed to show themselves, in seconds. Config.ExerciseSettings.
   // gainpopevery, 0 turns them off.
   EXERCISE_STATE.gainpop = Number(data.gainpop) >= 0 ? Number(data.gainpop) : 8;

   EXERCISE_SESSION.running = false;
   EXERCISE_SESSION.resting = false;

   exerciseRenderCard();
   exerciseRenderStartButton();
   $("#gymx-hud").removeClass("is-open");

   // On a machine from here until he is off it. The flag was set to false in two places and to
   // true in none, so it had never once been true since it was written.
   GYM_BOOSTS.training = true;
   gymBoostRender();
   $("#gymx-root").addClass("is-open");

   // Saying so out loud. If this never arrives the game assumes the card is not on screen and
   // opens it again, which is what stops a player sitting on a machine with no menu.
   gymSendNui("gymx_opened", { token: item.token || 0 });
}

window.addEventListener("message", function (event) {
   var item = event.data || {};

   if (item.message === "GymExerciseOpen") {
      // Everything in here runs before the card can say it is on screen, and if any one line of it
      // throws, nothing else in the block runs -- no card, no confirmation, and (before this) a game
      // that had already handed over the keyboard. A thrown line in an NUI page goes to a console
      // nobody has open, so the whole thing has to be caught and reported back.
      try {
         exerciseOpenCard(item);
      } catch (err) {
         gymSendNui("gymx_failed", { error: (err && err.message) || String(err) });
      }
   }

   if (item.message === "GymExerciseKey") {
      if (item.state === "up") {
         exerciseSpaceRelease();
      } else {
         var incoming = String(item.key || "").toLowerCase();
         if (incoming === "z") incoming = "w";
         if (incoming === "q") incoming = "a";
         exerciseKeyDown(incoming);
      }
   }

   if (item.message === "GymActivityGain") {
      gymActivityGain(item.gain || {});
   }

   if (item.message === "GymExerciseGain") {
      exerciseGain(item.gain || {});
   }

   if (item.message === "GymExerciseRepTime") {
      // A sequence exercise plays a different clip every rep and they are not the same length.
      // The cooldown has to match the one that is actually running, or the player scores the next
      // pose while the ped is still moving into this one and yoga snaps about.
      var repmsdata = Number(item.repms) || 0;

      if (repmsdata > 0) {
         EXERCISE_STATE.repms = repmsdata;

         // The cooldown has already started by the time this arrives, so it gets moved rather than
         // restarted. Without this the wait would still be the previous clip's length.
         if (EXERCISE_GAME.phase === "rep" && EXERCISE_GAME.repstart) {
            EXERCISE_GAME.until = EXERCISE_GAME.repstart + exerciseRepWait(repmsdata);
         }
      }
   }

   if (item.message === "GymBoosts") {
      gymBoostSet(item);
      return;
   }

   if (item.message === "GymEnergy") {
      gymSetEnergy(item);
   }

   if (item.message === "GymExerciseStamina") {
      var back = Number(item.amount) || 0;

      if (EXERCISE_SESSION.running === true && back > 0) {
         EXERCISE_SESSION.stamina = Math.min(100, EXERCISE_SESSION.stamina + back);

         exerciseFlash("is-good", t("exercise.staminaBack"));
         exerciseSound("rest");
         exerciseRenderRunning();
      }
   }

   if (item.message === "GymExerciseBegin") {
      exerciseBegin();
   }

   if (item.message === "GymExerciseHide") {
      window.clearTimeout(EXERCISE_GAME.waittimer);
      EXERCISE_GAME.waittimer = null;

      exerciseStop("hidden");
   }

   if (item.message === "GymPickOpen") {
      try {
         pickOpen(item);
      } catch (err) {
         // Same reasoning as the exercise card: a thrown line in here would leave the game holding
         // the keyboard for a page with nothing on it, and the only way off the machine is a key.
         gymSendNui("gymx_failed", { error: (err && err.message) || String(err) });
      }
   }

   if (item.message === "GymPickHide") {
      pickHide();
   }
});

// PICK AN EXERCISE -------------------------------------------------------------------------------
//
// One mat, five exercises. The grid is the creator's, class for class, so the two lists of machines
// in this interface look like the same list -- because they are.
// Five pictograms, one figure, one stroke weight, one box.
//
// Font Awesome has no vocabulary for these -- there is no push up, no sit up, no squat -- so each
// one got the nearest thing that existed and the list read like five separate guesses, which is
// exactly how it looked. Drawn here instead, so they are one set by construction. Anything not in
// this map still falls back to its Config.MachineIcons glyph, so a sixth exercise is not broken by
// not being drawn yet.
var PICK_ART = {
   pushups: '<svg viewBox="0 0 32 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M3.5 21.4 H28.5" opacity=".3"/><circle cx="7.4" cy="10.6" r="2.4"/><path d="M9.8 12 L20.5 15.8"/><path d="M20.5 15.8 L27 19.6"/><path d="M9.4 12.8 L8.6 21"/></svg>',
   situps: '<svg viewBox="0 0 32 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M3.5 21.4 H28.5" opacity=".3"/><circle cx="9" cy="9.6" r="2.4"/><path d="M11.2 11 L17.4 16.4"/><path d="M17.4 16.4 L22.8 10.6"/><path d="M22.8 10.6 L26.2 21"/><path d="M11 12.2 L15.8 13.8"/></svg>',
   yoga: '<svg viewBox="0 0 32 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M3.5 21.4 H28.5" opacity=".3"/><circle cx="16" cy="6.8" r="2.4"/><path d="M16 9.2 V14.8"/><path d="M16 14.8 L10 19.6"/><path d="M16 14.8 L22 19.6"/><path d="M10 19.6 H22"/><path d="M16 11 L10.8 15.4"/><path d="M16 11 L21.2 15.4"/></svg>',
   squats: '<svg viewBox="0 0 32 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M3.5 21.4 H28.5" opacity=".3"/><circle cx="14.6" cy="5.6" r="2.4"/><path d="M14.2 8 L12.4 14.2"/><path d="M12.4 14.2 L18.8 14.8"/><path d="M18.8 14.8 L17.8 21"/><path d="M14.4 9 L21.4 9.4"/></svg>',
   jumpingjack: '<svg viewBox="0 0 32 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><circle cx="16" cy="5.2" r="2.4"/><path d="M16 7.6 V14.8"/><path d="M16 9.8 L9.4 4.4"/><path d="M16 9.8 L22.6 4.4"/><path d="M16 14.8 L10.4 21.4"/><path d="M16 14.8 L21.6 21.4"/></svg>'
};

function pickArt(itemdata) {
   // Drawings, not photographs. Three of the five exercises on a mat have a render on disk and two
   // do not, and a list where some rows are a photo of a machine and the rest are a flat symbol
   // reads as broken -- which is what it looked like. One kind of picture for the whole list.
   if (PICK_ART[itemdata.type]) {
      return PICK_ART[itemdata.type];
   }

   return '<i class="fa-solid ' + (itemdata.icon || "fa-dumbbell") + '"></i>';
}

function pickOpen(item) {
   var list = (item && item.offers) || [];
   var html = "";
   var i;

   for (i = 0; i < list.length; i++) {
      html += '<button class="gymp-row" data-type="' + list[i].type + '">';
      html += '<span class="gymx-art">' + pickArt(list[i]) + "</span>";
      html += '<span class="gymp-row-name">' + list[i].label + "</span>";
      html += '<i class="fa-solid fa-chevron-right gymp-row-go"></i>';
      html += "</button>";
   }

   $("#gymp-grid").html(html);
   $("#gymp-root").addClass("is-open");

   // Same corner, same rule as the card: the supplement chips stay out of the way.
   GYM_BOOSTS.training = true;
   gymBoostRender();

   // Told only once it is actually on screen -- and ON SCREEN is checked, not assumed.
   //
   // Saying "I drew it" is not the same as being visible, and the difference is not academic: this
   // panel first shipped adding a class that does not exist. Every line ran, nothing threw, the
   // confirmation went back, the game handed over the keyboard AND the mouse -- to a page that was
   // still display:none. From the player's side the mouse simply stopped working, everywhere, with
   // no menu anywhere to close.
   if ($("#gymp-root").is(":visible") !== true) {
      pickHide();
      gymSendNui("gymx_failed", { error: "picker did not become visible" });
      return;
   }

   gymSendNui("gymx_pickopened", {});
}

function pickHide() {
   $("#gymp-root").removeClass("is-open");
   $("#gymp-grid").empty();

   // The flag only, no redraw. Picking an exercise goes straight on to the card, which sets it
   // again -- rendering in between would flash the chips on screen for a frame.
   GYM_BOOSTS.training = false;
}

$(document).on("click", "#gymp-grid .gymp-row", function () {
   var type = $(this).attr("data-type");

   if (!type) {
      return;
   }

   pickHide();
   gymSendNui("gymx_pick", { type: type });
});

$(document).on("click", "#gymp-close", function () {
   pickHide();
   gymSendNui("gymx_pickclose", {});
});


/* ------------------------------------------------------------------------------------------------
   THE HEARTBEAT.

   The game keeps three flags for this page -- the card is up, a set is running, the list is up --
   and for a long time it simply believed them. Nothing here could say otherwise, and nothing there
   ever asked. A flag left on with nothing on screen was a player standing on a machine in idle with
   no menu, no key that did anything and no watchdog on either side that looked at him, because both
   of them treat "a flag is on" as "a screen is up".

   So the page says what is REALLY on screen, once a second, for as long as anything of ours is.
   Visibility, not a class name -- a panel that is display:none with the open class on it is exactly
   how one of these went wrong before.

   It beats only while something is showing. Silence is not ambiguous: if the game thinks a screen
   is up and no beat is coming, the game is wrong, and that is the whole signal.

   On setInterval on purpose. An interval survives a callback that throws and an animation frame
   does not, so this keeps reporting on a page too broken to draw.
------------------------------------------------------------------------------------------------ */

window.setInterval(function () {
   try {
      var card = $("#gymx-root").is(":visible");
      var hud = $("#gymx-hud").is(":visible");
      var pick = $("#gymp-root").is(":visible");

      if (card !== true && hud !== true && pick !== true) {
         return;
      }

      gymSendNui("gymx_alive", {
         card: card,
         hud: hud,
         pick: pick,
         running: EXERCISE_SESSION.running === true,

         // How long ago the minigame last drew a frame. A HUD that is on screen with a dead loop
         // behind it looks fine in a screenshot and does nothing at all.
         frameage: EXERCISE_SESSION.running === true && EXERCISE_GAME.last > 0
            ? Math.round(window.performance.now() - EXERCISE_GAME.last)
            : 0
      });
   } catch (err) {
      // Never let the beat be the thing that dies.
   }
}, 1000);

window.addEventListener("error", function (event) {
   // The last resort. A thrown line anywhere on this page goes to a console nobody has open, so it
   // is sent where somebody will see it -- once, with the file and the line on it.
   try {
      gymSendNui("gymx_failed", {
         error: (event && event.message) || "unknown",
         where: ((event && event.filename) || "?") + ":" + ((event && event.lineno) || 0)
      });
   } catch (err) {
      // Nothing sensible is left to do.
   }
});
