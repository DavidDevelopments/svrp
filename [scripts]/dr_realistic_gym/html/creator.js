// This script was leaked inside at TCHub Website so check that out https://tchub.st/dashboard

var CREATOR_STATE = {
   actions: { create: true, delete: true, removeownership: true, edit: true, tp: true },
   view: "home",
   editing: null,
   types: [],
   created: [],
   search: "",
   passdays: [7, 14, 30],
   shopitems: [],
   peds: [],
   pedanims: [],
   colors: {},
   defaults: {},
   gym: {}
};

var CREATOR_DISPLAYS = [2, 3, 4, 5, 6, 8];

var CREATOR_MARKERS = [1, 21, 23, 25, 27];

var CREATOR_HSV = { h: 300, s: 0.6, v: 1 };

function creatorHsvToHex(hdata, sdata, vdata) {
   var c = vdata * sdata;
   var x = c * (1 - Math.abs(((hdata / 60) % 2) - 1));
   var m = vdata - c;
   var r = 0;
   var g = 0;
   var b = 0;

   if (hdata < 60) { r = c; g = x; }
   else if (hdata < 120) { r = x; g = c; }
   else if (hdata < 180) { g = c; b = x; }
   else if (hdata < 240) { g = x; b = c; }
   else if (hdata < 300) { r = x; b = c; }
   else { r = c; b = x; }

   var hex = function (n) {
      var v = Math.round((n + m) * 255).toString(16);

      return v.length === 1 ? "0" + v : v;
   };

   return "#" + hex(r) + hex(g) + hex(b);
}

function creatorHexToHsv(hexdata) {
   var clean = String(hexdata).replace("#", "");

   if (clean.length !== 6) {
      return { h: 300, s: 0.6, v: 1 };
   }

   var r = parseInt(clean.substr(0, 2), 16) / 255;
   var g = parseInt(clean.substr(2, 2), 16) / 255;
   var b = parseInt(clean.substr(4, 2), 16) / 255;
   var max = Math.max(r, g, b);
   var min = Math.min(r, g, b);
   var d = max - min;
   var h = 0;

   if (d !== 0) {
      if (max === r) { h = 60 * (((g - b) / d) % 6); }
      else if (max === g) { h = 60 * ((b - r) / d + 2); }
      else { h = 60 * ((r - g) / d + 4); }
   }

   if (h < 0) { h = h + 360; }

   return { h: h, s: max === 0 ? 0 : d / max, v: max };
}

var CREATOR_COLORS = {
   "1": "#c1382b", "2": "#5cb85c", "3": "#3a6fb0", "5": "#f1c40f", "6": "#e07a3c",
   "7": "#b57ad6", "8": "#f08fbe", "17": "#e8a13a", "18": "#7fb3e8", "25": "#2f6f4f",
   "27": "#d1477a", "38": "#3b6fd6", "46": "#2ecc71", "47": "#ff66ff", "48": "#3ec6c6",
   "59": "#ff8c1a", "63": "#7a5cc6", "66": "#c3f53f", "83": "#c96fd8", "4": "#ffffff"
};

function creatorDefaultGym() {
   var passes = [];

   for (var i = 0; i < CREATOR_STATE.passdays.length; i++) {
      passes.push({ days: CREATOR_STATE.passdays[i], price: CREATOR_STATE.passdays[i] * 600, enabled: true });
   }

   var shop = [];

   for (var s = 0; s < CREATOR_STATE.shopitems.length; s++) {
      shop.push({
         item: CREATOR_STATE.shopitems[s].item,
         label: CREATOR_STATE.shopitems[s].label,
         price: CREATOR_STATE.shopitems[s].price || 0,
         enabled: true
      });
   }

   return {
      name: "",
      address: "",
      mode: "sale",
      price: 500000,
      entry: { minutes: 60, price: 1000 },
      passes: passes,
      points: { entry: null, mgmt: null, store: null, ped: null },
      ped: {
         enabled: false,
         model: (CREATOR_STATE.peds && CREATOR_STATE.peds[0]) || "a_m_y_musclbeac_01",
         heading: 0,
         anim: (CREATOR_STATE.pedanims[0] || {}).id || "clipboard"
      },
      blip: { enabled: true, sprite: 311, color: 47, scale: 0.8, display: 4 },
      shop: { enabled: true, separate: false, items: shop },
      item: { enabled: false, name: "gympass", days: 7 },
      hours: { enabled: false, open: 6, close: 23 },
      whitelist: { mode: "all", names: "" },
      markers: { enabled: true, type: 1, color: "#ff66ff" },
      machines: []
   };
}

function creatorPointLabel(pointdata) {
   if (!pointdata) {
      return null;
   }

   return Math.round(pointdata.x) + ", " + Math.round(pointdata.y) + ", " + Math.round(pointdata.z);
}

function creatorCan(actiondata) {
   // What this player may do comes from the permission block in configs/gyms.lua, so a read only
   // account never gets shown a button it would only be refused for pressing.
   return (CREATOR_STATE.actions || {})[actiondata] === true;
}

function creatorType(typedata) {
   for (var i = 0; i < CREATOR_STATE.types.length; i++) {
      if (CREATOR_STATE.types[i].type === typedata) {
         return CREATOR_STATE.types[i];
      }
   }

   return { type: typedata, label: typedata, icon: "fa-dumbbell" };
}

function creatorTypeArt(typedata) {
   if (typedata.image !== false) {
      return '<img src="' + (typedata.image || "img/machines/" + typedata.type + ".webp") + '" alt="" onerror="this.parentNode.innerHTML = \'<i class=&quot;fa-solid ' + (typedata.icon || "fa-dumbbell") + '&quot;></i>\'"/>';
   }

   return '<i class="fa-solid ' + (typedata.icon || "fa-dumbbell") + '"></i>';
}

function creatorShow(selectordata, showdata) {
   if (showdata === true) {
      $(selectordata).removeClass("gym-hidden");
   } else {
      $(selectordata).addClass("gym-hidden");
   }
}

function creatorSetToggle(idname, ondata) {
   var $group = $("#" + idname);

   $group.find(".gym-segment-item").removeClass("active");
   $group.find('.gym-segment-item[data-on="' + (ondata === true ? "1" : "0") + '"]').addClass("active");
}

function creatorSetPoint(idname, pointdata) {
   var $el = $("#gymc-point-" + idname);
   var label = creatorPointLabel(pointdata);

   if (label === null) {
      $el.addClass("gymc-empty").text(t("creator.notPlaced"));
   } else {
      $el.removeClass("gymc-empty").text(label);
   }
}

function creatorRenderPeds() {
   // A list, not a text box. Typing a model name from memory is how a gym ends up with a reception
   // ped that does not exist, and there is nothing on screen to tell you that happened. Anything
   // this server has goes in Config.GymPeds and then it is one of these.
   var html = "";

   for (var i = 0; i < CREATOR_STATE.peds.length; i++) {
      html += '<option value="' + gymEscape(CREATOR_STATE.peds[i]) + '">' + gymEscape(CREATOR_STATE.peds[i]) + "</option>";
   }

   $("#gymc-ped-model").html(html);
}

function creatorRenderPedAnims() {
   var html = "";

   for (var i = 0; i < CREATOR_STATE.pedanims.length; i++) {
      var anim = CREATOR_STATE.pedanims[i];

      html += '<option value="' + gymEscape(anim.id) + '">' + gymEscape(anim.name || anim.id) + "</option>";
   }

   $("#gymc-ped-anim").html(html);
}

function creatorRenderDisplays() {
   var html = "";

   for (var i = 0; i < CREATOR_DISPLAYS.length; i++) {
      html += '<option value="' + CREATOR_DISPLAYS[i] + '">' + t("creator.display" + CREATOR_DISPLAYS[i]) + "</option>";
   }

   $("#gymc-blip-display").html(html);
}

function creatorRenderMarkerOptions() {
   var gym = CREATOR_STATE.gym;
   var html = "";
   var i;

   for (i = 0; i < CREATOR_MARKERS.length; i++) {
      html += '<option value="' + CREATOR_MARKERS[i] + '">' + t("creator.marker" + CREATOR_MARKERS[i]) + "</option>";
   }

   $("#gymc-marker-type").html(html).val(gym.markers.type);

   CREATOR_HSV = creatorHexToHsv(gym.markers.color);
   creatorRenderPicker();
}

function creatorRenderPicker() {
   var hex = creatorHsvToHex(CREATOR_HSV.h, CREATOR_HSV.s, CREATOR_HSV.v);

   CREATOR_STATE.gym.markers.color = hex;

   $("#gymc-cp-area").css("background",
      "linear-gradient(to top, #000, transparent), linear-gradient(to right, #fff, " + creatorHsvToHex(CREATOR_HSV.h, 1, 1) + ")");
   $("#gymc-cp-dot").css("left", CREATOR_HSV.s * 100 + "%").css("top", (1 - CREATOR_HSV.v) * 100 + "%").css("background", hex);
   $("#gymc-cp-huedot").css("top", (CREATOR_HSV.h / 360) * 100 + "%");
   $("#gymc-marker-preview").css("background", hex);
   $("#gymc-cp-hex").val(hex);
}

function creatorRenderSwatches() {
   var gym = CREATOR_STATE.gym;
   var html = "";

   for (var key in CREATOR_STATE.colors) {
      html += '<button class="gymc-swatch-btn' + (Number(key) === gym.blip.color ? " active" : "") + '" data-color="' + key + '" title="' + key + '" style="background:' + CREATOR_STATE.colors[key] + '"></button>';
   }

   $("#gymc-colors").html(html);
}

function creatorRenderPasses() {
   var gym = CREATOR_STATE.gym;
   var html = "";

   for (var i = 0; i < gym.passes.length; i++) {
      var pass = gym.passes[i];
      var on = pass.enabled === true;

      html += '<div class="gym-row' + (on ? "" : " gym-row-off") + '">';
      html += '<div class="gym-row-text">';
      html += '<div class="gym-row-title">' + t("creator.passTitle", { days: pass.days }) + "</div>";
      html += '<div class="gym-row-sub">' + t("creator.passSub", { price: gymMoney(Math.round(pass.price / pass.days)) }) + "</div>";
      html += "</div>";
      html += '<div class="gym-row-right">';
      html += '<div class="gym-input"><span class="gym-input-prefix">' + gymPrefix() + '</span><input class="gymc-pass-price" type="number" min="0" step="100" data-days="' + pass.days + '" value="' + pass.price + '"/></div>';
      html += '<div class="gym-segment gymc-pass-toggle" data-days="' + pass.days + '">';
      html += '<button class="gym-segment-item' + (on ? " active" : "") + '" data-on="1">' + t("ui.on") + "</button>";
      html += '<button class="gym-segment-item' + (on ? "" : " active") + '" data-on="0">' + t("ui.off") + "</button>";
      html += "</div>";
      html += "</div>";
      html += "</div>";
   }

   if (html === "") {
      html = '<div class="gym-empty">' + t("creator.noPassLengths") + "</div>";
   }

   $("#gymc-pass-list").html(html);
}

function creatorRenderShop() {
   var items = CREATOR_STATE.gym.shop.items;
   var html = "";

   for (var i = 0; i < items.length; i++) {
      var item = items[i];
      var on = item.enabled === true;

      html += '<div class="gym-row' + (on ? "" : " gym-row-off") + '">';
      html += '<div class="gym-row-left">';
      html += '<div class="gym-row-thumb"><img src="' + (item.image || "img/supplements/" + item.item + ".webp") + '" alt=""/></div>';
      html += '<div class="gym-row-text">';
      html += '<div class="gym-row-title">' + item.label + "</div>";
      html += '<div class="gym-row-sub">' + t("creator.shopItemSub") + "</div>";
      html += "</div>";
      html += "</div>";
      html += '<div class="gym-row-right">';
      html += '<div class="gym-input"><span class="gym-input-prefix">' + gymPrefix() + '</span><input class="gymc-shop-price" type="number" min="0" step="10" data-item="' + item.item + '" value="' + item.price + '"/></div>';
      html += '<div class="gym-segment gymc-shop-toggle" data-item="' + item.item + '">';
      html += '<button class="gym-segment-item' + (on ? " active" : "") + '" data-on="1">' + t("ui.on") + "</button>";
      html += '<button class="gym-segment-item' + (on ? "" : " active") + '" data-on="0">' + t("ui.off") + "</button>";
      html += "</div>";
      html += "</div>";
      html += "</div>";
   }

   if (html === "") {
      html = '<div class="gym-empty">' + t("creator.noShopItems") + "</div>";
   }

   $("#gymc-shop-list").html(html);
}

function creatorRenderMachines() {
   var machines = CREATOR_STATE.gym.machines;
   var html = "";

   for (var i = 0; i < machines.length; i++) {
      var type = creatorType(machines[i].type);

      html += '<div class="gym-row">';
      html += '<div class="gym-row-left">';
      html += '<div class="gym-row-icon">' + creatorTypeArt(type) + "</div>";
      html += '<div class="gym-row-text">';
      html += '<div class="gym-row-title">' + type.label + "</div>";
      html += '<div class="gym-row-sub">' + creatorPointLabel(machines[i].coords) + "</div>";
      html += "</div>";
      html += "</div>";
      html += '<div class="gym-row-right"><div class="gymc-row-actions">';
      html += '<button class="gym-button gym-button-icon gymc-machine-move" data-index="' + i + '" title="' + t("creator.moveMachine") + '"><i class="fa-solid fa-up-down-left-right"></i></button>';
      html += '<button class="gym-button gym-button-icon gymc-machine-copy" data-index="' + i + '" title="' + t("creator.duplicate") + '"><i class="fa-regular fa-clone"></i></button>';
      html += '<button class="gym-button gym-button-icon gymc-machine-tp" data-index="' + i + '" title="' + t("creator.teleport") + '"><i class="fa-solid fa-location-crosshairs"></i></button>';
      html += '<button class="gym-button gym-button-icon gymc-machine-remove" data-index="' + i + '" title="' + t("creator.remove") + '"><i class="fa-regular fa-trash-can"></i></button>';
      html += "</div></div>";
      html += "</div>";
   }

   if (html === "") {
      html = '<div class="gym-empty">' + t("creator.noMachines") + "</div>";
   }

   $("#gymc-machines-list").html(html);
   $("#gymc-nav-machines").text(machines.length);
}

function creatorTypeCounts() {
   // How many of each type are already standing in this gym.
   var counts = {};
   var machines = (CREATOR_STATE.gym && CREATOR_STATE.gym.machines) || [];
   var i;

   for (i = 0; i < machines.length; i++) {
      var name = machines[i].type;

      counts[name] = (counts[name] || 0) + 1;
   }

   return counts;
}

function creatorRenderTypes() {
   var html = "";

   // Twenty tiles that all look the same, and no way to tell which of them you have already put
   // down. The mark is on the ones you have NOT -- those are the ones you are looking for when you
   // open this, and a gym is finished when there are none left that you meant to add.
   var counts = creatorTypeCounts();

   for (var i = 0; i < CREATOR_STATE.types.length; i++) {
      var type = CREATOR_STATE.types[i];
      var count = counts[type.type] || 0;

      html += '<button class="gymc-type" data-type="' + type.type + '">';

      if (count > 0) {
         html += '<span class="gymc-type-tag" title="' + t("creator.inGymCount", { count: count })
               + '">' + count + "</span>";
      } else {
         html += '<span class="gymc-type-tag is-new" title="' + t("creator.notInGym") + '"></span>';
      }

      html += '<div class="gymc-type-icon">' + creatorTypeArt(type) + "</div>";
      html += '<div class="gymc-type-title">' + type.label + "</div>";
      html += "</button>";
   }

   if (html === "") {
      html = '<div class="gym-empty">' + t("creator.noTypes") + "</div>";
   }

   $("#gymc-typegrid").html(html);
}

function creatorRenderHero() {
   var gym = CREATOR_STATE.gym;
   var sections = ["details", "location", "reception", "blip", "supplements", "machines"];
   var parts = [];
   var done = 0;
   var i;

   $("#gymc-hero-name").text(gym.name || t("creator.untitled"));
   $("#gymc-hero-address").text(gym.address || t("creator.addressPending"));

   if (gym.mode !== "free") {
      sections.push("pricing");
   }

   for (i = 0; i < sections.length; i++) {
      if (sections[i] === "machines") {
         if (gym.machines.length > 0) {
            done = done + 1;
         }
      } else if (creatorSectionDone(sections[i]) === true) {
         done = done + 1;
      }
   }

   $("#gymc-hero-steps").text(done + " / " + sections.length);
   $("#gymc-hero-meter").css("width", (done / sections.length) * 100 + "%");

   if (gym.mode === "sale") {
      parts.push(t("creator.chipSale", { price: gymMoney(gym.price) }));
   } else if (gym.mode === "city") {
      parts.push(t("creator.modeCity"));
   } else {
      parts.push(t("creator.modeFree"));
   }

   parts.push(t("creator.chipMachines", { count: gym.machines.length }));

   if (gym.shop.enabled === true) {
      parts.push(t("creator.chipStore"));
   }

   $("#gymc-hero-meta").text(parts.join(" \u00b7 "));
}

function creatorSectionDone(keydata) {
   var gym = CREATOR_STATE.gym;

   if (keydata === "details") {
      return String(gym.name).trim() !== "" && (gym.mode !== "sale" || gym.price > 0);
   }

   if (keydata === "location") {
      if (!gym.points.entry) {
         return false;
      }

      if (gym.mode !== "free" && !gym.points.mgmt) {
         return false;
      }

      return true;
   }

   if (keydata === "reception") {
      return gym.ped.enabled !== true || gym.points.ped !== null;
   }

   if (keydata === "blip") {
      return true;
   }

   if (keydata === "pricing") {
      return gym.mode === "free" || gym.entry.price > 0;
   }

   if (keydata === "supplements") {
      return true;
   }

   return true;
}

function creatorRenderNav() {
   $(".gymc-nav-state").each(function () {
      var key = $(this).data("state");

      $(this).removeClass("is-done");

      if (creatorSectionDone(key) === true) {
         $(this).addClass("is-done");
      }
   });
}

function creatorRenderConditionals() {
   var gym = CREATOR_STATE.gym;
   var owned = gym.mode !== "free";

   creatorShow(".gymc-ped-field", gym.ped.enabled === true);
   creatorShow(".gymc-ped-off", gym.ped.enabled !== true);
   creatorShow(".gymc-blip-field", gym.blip.enabled === true);
   creatorShow(".gymc-blip-off", gym.blip.enabled !== true);
   creatorShow(".gymc-store-field", gym.shop.enabled === true);
   creatorShow(".gymc-store-off", gym.shop.enabled !== true);

   // The counter only has to be placed when the store is actually sold from one.
   creatorShow(".gymc-store-point", gym.shop.enabled === true && gym.shop.separate === true);
   creatorShow(".gymc-item-field", gym.item.enabled === true && owned);
   creatorShow(".gymc-owned-field", owned);
   creatorShow(".gymc-sale-field", gym.mode === "sale");
   creatorShow(".gymc-hours-field", gym.hours.enabled === true);
   creatorShow(".gymc-hours-off", gym.hours.enabled !== true);
   creatorShow(".gymc-marker-field", gym.markers.enabled === true);
   creatorShow(".gymc-marker-off", gym.markers.enabled !== true);
   creatorShow(".gymc-whitelist-field", gym.whitelist.mode !== "all");

   $("#gymc-whitelist-title").text(t("creator.whitelistJobs"));

   creatorShow('.gymc-nav-item[data-section="pricing"]', owned);

   if (owned === false && $('.gymc-nav-item[data-section="pricing"]').hasClass("active")) {
      creatorActivateSection("details");
   }
}

function creatorValidate() {
   var gym = CREATOR_STATE.gym;
   var errors = [];

   if (!String(gym.name).trim()) {
      errors.push(t("creator.errName"));
   }

   if (!gym.points.entry) {
      errors.push(t("creator.errEntry"));
   }

   if (gym.mode !== "free" && !gym.points.mgmt) {
      errors.push(t("creator.errMgmt"));
   }

   if (gym.ped.enabled === true && !gym.points.ped) {
      errors.push(t("creator.errPed"));
   }

   if (gym.machines.length === 0) {
      errors.push(t("creator.errMachines"));
   }

   return errors;
}

var CREATOR_SCENE_TIMER = null;
var CREATOR_SCENE_LAST = "";

function creatorScene(forcedata) {
   // Everything placed so far, sent to the game so it can stand there while the gym is being built.
   // Debounced, because it is called from every render and most of those change nothing.
   window.clearTimeout(CREATOR_SCENE_TIMER);

   CREATOR_SCENE_TIMER = window.setTimeout(function () {
      var gym = CREATOR_STATE.gym || {};

      // Only while a gym is actually being edited. Back on the list there is nothing to stand up.
      if (CREATOR_STATE.view !== "edit" || !gym.points) {
         if (CREATOR_SCENE_LAST !== "") {
            CREATOR_SCENE_LAST = "";
            gymSendNui("gymc_scene", { points: {}, machines: [], ped: null });
         }

         return;
      }

      var payload = {
         points: {
            entry: gym.points.entry || null,
            mgmt: gym.points.mgmt || null,
            store: gym.shop && gym.shop.enabled === true && gym.shop.separate === true
               ? gym.points.store || null
               : null,
            ped: gym.points.ped || null
         },
         ped: gym.ped
            ? {
                 enabled: gym.ped.enabled === true,
                 model: gym.ped.model || "",
                 heading: Number(gym.ped.heading) || 0,
                 anim: gym.ped.anim || ""
              }
            : null,
         machines: (gym.machines || []).map(function (m) {
            return { type: m.type, coords: m.coords, rotation: m.rotation };
         }),
         // The one being dragged right now is already on screen as the placer's own object.
         skipindex: CREATOR_PLACING_INDEX
      };

      var signature = JSON.stringify(payload);

      if (signature === CREATOR_SCENE_LAST && forcedata !== true) {
         return;
      }

      CREATOR_SCENE_LAST = signature;

      gymSendNui("gymc_scene", payload);
   }, 120);
}

// Which machine row is out being moved, so the scene does not draw it twice.
var CREATOR_PLACING_INDEX = null;

function creatorRenderHint() {
   var errors = creatorValidate();

   creatorRenderNav();
   creatorRenderHero();
   creatorScene();

   if (errors.length === 0) {
      $("#gymc-hint").removeClass("is-bad").text(t("creator.readyToSave"));
      $("#gymc-save").removeClass("is-disabled");
      return;
   }

   $("#gymc-hint").addClass("is-bad").text(errors[0]);
   $("#gymc-save").addClass("is-disabled");
}

function creatorRenderFields() {
   var gym = CREATOR_STATE.gym;

   $("#gymc-name").val(gym.name);

   if (gym.address) {
      $("#gymc-address").removeClass("gymc-empty").text(gym.address);
   } else {
      $("#gymc-address").addClass("gymc-empty").text(t("creator.addressWaiting"));
   }

   creatorSetPoint("entry", gym.points.entry);
   creatorSetPoint("mgmt", gym.points.mgmt);
   creatorSetPoint("store", gym.points.store);
   creatorSetPoint("ped", gym.points.ped);

   creatorSetToggle("gymc-ped-on", gym.ped.enabled);
   $("#gymc-ped-model").val(gym.ped.model);
   $("#gymc-ped-anim").val(gym.ped.anim || (CREATOR_STATE.pedanims[0] || {}).id || "clipboard");
   $("#gymc-ped-heading").val(Math.round(gym.ped.heading));

   creatorSetToggle("gymc-blip-on", gym.blip.enabled);
   $("#gymc-blip-sprite").val(gym.blip.sprite);
   $("#gymc-blip-color").val(gym.blip.color);
   $("#gymc-blip-scale").val(gym.blip.scale);
   $("#gymc-blip-display").val(gym.blip.display);
   creatorRenderSwatches();

   $("#gymc-mode").find(".gym-segment-item").removeClass("active");
   $("#gymc-mode").find('.gym-segment-item[data-mode="' + gym.mode + '"]').addClass("active");
   $("#gymc-price").val(gym.price);

   $("#gymc-entry-minutes").val(gym.entry.minutes);
   $("#gymc-entry-price").val(gym.entry.price);
   $("#gymc-entry-note").text(t("creator.entryPriceSub"));

   creatorSetToggle("gymc-store-on", gym.shop.enabled);
   creatorSetToggle("gymc-store-separate", gym.shop.separate === true);
   creatorSetToggle("gymc-item-on", gym.item.enabled);
   $("#gymc-item-name").val(gym.item.name);
   $("#gymc-item-days").val(gym.item.days);

   creatorSetToggle("gymc-hours-on", gym.hours.enabled);
   $("#gymc-hours-open").val(gym.hours.open);
   $("#gymc-hours-close").val(gym.hours.close);
   $("#gymc-hours-note").text(t("creator.hoursCloseSub"));

   $("#gymc-whitelist").find(".gym-segment-item").removeClass("active");
   $("#gymc-whitelist").find('.gym-segment-item[data-wl="' + gym.whitelist.mode + '"]').addClass("active");
   $("#gymc-whitelist-names").val(gym.whitelist.names);

   creatorSetToggle("gymc-marker-on", gym.markers.enabled);
   creatorRenderMarkerOptions();

   creatorRenderPasses();
   creatorRenderShop();
   creatorRenderMachines();
   creatorRenderConditionals();
   creatorRenderHint();
}

function creatorRenderList() {
   var query = String(CREATOR_STATE.search).toLowerCase();
   var html = "";

   for (var i = 0; i < CREATOR_STATE.created.length; i++) {
      var gym = CREATOR_STATE.created[i];

      if (query && (gym.name + " " + gym.address).toLowerCase().indexOf(query) === -1) {
         continue;
      }

      html += '<div class="gym-row">';
      html += '<div class="gym-row-left">';
      html += '<div class="gym-row-icon"><i class="fa-solid fa-dumbbell"></i></div>';
      html += '<div class="gym-row-text">';
      html += '<div class="gym-row-title">' + gymEscape(gym.name) + "</div>";
      html += '<div class="gym-row-sub">' + t("creator.listSub", { address: gymEscape(gym.address || "-"), machines: gym.machines || 0, owner: gymEscape(gym.owner || t("creator.noOwner")) }) + "</div>";
      html += "</div>";
      html += "</div>";
      html += '<div class="gym-row-right"><div class="gymc-row-actions">';

      if (creatorCan("tp")) {
         html += '<button class="gym-button gym-button-icon gymc-gym-tp" data-gym="' + gym.gymid + '" title="' + t("creator.teleport") + '"><i class="fa-solid fa-location-crosshairs"></i></button>';
      }

      if (creatorCan("edit")) {
         html += '<button class="gym-button gym-button-icon gymc-gym-edit" data-gym="' + gym.gymid + '" title="' + t("creator.edit") + '"><i class="fa-solid fa-pen"></i></button>';
      }

      if (creatorCan("removeownership") && gym.owner) {
         html += '<button class="gym-button gym-button-icon gymc-gym-owner" data-gym="' + gym.gymid + '" title="' + t("creator.removeOwner") + '"><i class="fa-solid fa-user-slash"></i></button>';
      }

      if (creatorCan("delete")) {
         html += '<button class="gym-button gym-button-icon gymc-gym-remove" data-gym="' + gym.gymid + '" title="' + t("creator.remove") + '"><i class="fa-regular fa-trash-can"></i></button>';
      }

      html += "</div></div>";
      html += "</div>";
   }

   if (html === "") {
      html = '<div class="gym-empty">' + t("creator.noGyms") + "</div>";
   }

   $("#gymc-list").html(html);

   var owned = 0;
   var sale = 0;

   for (var c = 0; c < CREATOR_STATE.created.length; c++) {
      if (CREATOR_STATE.created[c].owner) {
         owned = owned + 1;
      } else if (CREATOR_STATE.created[c].mode !== "free") {
         sale = sale + 1;
      }
   }

   $("#gymc-stat-total").text(CREATOR_STATE.created.length);
   $("#gymc-stat-owned").text(owned);
   $("#gymc-stat-sale").text(sale);
}

function creatorShowView(viewdata) {
   CREATOR_STATE.view = viewdata;

   $(".gymc-view").removeClass("active");
   $("#gymc-" + viewdata).addClass("active");

   if (viewdata === "list-view") {
      creatorRenderList();
   }

   // Walking away from a gym takes its preview down with it, otherwise the machines you were just
   // laying out are still standing there while you look at the list.
   creatorScene(true);
}

function creatorActivateSection(keydata) {
   $(".gymc-nav-item").removeClass("active");
   $('.gymc-nav-item[data-section="' + keydata + '"]').addClass("active");
   $(".gymc-section").removeClass("active");
   $('.gymc-section[data-section="' + keydata + '"]').addClass("active");
}

function creatorOpenEditor(gymdata, editingdata) {
   CREATOR_STATE.gym = gymdata;
   CREATOR_STATE.editing = editingdata || null;

   $("#gymc-sub").text(editingdata ? t("creator.editing", { name: gymdata.name }) : t("creator.subtitle"));
   $("#gymc-save-label").text(editingdata ? t("creator.saveChanges") : t("creator.createGym"));

   creatorActivateSection("details");
   creatorRenderFields();
   creatorShowView("edit");
}

function creatorPreviewBlip() {
   gymSendNui("gymc_blip", {
      enabled: CREATOR_STATE.gym.blip.enabled,
      sprite: CREATOR_STATE.gym.blip.sprite,
      color: CREATOR_STATE.gym.blip.color,
      scale: CREATOR_STATE.gym.blip.scale,
      display: CREATOR_STATE.gym.blip.display,
      coords: CREATOR_STATE.gym.points.entry
   });
}

$(document).on("click", ".gymc-nav-item", function () {
   creatorActivateSection($(this).data("section"));
});

$(document).on("click", "#gymc-info-new", function () {
   creatorOpenEditor(creatorDefaultGym(), null);
});

$(document).on("click", "#gymc-info-list", function () {
   creatorShowView("list-view");
});

$(document).on("click", "#gymc-new", function () {
   creatorOpenEditor(creatorDefaultGym(), null);
});

$(document).on("click", "#gymc-open-list", function () {
   creatorShowView("list-view");
});

$(document).on("click", "#gymc-back-list, #gymc-cancel", function () {
   creatorShowView("home");
   gymSendNui("gymc_cancel");
});

$(document).on("input", "#gymc-search", function () {
   CREATOR_STATE.search = $(this).val();
   creatorRenderList();
});

$(document).on("input", "#gymc-name", function () {
   CREATOR_STATE.gym.name = $(this).val();
   creatorRenderHint();
});

$(document).on("change", "#gymc-ped-anim", function () {
   CREATOR_STATE.gym.ped.anim = $(this).val();

   // The reception in the preview picks the new idle up straight away, so it can be judged rather
   // than imagined from a name in a list.
   creatorScene(true);
   gymSendNui("gymc_ped_preview", {
      enabled: CREATOR_STATE.gym.ped.enabled,
      model: CREATOR_STATE.gym.ped.model,
      anim: CREATOR_STATE.gym.ped.anim
   });
});

$(document).on("change", "#gymc-ped-model", function () {
   CREATOR_STATE.gym.ped.model = $(this).val();

   // The reception in the preview changes to the new ped straight away, same as the idle does.
   creatorScene(true);
   gymSendNui("gymc_ped_preview", {
      enabled: CREATOR_STATE.gym.ped.enabled,
      model: CREATOR_STATE.gym.ped.model,
      anim: CREATOR_STATE.gym.ped.anim
   });
});

$(document).on("input", "#gymc-ped-heading", function () {
   CREATOR_STATE.gym.ped.heading = Number($(this).val()) || 0;
   gymSendNui("gymc_ped_heading", { heading: CREATOR_STATE.gym.ped.heading });
});

$(document).on("input", "#gymc-blip-sprite", function () {
   CREATOR_STATE.gym.blip.sprite = Number($(this).val()) || 1;
   creatorRenderSwatches();
   creatorPreviewBlip();
});

$(document).on("input", "#gymc-blip-color", function () {
   CREATOR_STATE.gym.blip.color = Number($(this).val()) || 0;
   creatorRenderSwatches();
   creatorPreviewBlip();
});

$(document).on("click", "#gymc-colors .gymc-swatch-btn", function () {
   CREATOR_STATE.gym.blip.color = Number($(this).data("color"));
   $("#gymc-blip-color").val(CREATOR_STATE.gym.blip.color);
   creatorRenderSwatches();
   creatorPreviewBlip();
});

$(document).on("input", "#gymc-blip-scale", function () {
   CREATOR_STATE.gym.blip.scale = Number($(this).val()) || 0.8;
   creatorPreviewBlip();
});

$(document).on("change", "#gymc-blip-display", function () {
   CREATOR_STATE.gym.blip.display = Number($(this).val()) || 4;
   creatorPreviewBlip();
});

$(document).on("input", "#gymc-price", function () {
   CREATOR_STATE.gym.price = Number($(this).val()) || 0;
   creatorRenderHint();
});

$(document).on("input", "#gymc-entry-minutes", function () {
   CREATOR_STATE.gym.entry.minutes = Number($(this).val()) || 60;
});

$(document).on("input", "#gymc-entry-price", function () {
   CREATOR_STATE.gym.entry.price = Number($(this).val()) || 0;
   creatorRenderHint();
});

$(document).on("input", ".gymc-pass-price", function () {
   var days = Number($(this).data("days"));

   for (var i = 0; i < CREATOR_STATE.gym.passes.length; i++) {
      if (CREATOR_STATE.gym.passes[i].days === days) {
         CREATOR_STATE.gym.passes[i].price = Number($(this).val()) || 0;
      }
   }
});

$(document).on("click", ".gymc-pass-toggle .gym-segment-item", function () {
   var days = Number($(this).closest(".gym-segment").data("days"));
   var on = $(this).data("on") === "1" || $(this).data("on") === 1;

   for (var i = 0; i < CREATOR_STATE.gym.passes.length; i++) {
      if (CREATOR_STATE.gym.passes[i].days === days) {
         CREATOR_STATE.gym.passes[i].enabled = on;
      }
   }

   creatorRenderPasses();
});

$(document).on("input", ".gymc-shop-price", function () {
   var itemname = $(this).data("item");

   for (var i = 0; i < CREATOR_STATE.gym.shop.items.length; i++) {
      if (CREATOR_STATE.gym.shop.items[i].item === itemname) {
         CREATOR_STATE.gym.shop.items[i].price = Number($(this).val()) || 0;
      }
   }
});

$(document).on("click", ".gymc-shop-toggle .gym-segment-item", function () {
   var itemname = $(this).closest(".gym-segment").data("item");
   var on = $(this).data("on") === "1" || $(this).data("on") === 1;

   for (var i = 0; i < CREATOR_STATE.gym.shop.items.length; i++) {
      if (CREATOR_STATE.gym.shop.items[i].item === itemname) {
         CREATOR_STATE.gym.shop.items[i].enabled = on;
      }
   }

   creatorRenderShop();
});

$(document).on("input", "#gymc-item-name", function () {
   CREATOR_STATE.gym.item.name = $(this).val();
});

$(document).on("input", "#gymc-item-days", function () {
   CREATOR_STATE.gym.item.days = Number($(this).val()) || 1;
});

$(document).on("click", "#gymc-mode .gym-segment-item", function () {
   CREATOR_STATE.gym.mode = $(this).data("mode");
   $("#gymc-mode").find(".gym-segment-item").removeClass("active");
   $(this).addClass("active");
   creatorRenderConditionals();
   creatorRenderHint();
});

$(document).on("click", ".gymc-toggle .gym-segment-item", function () {
   var on = $(this).data("on") === "1" || $(this).data("on") === 1;
   var group = $(this).closest(".gym-segment").attr("id");

   $(this).closest(".gym-segment").find(".gym-segment-item").removeClass("active");
   $(this).addClass("active");

   if (group === "gymc-ped-on") {
      CREATOR_STATE.gym.ped.enabled = on;
      gymSendNui("gymc_ped_preview", {
         enabled: on,
         model: CREATOR_STATE.gym.ped.model,
         anim: CREATOR_STATE.gym.ped.anim
      });
   }

   if (group === "gymc-blip-on") {
      CREATOR_STATE.gym.blip.enabled = on;
      creatorPreviewBlip();
   }

   if (group === "gymc-store-on") {
      CREATOR_STATE.gym.shop.enabled = on;
   }

   if (group === "gymc-store-separate") {
      CREATOR_STATE.gym.shop.separate = on;
   }

   if (group === "gymc-item-on") {
      CREATOR_STATE.gym.item.enabled = on;
   }

   if (group === "gymc-hours-on") {
      CREATOR_STATE.gym.hours.enabled = on;
   }

   if (group === "gymc-marker-on") {
      CREATOR_STATE.gym.markers.enabled = on;
      creatorPreviewMarker();
   }

   creatorRenderConditionals();
   creatorRenderHint();
});

function creatorPreviewMarker() {
   gymSendNui("gymc_marker", {
      enabled: CREATOR_STATE.gym.markers.enabled,
      type: CREATOR_STATE.gym.markers.type,
      color: CREATOR_STATE.gym.markers.color,
      coords: CREATOR_STATE.gym.points.entry
   });
}

$(document).on("input", "#gymc-hours-open", function () {
   CREATOR_STATE.gym.hours.open = Number($(this).val()) || 0;
});

$(document).on("input", "#gymc-hours-close", function () {
   CREATOR_STATE.gym.hours.close = Number($(this).val()) || 0;
});

$(document).on("click", "#gymc-whitelist .gym-segment-item", function () {
   CREATOR_STATE.gym.whitelist.mode = $(this).data("wl");
   $("#gymc-whitelist").find(".gym-segment-item").removeClass("active");
   $(this).addClass("active");
   creatorRenderConditionals();
});

$(document).on("input", "#gymc-whitelist-names", function () {
   CREATOR_STATE.gym.whitelist.names = $(this).val();
});

$(document).on("change", "#gymc-marker-type", function () {
   CREATOR_STATE.gym.markers.type = Number($(this).val()) || 1;
   creatorPreviewMarker();
});

function creatorPickArea(event) {
   var el = document.getElementById("gymc-cp-area");
   var box = el.getBoundingClientRect();
   var x = (event.clientX - box.left) / box.width;
   var y = (event.clientY - box.top) / box.height;

   CREATOR_HSV.s = Math.max(0, Math.min(1, x));
   CREATOR_HSV.v = Math.max(0, Math.min(1, 1 - y));
   creatorRenderPicker();
   creatorPreviewMarker();
}

function creatorPickHue(event) {
   var el = document.getElementById("gymc-cp-hue");
   var box = el.getBoundingClientRect();
   var y = (event.clientY - box.top) / box.height;

   CREATOR_HSV.h = Math.max(0, Math.min(359.9, y * 360));
   creatorRenderPicker();
   creatorPreviewMarker();
}

document.addEventListener("mousedown", function (event) {
   var area = document.getElementById("gymc-cp-area");
   var hue = document.getElementById("gymc-cp-hue");

   if (area && area.contains(event.target)) {
      creatorPickArea(event);

      var moveArea = function (e) { creatorPickArea(e); };
      var upArea = function () {
         document.removeEventListener("mousemove", moveArea);
         document.removeEventListener("mouseup", upArea);
      };

      document.addEventListener("mousemove", moveArea);
      document.addEventListener("mouseup", upArea);
      return;
   }

   if (hue && hue.contains(event.target)) {
      creatorPickHue(event);

      var moveHue = function (e) { creatorPickHue(e); };
      var upHue = function () {
         document.removeEventListener("mousemove", moveHue);
         document.removeEventListener("mouseup", upHue);
      };

      document.addEventListener("mousemove", moveHue);
      document.addEventListener("mouseup", upHue);
   }
});

$(document).on("click", "#gymc-marker-preview", function () {
   var $pop = $("#gymc-cp-pop");

   if (!$pop.hasClass("gym-hidden")) {
      $pop.addClass("gym-hidden");
      return;
   }

   var box = this.getBoundingClientRect();
   var left = box.right - 258;
   var top = box.bottom + 10;

   if (left < 12) {
      left = 12;
   }

   if (top + 210 > window.innerHeight) {
      top = box.top - 220;
   }

   $pop.css("left", left + "px").css("top", top + "px").removeClass("gym-hidden");
   creatorRenderPicker();
});

$(document).on("click", "#gymc-cp-done", function () {
   $("#gymc-cp-pop").addClass("gym-hidden");
});

$(document).on("input", "#gymc-cp-hex", function () {
   var value = String($(this).val());

   if (/^#?[0-9a-fA-F]{6}$/.test(value)) {
      CREATOR_HSV = creatorHexToHsv(value);
      creatorRenderPicker();
      creatorPreviewMarker();
   }
});

$(document).on("click", "#gymc-test", function () {
   gymSendNui("gymc_test", { gym: CREATOR_STATE.gym });
});

$(document).on("click", ".gymc-place", function () {
   // The ped placer needs the model, it spawns the real ped as the preview instead of a marker.
   gymSendNui("gymc_point", {
      point: $(this).data("point"),
      model: (CREATOR_STATE.gym.ped || {}).model || "",
      anim: (CREATOR_STATE.gym.ped || {}).anim || ""
   });
});

$(document).on("click", "#gymc-add-machine", function () {
   creatorRenderTypes();
   $("#gym-machinepicker").addClass("is-open");
});

$(document).on("click", "#gymc-picker-close", function () {
   $("#gym-machinepicker").removeClass("is-open");
});

$(document).on("click", ".gymc-type", function () {
   $("#gym-machinepicker").removeClass("is-open");

   CREATOR_PLACING_INDEX = null;

   gymSendNui("gymc_machine_add", { type: $(this).data("type") });
});

$(document).on("click", ".gymc-machine-move", function () {
   var moveindex = Number($(this).data("index"));

   // While it is out being moved the scene must not draw a second copy of it standing in the old
   // spot, or you end up lining the new one up against a ghost.
   CREATOR_PLACING_INDEX = moveindex;
   creatorScene(true);

   gymSendNui("gymc_machine_move", { index: moveindex, machine: CREATOR_STATE.gym.machines[moveindex] });
});

$(document).on("click", ".gymc-machine-copy", function () {
   var copyindex = Number($(this).data("index"));
   var source = CREATOR_STATE.gym.machines[copyindex];

   if (!source) {
      return;
   }

   // A new one, not a move: the original stays exactly where it is and the copy comes out already
   // turned the same way, standing a step to the side so it is not hidden inside its own original.
   CREATOR_PLACING_INDEX = null;

   gymSendNui("gymc_machine_duplicate", { machine: source });
});

$(document).on("click", ".gymc-machine-tp", function () {
   var tpindex = Number($(this).data("index"));

   gymSendNui("gymc_machine_tp", { index: tpindex, machine: CREATOR_STATE.gym.machines[tpindex] });
});

$(document).on("click", ".gymc-machine-remove", function () {
   var index = Number($(this).data("index"));

   CREATOR_STATE.gym.machines.splice(index, 1);
   creatorRenderMachines();
   creatorRenderHint();
   gymSendNui("gymc_machine_remove", { index: index });
});

$(document).on("click", ".gymc-gym-edit", function () {
   gymSendNui("gymc_load", { gymid: $(this).data("gym") });
});

$(document).on("click", ".gymc-gym-tp", function () {
   gymSendNui("gymc_tp", { gymid: $(this).data("gym") });
});

// Deleting a gym or taking one off its owner cannot be undone and there is real money behind both,
// so neither happens on one click. The dialog itself is gymConfirm in scripts.js -- the management
// panel needs the same one for selling and handing over a gym.

function creatorGymById(gymiddata) {
   for (var i = 0; i < CREATOR_STATE.created.length; i++) {
      if (CREATOR_STATE.created[i].gymid === gymiddata) {
         return CREATOR_STATE.created[i];
      }
   }

   return null;
}

$(document).on("click", ".gymc-gym-remove", function () {
   var gymid = $(this).data("gym");
   var gym = creatorGymById(gymid) || {};

   gymConfirm({
      panel: "creator",
      icon: "fa-trash-can",
      title: t("creator.confirmRemoveTitle"),
      sub: gym.name || gymid,
      body: t("creator.confirmRemoveBody", { name: gymEscape(gym.name || gymid) }),
      ok: t("creator.confirmRemoveOk"),
      onyes: function () {
         gymSendNui("gymc_remove", { gymid: gymid });
      }
   });
});

$(document).on("click", ".gymc-gym-owner", function () {
   var gymid = $(this).data("gym");
   var gym = creatorGymById(gymid) || {};

   gymConfirm({
      panel: "creator",
      icon: "fa-user-slash",
      title: t("creator.confirmOwnerTitle"),
      sub: gym.name || gymid,
      body: t("creator.confirmOwnerBody", {
         name: gymEscape(gym.name || gymid),
         owner: gymEscape(gym.owner || t("creator.noOwner"))
      }),
      ok: t("creator.confirmOwnerOk"),
      onyes: function () {
         gymSendNui("gymc_owner", { gymid: gymid });
      }
   });
});

var CREATOR_SAVING = false;

$(document).on("click", "#gymc-save", function () {
   if ($(this).hasClass("is-disabled") || CREATOR_SAVING === true) {
      return;
   }

   // One click, one gym. Without this a fast double click creates the gym twice.
   CREATOR_SAVING = true;

   setTimeout(function () {
      CREATOR_SAVING = false;
   }, 2500);

   gymSendNui("gymc_save", {
      mode: CREATOR_STATE.editing === null ? "create" : "edit",
      gymid: CREATOR_STATE.editing,
      gym: CREATOR_STATE.gym
   });
});

$(document).on("click", "#gymc-close", function () {
   $("#gym-creator").removeClass("is-open");
   $("#gym-machinepicker").removeClass("is-open");
   gymSendNui("gymc_close");
});

window.addEventListener("message", function (event) {
   var item = event.data || {};

   if (item.message === "GymCreatorOpen") {
      CREATOR_STATE.actions = item.actions || CREATOR_STATE.actions;
      CREATOR_STATE.types = item.types || CREATOR_STATE.types;
      CREATOR_STATE.created = item.created || [];
      CREATOR_STATE.colors = item.colors || CREATOR_COLORS;
      CREATOR_STATE.passdays = item.passdays || CREATOR_STATE.passdays;
      CREATOR_STATE.shopitems = item.shopitems || [];
      CREATOR_STATE.peds = item.peds || [];
      CREATOR_STATE.pedanims = item.pedanims || [];

      creatorShow("#gymc-new, #gymc-info-new", creatorCan("create"));

      creatorRenderPeds();
      creatorRenderPedAnims();
      creatorRenderDisplays();
      creatorRenderList();
      creatorShowView("home");
      $("#gym-creator").addClass("is-open");
   }

   if (item.message === "GymCreatorList") {
      CREATOR_STATE.created = item.created || [];
      creatorRenderList();
   }

   if (item.message === "GymCreatorEdit") {
      creatorOpenEditor(item.gym || creatorDefaultGym(), item.gymid || null);
   }

   if (item.message === "GymCreatorPoint") {
      CREATOR_STATE.gym.points[item.point] = item.coords;

      if (item.point === "ped" && item.heading !== undefined) {
         CREATOR_STATE.gym.ped.heading = item.heading;
         $("#gymc-ped-heading").val(Math.round(item.heading));
      }

      if (item.point === "entry" && item.address) {
         CREATOR_STATE.gym.address = item.address;
         $("#gymc-address").removeClass("gymc-empty").text(item.address);
      }

      creatorSetPoint(item.point, item.coords);
      creatorRenderHint();
      creatorScene(true);

      if (item.point === "entry") {
         creatorPreviewBlip();
      }
   }

   if (item.message === "GymCreatorMachine") {
      if (item.index === undefined || item.index === null) {
         CREATOR_STATE.gym.machines.push({ type: item.type, coords: item.coords, rotation: item.rotation });
      } else {
         CREATOR_STATE.gym.machines[item.index] = { type: item.type, coords: item.coords, rotation: item.rotation };
      }

      CREATOR_PLACING_INDEX = null;

      creatorRenderMachines();
      creatorRenderHint();
      creatorScene(true);
   }

   if (item.message === "GymCreatorPlacingDone") {
      // Cancelled out of the placer. Whatever was hidden while it was out comes back.
      CREATOR_PLACING_INDEX = null;
      creatorScene(true);
   }

   if (item.message === "GymCreatorSaved") {
      CREATOR_SAVING = false;
      CREATOR_STATE.created = item.created || CREATOR_STATE.created;
      creatorShowView("home");
      creatorRenderList();
   }

   if (item.message === "GymCreatorShow") {
      $("#gym-creator").addClass("is-open");
   }

   if (item.message === "GymCreatorHide") {
      $("#gym-creator").removeClass("is-open");
      $("#gym-machinepicker").removeClass("is-open");
   }
});
