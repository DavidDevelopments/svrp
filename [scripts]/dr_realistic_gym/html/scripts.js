// This script was leaked inside at TCHub Website so check that out https://tchub.st/dashboard

var gymResourceName = "dr_realistic_gym";

function gymSendNui(action, data) {
   try {
      $.post("https://" + gymResourceName + "/" + action, JSON.stringify(data || {}));
   } catch (e) {}
}

function gymMoney(n) {
   var num = Number(n);

   if (!isFinite(num)) {
      num = 0;
   }

   return window.rtxCur ? window.rtxCur(num.toLocaleString()) : "$" + num.toLocaleString();
}

function gymEscape(text) {
   // Anything that came from a player name, a gym name or a config file goes through here before
   // it is put into .html(), otherwise a name with markup in it would break the panel.
   return String(text == null ? "" : text)
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
      .replace(/"/g, "&quot;")
      .replace(/'/g, "&#39;");
}

var gymConfirmAction = null;
var gymConfirmPanel = null;

function gymConfirmClose() {
   gymConfirmAction = null;
   gymConfirmPanel = null;
   $("#gym-confirm").removeClass("is-open");
}

function gymConfirm(options) {
   options = options || {};
   gymConfirmClose();
   gymConfirmAction = typeof options.onyes === "function" ? options.onyes : null;
   gymConfirmPanel = options.panel || null;
   $("#gymk-icon").attr("class", "fa-solid " + (options.icon || "fa-triangle-exclamation"));
   $("#gymk-title").text(options.title || "");
   $("#gymk-sub").text(options.sub || "");
   // Callers escape player-controlled values before inserting them into translated body text.
   $("#gymk-body").html(options.body || "");
   $("#gymk-ok-label").text(options.ok || "Confirm");
   $("#gym-confirm").addClass("is-open");
}

$(document).on("click", "#gymk-close, #gymk-cancel", gymConfirmClose);
$(document).on("click", "#gymk-ok", function () {
   if (!$("#gym-confirm").hasClass("is-open")) { return; }
   var action = gymConfirmAction;
   // Clear before calling so repeated clicks cannot submit the action twice.
   gymConfirmClose();
   if (action) { action(); }
});

function gymPrefix() {
   // The currency symbol for a price box. Rows rendered before Lua sent the currency would
   // otherwise be stuck on a dollar sign forever.
   return gymEscape(window.RTX_CUR || "$");
}

function gymNumber(n) {
   var num = Number(n);

   if (!isFinite(num)) {
      num = 0;
   }

   return num.toLocaleString();
}

function gymHexToRgb(hex) {
   var s = String(hex).replace("#", "");

   return {
      r: parseInt(s.substr(0, 2), 16),
      g: parseInt(s.substr(2, 2), 16),
      b: parseInt(s.substr(4, 2), 16)
   };
}

function gymRgba(hex, a) {
   var c = gymHexToRgb(hex);
   return "rgba(" + c.r + ", " + c.g + ", " + c.b + ", " + a + ")";
}

function gymLighten(hex, amt) {
   amt = amt || 0.18;

   var s = String(hex).replace("#", "");

   if (s.length !== 6) {
      return hex;
   }

   var to = function (i) {
      return Math.min(255, Math.round(parseInt(s.substr(i, 2), 16) * (1 + amt)));
   };

   var h = function (n) {
      return n.toString(16).padStart(2, "0");
   };

   return "#" + h(to(0)) + h(to(2)) + h(to(4));
}

function gymSetTheme(accentHex) {
   var acc2 = gymLighten(accentHex, 0.12);

   var rgb = gymHexToRgb(accentHex);

   $(":root")
      .css("--accent", accentHex)

      // The accent's channels on their own, so any rule anywhere can build its own alpha of it with
      // rgba(var(--accent-rgb), .34). Fourteen rules used to have the pink written into them and
      // simply did not change colour when the gym did -- the exercise card's hover, every bar in
      // every minigame, the panel glow.
      .css("--accent-rgb", rgb.r + ", " + rgb.g + ", " + rgb.b)
      .css("--accent-2", acc2)
      .css("--accent-a20", gymRgba(accentHex, 0.2))
      .css("--accent-a10", gymRgba(accentHex, 0.1))
      .css("--accent-glow", gymRgba(accentHex, 0.18));
}

var gymSoundRegistered = {};

function gymPlaySound(src, volume) {
   if (typeof createjs === "undefined") {
      return;
   }

   if (!gymSoundRegistered[src]) {
      gymSoundRegistered[src] = true;
      createjs.Sound.registerSound({ src: src, id: src, data: 4 });
   }

   if (createjs.Sound.loadComplete(src)) {
      createjs.Sound.play(src, { interrupt: createjs.Sound.INTERRUPT_ANY, volume: volume });
      return;
   }

   var onLoad = function (e) {
      if (e.id !== src) {
         return;
      }

      createjs.Sound.off("fileload", onLoad);
      createjs.Sound.play(src, { interrupt: createjs.Sound.INTERRUPT_ANY, volume: volume });
   };

   createjs.Sound.on("fileload", onLoad);
}

if (typeof createjs !== "undefined") {
   createjs.Sound.registerPlugins([createjs.WebAudioPlugin, createjs.HTMLAudioPlugin]);
   createjs.Sound.alternateExtensions = ["mp3", "wav", "ogg"];
}

window.addEventListener("message", function (event) {
   var item = event.data || {};

   if ((gymConfirmPanel === "creator" && (item.message === "GymCreatorHide" || item.message === "GymCreatorOpen"))
       || (gymConfirmPanel === "management" && (item.message === "GymManagmentHide" || item.message === "GymManagmentOpen"))) {
      gymConfirmClose();
   }

   if (item.message === "updateinterfacedata") {
      if (item.gymresourcenamedata) {
         gymResourceName = item.gymresourcenamedata;
      }

      if (item.interfacecolordata) {
         gymSetTheme(item.interfacecolordata);
      }

      if (item.hudsidedata) {
         // One class on the body, the rest is CSS. The default is the right, next to the card.
         $("body").toggleClass("gym-hud-center", item.hudsidedata === "center");
      }

      if (item.currencydata) {
         window.RTX_CUR = item.currencydata;
         window.RTX_CUR_SUFFIX = item.currencysuffixdata === true;

         if (window.rtxApplyCurrencyPrefixes) {
            window.rtxApplyCurrencyPrefixes();
         }
      }

      if (item.languagedata && window.setLocale) {
         window.setLocale(window.resolveLocale(item.languagedata));
      }
   }

   if (item.message === "infonotifyshow") {
      document.getElementsByClassName("infonotifytext")[0].innerHTML = item.infonotifytext;
      $("#infonotifyshow").show();
   }

   if (item.message === "GymPromptShow") {
      // Interaction style 5. The key is its own cap rather than part of the sentence, so a rebind
      // never leaves a bracket sitting in the middle of a line of text.
      var icon = typeof item.icon === "string" ? item.icon.trim() : "";

      $("#gymp-text").text(item.text || "");
      $("#gymp-key").text(item.key || "E");

      // No icon is the normal case. A picture on every prompt is noise, so one is only drawn when
      // that prompt has actually been given one in language/main.lua.
      if (icon !== "") {
         $("#gymp-icon").attr("class", "fa-solid " + icon);
      }

      $("#gymp").toggleClass("has-icon", icon !== "").addClass("is-on");
   }

   if (item.message === "GymPromptHide") {
      $("#gymp").removeClass("is-on");
   }

   if (item.message === "hidenotify") {
      $("#infonotifyshow").hide();
   }

   if (item.message === "playsound") {
      gymPlaySound(item.soundsrc, item.soundvolume);
   }
});

document.addEventListener("keydown", function (event) {
   if (event.key !== "Escape") {
      return;
   }

   if ($("#gym-confirm").hasClass("is-open")) {
      event.preventDefault();
      event.stopImmediatePropagation();
      gymConfirmClose();
      return;
   }

   if ($("#gymc-place").hasClass("is-open")) {
      event.preventDefault();
      event.stopImmediatePropagation();
      GymPlacement.close();
      gymSendNui("gymc_place_cancel", {});
      return;
   }

   if ($("#gym-entry").hasClass("is-open")) {
      gymSendNui("gyme_close");
      $("#gym-entry").removeClass("is-open");
      return;
   }

   if ($("#gym-buy").hasClass("is-open")) {
      gymSendNui("gymb_close");
      $("#gym-buy").removeClass("is-open");
      return;
   }

   if ($("#gym-managment").hasClass("is-open")) {
      gymSendNui("gymm_close");
      $("#gym-managment").removeClass("is-open");
      return;
   }

   if ($("#gym-shop").hasClass("is-open")) {
      gymSendNui("gyms_close");
      $("#gym-shop").removeClass("is-open");
      return;
   }

   if ($("#gym-stats").hasClass("is-open")) {
      gymSendNui("gymp_close");
      $("#gym-stats").removeClass("is-open");
      return;
   }

   if ($("#gym-machinepicker").hasClass("is-open")) {
      // The picker sits on top of the creator, it closes on its own without touching the creator.
      $("#gym-machinepicker").removeClass("is-open");
      gymSendNui("gymc_cancel");
      return;
   }

   if ($("#gym-creator").hasClass("is-open")) {
      gymSendNui("gymc_close");
      $("#gym-creator").removeClass("is-open");
   }
});

function gymSpec(rowsdata) {
   var html = "";

   if (!rowsdata) {
      return html;
   }

   for (var i = 0; i < rowsdata.length; i++) {
      html += '<div class="gym-spec-row">';
      html += '<div class="gym-spec-label">' + gymEscape(rowsdata[i].label) + "</div>";
      html += '<div class="gym-spec-value">' + gymEscape(rowsdata[i].value) + "</div>";
      html += "</div>";
   }

   return html;
}
