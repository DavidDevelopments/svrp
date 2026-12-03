// This script was leaked inside at TCHub Website so check that out https://tchub.st/dashboard

var MANAGMENT_STATE = {
   gymid: null,
   name: "",
   ownername: "",
   address: "",
   locked: false,
   balance: 0,
   today: 0,
   week: 0,
   bestday: 0,
   bestvisits: 0,
   todayvisits: 0,
   passholders: 0,
   machines: 0,
   machinesinuse: 0,
   entry: { price: 0, minutes: 60, min: 1, max: 5000 },
   passes: [],
   item: { enabled: false, label: "", days: 0 },
   earnings: [],
   visits: [],
   sell: { price: 0, note: "" },
   shop: { enabled: false, open: true, items: [] },
   nearby: [],
   historydays: 0,
   periodtotal: 0,
   periodvisits: 0,
   split: { entry: 0, pass: 0, shop: 0 }
};

var MANAGMENT_TRANSFER = null;

function managmentMergeState(data) {
   if (!data) {
      return;
   }

   MANAGMENT_STATE.gymid = data.gymid || null;
   MANAGMENT_STATE.name = data.name || "";
   MANAGMENT_STATE.ownername = data.ownername || "";
   MANAGMENT_STATE.address = data.address || "";
   MANAGMENT_STATE.locked = data.locked === true;
   MANAGMENT_STATE.balance = data.balance || 0;
   MANAGMENT_STATE.today = data.today || 0;
   MANAGMENT_STATE.week = data.week || 0;
   MANAGMENT_STATE.bestday = data.bestday || 0;
   MANAGMENT_STATE.bestvisits = data.bestvisits || 0;
   MANAGMENT_STATE.todayvisits = data.todayvisits || 0;
   MANAGMENT_STATE.passholders = data.passholders || 0;
   MANAGMENT_STATE.machines = data.machines || 0;
   MANAGMENT_STATE.machinesinuse = data.machinesinuse || 0;
   MANAGMENT_STATE.entry = data.entry || MANAGMENT_STATE.entry;
   MANAGMENT_STATE.passes = data.passes || [];
   MANAGMENT_STATE.item = data.item || { enabled: false, label: "", days: 0 };
   MANAGMENT_STATE.earnings = data.earnings || [];
   MANAGMENT_STATE.visits = data.visits || [];

   // The four numbers above the charts come from the whole period, not from the day rows, so the
   // server hands them over on their own. They were being dropped here, which is why Visits and
   // Per visit sat empty while the charts underneath were drawing fine.
   MANAGMENT_STATE.historydays = data.historydays || 0;
   MANAGMENT_STATE.periodtotal = data.periodtotal || 0;
   MANAGMENT_STATE.periodvisits = data.periodvisits || 0;
   MANAGMENT_STATE.split = data.split || { entry: 0, pass: 0, shop: 0 };
   MANAGMENT_STATE.sell = data.sell || MANAGMENT_STATE.sell;
   MANAGMENT_STATE.shop = data.shop || { enabled: false, open: true, items: [] };
   MANAGMENT_STATE.nearby = data.nearby || [];
}

function managmentActivateTab(key) {
   $(".gymm-tabs .gym-segment-item").removeClass("active");
   $('.gymm-tabs .gym-segment-item[data-tab="' + key + '"]').addClass("active");
   $(".gymm-tab").removeClass("active");
   $('.gymm-tab[data-tab="' + key + '"]').addClass("active");

   if (key === "stats") {
      managmentRenderCharts();
   }
}

function managmentMeter(value, max) {
   if (!max || max <= 0) {
      return 0;
   }

   var percent = (value / max) * 100;

   if (percent > 100) {
      percent = 100;
   }

   if (percent < 0) {
      percent = 0;
   }

   return percent;
}

function managmentRenderHead() {
   $("#gymm-name").text(MANAGMENT_STATE.name);
   $("#gymm-owner").text(MANAGMENT_STATE.address || MANAGMENT_STATE.ownername || t("managment.you"));

   if (MANAGMENT_STATE.shop.enabled === true) {
      $('.gymm-tabs .gym-segment-item[data-tab="shop"]').removeClass("gym-hidden");
   } else {
      $('.gymm-tabs .gym-segment-item[data-tab="shop"]').addClass("gym-hidden");
   }

   $("#gymm-doors").find(".gym-segment-item").removeClass("active");
   $("#gymm-doors").find('.gym-segment-item[data-open="' + (MANAGMENT_STATE.locked === true ? "0" : "1") + '"]').addClass("active");
}

function managmentRenderOverview() {
   $("#gymm-balance").text(gymMoney(MANAGMENT_STATE.balance));
   $("#gymm-week").text(gymMoney(MANAGMENT_STATE.week));
   $("#gymm-today").text(gymMoney(MANAGMENT_STATE.today));
   $("#gymm-bestday").text(gymMoney(MANAGMENT_STATE.bestday));
   $("#gymm-todayvisits").text(MANAGMENT_STATE.todayvisits);
   $("#gymm-bestvisits").text(MANAGMENT_STATE.bestvisits);
   $("#gymm-inuse").text(MANAGMENT_STATE.machinesinuse);
   $("#gymm-passholders").text(MANAGMENT_STATE.passholders);
   $("#gymm-machines-sub").text(t("managment.machinesSub", { count: MANAGMENT_STATE.machines }));

   $("#gymm-balance-meter").css("width", managmentMeter(MANAGMENT_STATE.balance, MANAGMENT_STATE.week) + "%");
   $("#gymm-today-meter").css("width", managmentMeter(MANAGMENT_STATE.today, MANAGMENT_STATE.bestday) + "%");
   $("#gymm-visits-meter").css("width", managmentMeter(MANAGMENT_STATE.todayvisits, MANAGMENT_STATE.bestvisits) + "%");

   if (MANAGMENT_STATE.balance > 0) {
      $("#gymm-withdraw").removeClass("is-disabled");
   } else {
      $("#gymm-withdraw").addClass("is-disabled");
   }
}

function managmentPrice(elementdata, fallbackdata, mindata, maxdata) {
   // An empty box or something the browser could not read keeps the price that is already set,
   // it never quietly turns into the smallest allowed one.
   var raw = String($(elementdata).val()).trim();

   if (raw === "") {
      return Math.round(Number(fallbackdata) || 0);
   }

   var value = Number(raw);

   if (!isFinite(value)) {
      return Math.round(Number(fallbackdata) || 0);
   }

   return Math.round(Math.max(Number(mindata) || 1, Math.min(Number(maxdata) || value, value)));
}

function managmentPassByDays(daysdata) {
   for (var i = 0; i < MANAGMENT_STATE.passes.length; i++) {
      if (MANAGMENT_STATE.passes[i].days === daysdata) {
         return MANAGMENT_STATE.passes[i];
      }
   }

   return null;
}

function managmentItemByName(itemdata) {
   for (var i = 0; i < MANAGMENT_STATE.shop.items.length; i++) {
      if (MANAGMENT_STATE.shop.items[i].item === itemdata) {
         return MANAGMENT_STATE.shop.items[i];
      }
   }

   return null;
}

function managmentRenderPricing() {
   $("#gymm-entry-price").val(MANAGMENT_STATE.entry.price);
   $("#gymm-entry-price").attr("min", MANAGMENT_STATE.entry.min);
   $("#gymm-entry-price").attr("max", MANAGMENT_STATE.entry.max);
   $("#gymm-entry-title").text(t("managment.entryTitle", { minutes: MANAGMENT_STATE.entry.minutes }));
   $("#gymm-entry-range").text(t("managment.entryRange", { min: gymMoney(MANAGMENT_STATE.entry.min), max: gymMoney(MANAGMENT_STATE.entry.max) }));

   var html = "";

   for (var i = 0; i < MANAGMENT_STATE.passes.length; i++) {
      var pass = MANAGMENT_STATE.passes[i];
      var on = pass.enabled === true;

      html += '<div class="gym-row">';
      html += '<div class="gym-row-text">';
      html += '<div class="gym-row-title">' + t("managment.passTitle", { days: pass.days }) + "</div>";
      html += '<div class="gym-row-sub">' + t("managment.upTo", { max: gymMoney(pass.max) }) + "</div>";
      html += "</div>";
      html += '<div class="gym-row-right">';
      html += '<div class="gym-input"><span class="gym-input-prefix">' + gymPrefix() + '</span><input class="gymm-pass-price" type="number" data-days="' + pass.days + '" min="1" max="' + pass.max + '" value="' + pass.price + '"/></div>';
      html += '<div class="gym-segment gymm-pass-toggle" data-days="' + pass.days + '">';
      html += '<button class="gym-segment-item' + (on ? " active" : "") + '" data-on="1">' + t("ui.on") + "</button>";
      html += '<button class="gym-segment-item' + (on ? "" : " active") + '" data-on="0">' + t("ui.off") + "</button>";
      html += "</div>";
      html += "</div>";
      html += "</div>";
   }

   if (html === "") {
      html = '<div class="gym-empty">' + t("managment.noPasses") + "</div>";
   }

   $("#gymm-pass-list").html(html);
}

function managmentRenderShop() {
   if (MANAGMENT_STATE.shop.enabled !== true) {
      return;
   }

   $("#gymm-shop-open").find(".gym-segment-item").removeClass("active");
   $("#gymm-shop-open").find('.gym-segment-item[data-open="' + (MANAGMENT_STATE.shop.open === true ? "1" : "0") + '"]').addClass("active");

   var html = "";

   for (var i = 0; i < MANAGMENT_STATE.shop.items.length; i++) {
      var item = MANAGMENT_STATE.shop.items[i];
      var on = item.enabled === true;
      var thumb = '<div class="gym-row-thumb"><img src="' + (item.image || "img/supplements/" + item.item + ".webp") + '" alt=""/></div>';

      html += '<div class="gym-row' + (on ? "" : " gym-row-off") + '">';
      html += '<div class="gym-row-left">';
      html += thumb;
      html += '<div class="gym-row-text">';
      html += '<div class="gym-row-title">' + gymEscape(item.label) + "</div>";
      html += '<div class="gym-row-sub">' + t("managment.upTo", { max: gymMoney(item.max) }) + "</div>";
      html += "</div>";
      html += "</div>";
      html += '<div class="gym-row-right">';
      html += '<div class="gym-input"><span class="gym-input-prefix">' + gymPrefix() + '</span><input class="gymm-shop-price" type="number" data-item="' + item.item + '" min="1" max="' + item.max + '" value="' + item.price + '"/></div>';
      html += '<div class="gym-segment gymm-shop-toggle" data-item="' + item.item + '">';
      html += '<button class="gym-segment-item' + (on ? " active" : "") + '" data-on="1">' + t("ui.on") + "</button>";
      html += '<button class="gym-segment-item' + (on ? "" : " active") + '" data-on="0">' + t("ui.off") + "</button>";
      html += "</div>";
      html += "</div>";
      html += "</div>";
   }

   if (html === "") {
      html = '<div class="gym-empty">' + t("managment.noSupplements") + "</div>";
   }

   $("#gymm-shop-list").html(html);
}

function managmentGradId(targetid, key) {
   // One set of gradients per chart, because two <svg> elements cannot share a definition id.
   return "gymmgrad-" + String(targetid).replace(/[^a-zA-Z0-9]/g, "") + "-" + key;
}

function managmentChartDefs(targetid) {
   // Every fill in the charts is a soft vertical gradient rather than one flat block of colour --
   // full strength where the bar ends, fading as it goes down to the baseline. It is the same
   // treatment the old charts had and it is what stops four colours side by side from shouting.
   var sources = managmentSources();
   var defs = '<defs>';
   var i;

   for (i = 0; i < sources.length; i++) {
      defs += managmentGradient(managmentGradId(targetid, sources[i].key), sources[i].alpha);
   }

   defs += managmentGradient(managmentGradId(targetid, "plain"), 1);
   defs += "</defs>";

   return defs;
}

function managmentGradient(id, alpha) {
   var top = (alpha * 0.92).toFixed(3);
   var foot = (alpha * 0.55).toFixed(3);

   return '<linearGradient id="' + id + '" x1="0" y1="0" x2="0" y2="1">'
      + '<stop offset="0%" style="stop-color:rgb(var(--accent-rgb));stop-opacity:' + top + '"/>'
      + '<stop offset="100%" style="stop-color:rgb(var(--accent-rgb));stop-opacity:' + foot + '"/>'
      + "</linearGradient>";
}

function managmentBuildChart(targetid, data, money) {
   // Takings are drawn stacked -- entry, pass, shop from the bottom up -- so one chart answers how
   // much and what from at the same time. Visits have one number and are drawn plain.
   var width = 400;
   var height = 150;
   var padLeft = 4;
   var padRight = 4;
   var padTop = 22;
   var padBottom = 22;
   var plotW = width - padLeft - padRight;
   var plotH = height - padTop - padBottom;

   var max = 0;
   var peak = -1;
   var i;

   for (i = 0; i < data.length; i++) {
      var value = Number(data[i].value) || 0;

      if (value > max) {
         max = value;
         peak = i;
      }
   }

   if (data.length === 0 || max <= 0) {
      $(targetid).html('<text x="200" y="76" text-anchor="middle" class="gymm-chart-axis">'
         + t("managment.nothingYet") + "</text>");

      return;
   }

   var svg = managmentChartDefs(targetid);

   // Three lines, recessive. They are there to be measured against, not looked at.
   for (var g = 0; g <= 2; g++) {
      var gy = padTop + (plotH / 2) * g;

      svg += '<line class="gymm-chart-grid" x1="' + padLeft + '" y1="' + gy + '" x2="'
          + (width - padRight) + '" y2="' + gy + '"/>';
   }

   var slot = plotW / data.length;
   var barW = Math.max(4, Math.min(14, slot - 3));

   for (var b = 0; b < data.length; b++) {
      var row = data[b];
      var v = Number(row.value) || 0;
      var x = padLeft + slot * b + (slot - barW) / 2;
      var top = padTop + plotH - (v > 0 ? Math.max(3, (v / max) * plotH) : 0);

      svg += '<g class="gymm-chart-col" data-index="' + b + '">';

      if (v > 0 && money === true && (row.entry !== undefined)) {
         // Stacked. Each part is inset by a pixel top and bottom so two fills never read as one
         // block, and the whole column is rounded only at the very top.
         var base = padTop + plotH;

         var stack = managmentSources();

         for (var p = 0; p < stack.length; p++) {
            var part = Number(row[stack[p].key]) || 0;

            if (part <= 0) {
               continue;
            }

            var ph = (part / max) * plotH;
            var py = base - ph;
            var last = py <= top + 0.6;

            svg += '<path class="gymm-chart-bar" fill="url(#' + managmentGradId(targetid, stack[p].key) + ')" d="'
                + managmentBarPath(x, py, barW, ph, last ? Math.min(3, ph) : 0) + '"/>';

            base = py - 1.4;
         }
      } else if (v > 0) {
         var h = Math.max(3, (v / max) * plotH);

         svg += '<path class="gymm-chart-bar" fill="url(#' + managmentGradId(targetid, "plain") + ')" d="'
             + managmentBarPath(x, padTop + plotH - h, barW, h, Math.min(3, h)) + '"/>';
      }

      if (b === peak) {
         svg += '<text class="gymm-chart-peak" x="' + (x + barW / 2) + '" y="' + (top - 7) + '">'
             + (money === true ? gymMoney(v) : String(v)) + "</text>";
      }

      if (b % 2 === 0) {
         svg += '<text class="gymm-chart-axis" x="' + (x + barW / 2) + '" y="' + (height - 7)
             + '" text-anchor="middle">' + (row.label || "") + "</text>";
      }

      svg += '<rect class="gymm-chart-hit" x="' + (padLeft + slot * b) + '" y="' + padTop
          + '" width="' + slot + '" height="' + plotH + '"/>';
      svg += "</g>";
   }

   $(targetid).html(svg);
}

function managmentBarPath(x, y, w, h, r) {
   // A bar with its top corners rounded and its foot square on the baseline.
   if (h <= 0) {
      return "";
   }

   r = Math.max(0, Math.min(r, w / 2, h));

   return "M" + x + " " + (y + h)
      + " L" + x + " " + (y + r)
      + " Q" + x + " " + y + " " + (x + r) + " " + y
      + " L" + (x + w - r) + " " + y
      + " Q" + (x + w) + " " + y + " " + (x + w) + " " + (y + r)
      + " L" + (x + w) + " " + (y + h) + " Z";
}

function managmentRenderCharts() {
   var total = 0;

   for (var i = 0; i < MANAGMENT_STATE.earnings.length; i++) {
      total = total + (Number(MANAGMENT_STATE.earnings[i].value) || 0);
   }

   var days = Number(MANAGMENT_STATE.historydays) || MANAGMENT_STATE.earnings.length || 14;

   // The head of the block used to repeat the total that is written underneath it in big letters.
   // A daily average is the one number the figures below do not already give.
   $("#gymm-earn-total").text(t("managment.perDay", { money: gymMoney(Math.round(total / Math.max(1, days))) }));

   var visits = Number(MANAGMENT_STATE.periodvisits) || 0;
   var busiest = 0;
   var i;

   for (i = 0; i < MANAGMENT_STATE.visits.length; i++) {
      busiest = Math.max(busiest, Number(MANAGMENT_STATE.visits[i].value) || 0);
   }

   $("#gymm-stats-range").text(t("managment.kickerStats", { days: days }));
   $("#gymm-fig-total").text(gymMoney(total));
   $("#gymm-fig-visits").text(String(visits));
   $("#gymm-fig-busiest").text(String(busiest));

   // Per visit is the number that says whether the gym is busy or profitable, which are not the
   // same thing. Nobody through the door means no answer, not zero.
   $("#gymm-fig-pervisit").text(visits > 0 ? gymMoney(Math.round(total / visits)) : "\u2014");

   managmentRenderSource(total);
   managmentRenderLegend();
   managmentBuildChart("#gymm-chart-earnings", MANAGMENT_STATE.earnings, true);
   managmentBuildChart("#gymm-chart-visits", MANAGMENT_STATE.visits, false);
}

// Three steps of the accent, not three different colours. Whatever colour is set in the config is
// the colour of this whole tab -- a blue and a yellow sitting next to the house magenta looked like
// they had been borrowed from another script. The alpha is what separates them, and it is the same
// number in the CSS swatches and in the chart gradients so the key always matches the bars.
var MANAGMENT_SOURCES = [
   { key: "entry", css: "--src-entry", alpha: 1, label: "managment.srcEntry" },
   { key: "pass", css: "--src-pass", alpha: 0.72, label: "managment.srcPass" },
   { key: "shop", css: "--src-shop", alpha: 0.45, label: "managment.srcShop" }
];

function managmentSources() {
   // Only the ways this gym actually takes money. A gym with the store switched off was still being
   // shown a Store line, which is a line about something the owner cannot even sell.
   var out = [];
   var i;

   for (i = 0; i < MANAGMENT_SOURCES.length; i++) {
      var src = MANAGMENT_SOURCES[i];

      if (src.key === "shop" && MANAGMENT_STATE.shop.enabled !== true) {
         continue;
      }

      if (src.key === "pass" && MANAGMENT_STATE.passes.length === 0 && MANAGMENT_STATE.item.enabled !== true) {
         continue;
      }

      out.push(src);
   }

   return out;
}

function managmentRenderLegend() {
   var html = "";

   var sources = managmentSources();

   for (var i = 0; i < sources.length; i++) {
      var src = sources[i];

      html += '<span><i style="background:var(' + src.css + ')"></i>' + t(src.label) + "</span>";
   }

   $("#gymm-chart-legend").html(html);
}

function managmentRenderSource(total) {
   // Where the money came from. One meter for the shape of it, then one card per source underneath
   // with the figure and the share written out. Shares are worked out against the channels this gym
   // actually runs, not against the grand total, so the meter always fills.
   var split = MANAGMENT_STATE.split || {};
   var sources = managmentSources();
   var shown = 0;
   var bar = "";
   var keys = "";
   var i;

   for (i = 0; i < sources.length; i++) {
      shown = shown + (Number(split[sources[i].key]) || 0);
   }

   if (!(total > 0) || !(shown > 0)) {
      $("#gymm-source-bar").html('<div class="gymm-empty">' + t("managment.nothingYet") + "</div>");
      $("#gymm-source-keys").empty();

      return;
   }

   $("#gymm-source-keys").css("grid-template-columns", "repeat(" + sources.length + ", minmax(0, 1fr))");

   for (i = 0; i < sources.length; i++) {
      var src = sources[i];
      var amount = Number(split[src.key]) || 0;
      var share = amount / shown;
      var percent = Math.round(share * 100);

      if (amount > 0) {
         bar += '<div class="gymm-source-part" style="flex:' + share
             + ';--part:var(' + src.css + ')" title="' + t(src.label) + " " + gymMoney(amount)
             + '"></div>';
      }

      keys += '<div class="gymm-source-key' + (amount > 0 ? "" : " is-empty") + '">'
           + '<div class="gymm-source-name"><i class="gymm-source-dot" style="background:var('
           + src.css + ')"></i>' + t(src.label) + "</div>"
           + '<div class="gymm-source-amount">' + gymMoney(amount) + "</div>"
           + '<div class="gymm-source-share">' + t("managment.srcShare", { percent: percent }) + "</div>"
           + "</div>";
   }

   $("#gymm-source-bar").html(bar);
   $("#gymm-source-keys").html(keys);
}

function managmentRenderBusiness() {
   $("#gymm-sell-price").text(gymMoney(MANAGMENT_STATE.sell.price));

   if (MANAGMENT_STATE.sell.note) {
      $("#gymm-sell-note").text(MANAGMENT_STATE.sell.note);
   }

   $("#gymm-sell-spec").html(gymSpec(MANAGMENT_STATE.sell.rows));

   var html = "";

   for (var i = 0; i < MANAGMENT_STATE.nearby.length; i++) {
      var player = MANAGMENT_STATE.nearby[i];
      var active = String(player.id) === String(MANAGMENT_TRANSFER) ? " active" : "";

      html += '<div class="gymm-player' + active + '" data-id="' + player.id + '">';
      html += '<div class="gymm-player-name">' + gymEscape(player.name) + "</div>";
      html += '<div class="gymm-player-right">';
      html += '<div class="gymm-player-id">#' + player.id + "</div>";
      html += '<div class="gymm-player-check"><i class="fa-solid fa-check"></i></div>';
      html += "</div>";
      html += "</div>";
   }

   if (html === "") {
      html = '<div class="gym-empty">' + t("managment.nobodyClose") + "</div>";
   }

   $("#gymm-nearby").html(html);

   if (MANAGMENT_TRANSFER === null) {
      $("#gymm-transfer").addClass("is-disabled");
   } else {
      $("#gymm-transfer").removeClass("is-disabled");
   }
}

function managmentRenderAll() {
   managmentRenderHead();
   managmentRenderOverview();
   managmentRenderPricing();
   managmentRenderShop();
   managmentRenderBusiness();
   managmentRenderCharts();
}

$(document).on("click", ".gymm-tabs .gym-segment-item", function () {
   managmentActivateTab($(this).data("tab"));
});

$(document).on("click", "#gymm-doors .gym-segment-item", function () {
   var locked = $(this).data("open") === "0" || $(this).data("open") === 0;

   MANAGMENT_STATE.locked = locked;
   managmentRenderHead();

   gymSendNui("gymm_lock", { locked: locked });
});

$(document).on("click", "#gymm-shop-open .gym-segment-item", function () {
   MANAGMENT_STATE.shop.open = $(this).data("open") === "1" || $(this).data("open") === 1;

   $("#gymm-shop-open").find(".gym-segment-item").removeClass("active");
   $(this).addClass("active");
});

$(document).on("click", ".gymm-shop-toggle .gym-segment-item", function () {
   $(this).closest(".gym-segment").find(".gym-segment-item").removeClass("active");
   $(this).addClass("active");

   var on = $(this).data("on") === "1" || $(this).data("on") === 1;
   var $row = $(this).closest(".gym-row");

   if (on) {
      $row.removeClass("gym-row-off");
   } else {
      $row.addClass("gym-row-off");
   }
});

$(document).on("click", "#gymm-save-shop", function () {
   var items = [];

   $(".gymm-shop-price").each(function () {
      var itemname = $(this).data("item");

      var known = managmentItemByName(itemname);

      items.push({
         item: itemname,
         price: managmentPrice(this, known ? known.price : 1, known ? known.min : 1, known ? known.max : 100000),
         enabled: $('.gymm-shop-toggle[data-item="' + itemname + '"]').find('.gym-segment-item[data-on="1"]').hasClass("active")
      });
   });

   gymSendNui("gymm_save_shop", { open: MANAGMENT_STATE.shop.open, items: items });
});

$(document).on("click", ".gymm-pass-toggle .gym-segment-item", function () {
   $(this).closest(".gym-segment").find(".gym-segment-item").removeClass("active");
   $(this).addClass("active");
});

$(document).on("click", "#gymm-withdraw", function () {
   if ($(this).hasClass("is-disabled")) {
      return;
   }

   gymSendNui("gymm_withdraw");
});

$(document).on("click", "#gymm-save", function () {
   var passes = [];

   $(".gymm-pass-price").each(function () {
      var days = Number($(this).data("days"));
      var enabled = $('.gymm-pass-toggle[data-days="' + days + '"]').find('.gym-segment-item[data-on="1"]').hasClass("active");

      var known = managmentPassByDays(days);

      passes.push({
         days: days,
         price: managmentPrice(this, known ? known.price : 1, known ? known.min : 1, known ? known.max : 500000),
         enabled: enabled
      });
   });

   gymSendNui("gymm_save", {
      price: managmentPrice("#gymm-entry-price", MANAGMENT_STATE.entry.price, MANAGMENT_STATE.entry.min, MANAGMENT_STATE.entry.max),
      passes: passes
   });
});

$(document).on("click", ".gymm-player", function () {
   MANAGMENT_TRANSFER = Number($(this).data("id"));
   managmentRenderBusiness();
});

function managmentTransferName() {
   for (var i = 0; i < MANAGMENT_STATE.nearby.length; i++) {
      if (String(MANAGMENT_STATE.nearby[i].id) === String(MANAGMENT_TRANSFER)) {
         return MANAGMENT_STATE.nearby[i].name || "";
      }
   }

   return "";
}

// Selling the gym and handing it to somebody else are both one-way. The button for either sits on
// a tab the owner opens to read his own numbers, an arm's length from the charts, and it used to
// fire on the first click it got.
$(document).on("click", "#gymm-transfer", function () {
   if ($(this).hasClass("is-disabled")) {
      return;
   }

   var target = MANAGMENT_TRANSFER;
   var who = managmentTransferName();

   gymConfirm({
      panel: "management",
      icon: "fa-arrow-right-arrow-left",
      title: t("managment.confirmTransferTitle"),
      sub: MANAGMENT_STATE.name,
      body: t("managment.confirmTransferBody", { name: gymEscape(who) }),
      ok: t("managment.confirmTransferOk"),
      onyes: function () {
         gymSendNui("gymm_transfer", { target: target });
      }
   });
});

$(document).on("click", "#gymm-sell", function () {
   var paid = gymMoney(MANAGMENT_STATE.sell.price);
   var balance = Number(MANAGMENT_STATE.balance) || 0;

   gymConfirm({
      panel: "management",
      icon: "fa-money-bill-transfer",
      title: t("managment.confirmSellTitle"),
      sub: MANAGMENT_STATE.name,
      body: t("managment.confirmSellBody", { money: paid })
          + (balance > 0 ? " " + t("managment.confirmSellBalance", { money: gymMoney(balance) }) : ""),
      ok: t("managment.confirmSellOk"),
      onyes: function () {
         gymSendNui("gymm_sell");
      }
   });
});

$(document).on("click", "#gymm-close", function () {
   $("#gym-managment").removeClass("is-open");
   gymSendNui("gymm_close");
});

$(document).on("mouseenter", ".gymm-chart-col", function () {
   var svg = this.closest("svg");

   if (!svg) {
      return;
   }

   var earnings = svg.id === "gymm-chart-earnings";
   var data = earnings ? MANAGMENT_STATE.earnings : MANAGMENT_STATE.visits;
   var entry = data[Number(this.dataset.index)];

   if (!entry) {
      return;
   }

   var rect = this.getBoundingClientRect();
   var wrap = svg.parentNode.getBoundingClientRect();
   var value = earnings ? gymMoney(entry.value || 0) : t("managment.visitsTip", { count: entry.value || 0 });

   if (earnings === true && entry.entry !== undefined && (entry.value || 0) > 0) {
      // The day's total, and under it what made it up. Only the parts that are actually there --
      // three zeroes in a tooltip is noise.
      var sources = managmentSources();

      for (var i = 0; i < sources.length; i++) {
         var part = Number(entry[sources[i].key]) || 0;

         if (part > 0) {
            value += '<span class="gymm-tip-row"><i style="background:var(' + sources[i].css
                  + ')"></i>' + t(sources[i].label) + " " + gymMoney(part) + "</span>";
         }
      }
   }

   $(earnings ? "#gymm-tip-earnings" : "#gymm-tip-visits")
      .html("<b>" + gymEscape(entry.label || "") + "</b>" + value)
      .css("left", rect.left - wrap.left + rect.width / 2 + "px")
      .css("top", rect.top - wrap.top + 6 + "px")
      .addClass("is-open");
});

$(document).on("mouseleave", ".gymm-chart-col", function () {
   $("#gymm-tip-earnings").removeClass("is-open");
   $("#gymm-tip-visits").removeClass("is-open");
});

window.addEventListener("message", function (event) {
   var item = event.data || {};

   if (item.message === "GymManagmentOpen") {
      managmentMergeState(item.state || {});
      MANAGMENT_TRANSFER = null;
      managmentActivateTab("overview");
      managmentRenderAll();
      $("#gym-managment").addClass("is-open");
   }

   if (item.message === "GymManagmentUpdate") {
      managmentMergeState(item.state || {});
      managmentRenderAll();
   }

   if (item.message === "GymManagmentNearby") {
      MANAGMENT_STATE.nearby = item.nearby || [];

      // Somebody who walked away cannot stay selected, the button would send a target that is gone.
      var stillhere = false;

      for (var n = 0; n < MANAGMENT_STATE.nearby.length; n++) {
         if (String(MANAGMENT_STATE.nearby[n].id) === String(MANAGMENT_TRANSFER)) {
            stillhere = true;
            break;
         }
      }

      if (stillhere === false) {
         MANAGMENT_TRANSFER = null;
      }

      managmentRenderBusiness();
   }

   if (item.message === "GymManagmentHide") {
      $("#gym-managment").removeClass("is-open");
   }
});
