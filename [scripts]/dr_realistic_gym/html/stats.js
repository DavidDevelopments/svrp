// This script was leaked inside at TCHub Website so check that out https://tchub.st/dashboard

var STATS_STATE = {
   stats: {},
   totals: { totalreps: 0, totalsessions: 0 },
   energy: { enabled: false, value: 100, max: 100, min: 10 }
};

function gymStatsSetEnergy(datadata) {
   // Called from exercise.js so the bar in this menu and the bar on the exercise hud are always the
   // same number. Whichever screen is open, it is reading the same thing.
   STATS_STATE.energy = {
      enabled: datadata.enabled === true,
      value: Math.max(0, Math.min(100, Number(datadata.value) || 0)),
      max: Number(datadata.max) > 0 ? Number(datadata.max) : 100,
      min: Number(datadata.min) >= 0 ? Number(datadata.min) : 10
   };

   statsRenderEnergy();
}

function statsRenderEnergy() {
   var energy = STATS_STATE.energy;

   $("#gymp-energy-block").toggleClass("gym-hidden", energy.enabled !== true);

   if (energy.enabled !== true) {
      return;
   }

   var value = Math.round(energy.value);
   var state = "energyFull";
   var icon = "fa-battery-full";

   if (value < energy.min) {
      state = "energyEmpty";
      icon = "fa-battery-empty";
   } else if (value < energy.min * 3) {
      state = "energyLow";
      icon = "fa-battery-quarter";
   } else if (value < 70) {
      state = "energyOk";
      icon = "fa-battery-half";
   }

   $("#gymp-energy-icon").removeClass().addClass("fa-solid " + icon);
   $("#gymp-energy-pill").text(value + "%");
   $("#gymp-energy-state").text(t("stats." + state));
   $("#gymp-energy-tip").attr("data-tip", t("stats.energySub"));
   $("#gymp-energy-fill").css("width", value + "%").toggleClass("is-low", value < energy.min * 2);
}

function statsShapeLine(percent) {
   // A number on its own says nothing about whether it is good. The line under the ring reads the
   // number back the way a person would -- somebody at 3% has started, somebody at 80% is nearly
   // there, and neither of them wants to be told they are "x% of the way there".
   if (percent >= 90) {
      return "stats.shapeTop";
   }

   if (percent >= 60) {
      return "stats.shapeStrong";
   }

   if (percent >= 25) {
      return "stats.shapeGoing";
   }

   if (percent >= 5) {
      return "stats.shapeStarted";
   }

   return "stats.shapeNew";
}

function statsOrder() {
   var namesdata = [];

   for (var name in STATS_STATE.stats) {
      if (Object.prototype.hasOwnProperty.call(STATS_STATE.stats, name)) {
         namesdata.push(name);
      }
   }

   // The order comes straight from configs/stats.lua, so a stat somebody adds lands where he put it.
   namesdata.sort(function (adata, bdata) {
      var aorder = Number(STATS_STATE.stats[adata].order || 99);
      var border = Number(STATS_STATE.stats[bdata].order || 99);

      if (aorder === border) {
         return String(adata).localeCompare(String(bdata));
      }

      return aorder - border;
   });

   return namesdata;
}

function statsRenderRow(namedata) {
   var stat = STATS_STATE.stats[namedata] || {};
   var level = Math.floor(stat.level || 0);
   var max = Math.floor(stat.max || 100);
   var into = Math.floor(stat.into || 0);
   var cost = Math.max(1, Math.floor(stat.cost || 1));
   var maxed = level >= max;
   var percent = maxed ? 100 : Math.max(0, Math.min(100, (into / cost) * 100));
   var html = "";

   html += '<div class="gymp-stat' + (maxed ? " is-maxed" : "") + '">';
   html += '<div class="gymp-stat-icon"><i class="fa-solid ' + gymEscape(stat.icon || "fa-dumbbell") + '"></i></div>';
   html += '<div class="gymp-stat-body">';
   html += '<div class="gymp-stat-top">';
   html += '<div class="gymp-stat-name">' + gymEscape(stat.label || namedata);

   if (stat.effect) {
      // What the stat does in game only lives in the config, so this is the one place the player
      // can find out what he is training for.
      html += '<span class="gymp-tip" data-tip="' + gymEscape(stat.effect) + '"><i class="fa-solid fa-circle-info"></i></span>';
   }

   html += "</div>";
   html += '<div class="gymp-stat-pill">' + t("stats.level") + " " + level + "</div>";
   html += "</div>";

   if (stat.description) {
      html += '<div class="gymp-stat-desc">' + gymEscape(stat.description) + "</div>";
   }

   html += '<div class="gym-meter"><span style="width:' + percent + '%"></span></div>';
   html += '<div class="gymp-stat-foot">';
   html += "<span>" + (maxed ? t("stats.maxed") : t("stats.toNext", { into: gymNumber(into), cost: gymNumber(cost) })) + "</span>";
   html += "<span>" + level + " / " + max + "</span>";
   html += "</div>";
   html += "</div></div>";

   return html;
}

function statsRender() {
   var namesdata = statsOrder();
   var html = "";
   var levels = 0;
   var capacity = 0;

   for (var i = 0; i < namesdata.length; i++) {
      var stat = STATS_STATE.stats[namesdata[i]];

      html += statsRenderRow(namesdata[i]);
      levels = levels + Math.floor(stat.level || 0);
      capacity = capacity + Math.floor(stat.max || 100);
   }

   if (html === "") {
      html = '<div class="gym-empty">' + t("stats.nothingYet") + "</div>";
   }

   $("#gymp-list").html(html);

   // Overall shape is how far along the player is across every stat he can train.
   var overall = capacity > 0 ? Math.round((levels / capacity) * 100) : 0;
   var circumference = 2 * Math.PI * 19;

   $("#gymp-overall").text(overall);
   $("#gymp-ring").css("stroke-dashoffset", circumference - (circumference * Math.max(0, Math.min(100, overall)) / 100));
   $("#gymp-hero-sub").text(t(statsShapeLine(overall), { percent: overall }));
   $("#gymp-reps").text(gymNumber(STATS_STATE.totals.totalreps || 0));
   $("#gymp-sessions").text(gymNumber(STATS_STATE.totals.totalsessions || 0));
   $("#gymp-levels").text(gymNumber(levels));
   var sessions = Math.floor(STATS_STATE.totals.totalsessions || 0);

   $("#gymp-sub").text(t(sessions === 1 ? "stats.subtitleOne" : "stats.subtitle", {
      sessions: gymNumber(sessions)
   }));

   statsRenderEnergy();
}

// The info dot, wherever it is used. It started in the stats menu and the tooltip was hard wired
// to that panel; the store needs the same dot, so it finds the panel it is standing in and the
// tooltip belonging to it instead of assuming both.
$(document).on("mouseenter", ".gymp-tip", function () {
   var tip = $(this).data("tip");
   var panelEl = this.closest(".gym-panel");

   if (!tip || panelEl === null) {
      return;
   }

   var $tooltip = $(panelEl).find(".gymp-tooltip").first();

   if ($tooltip.length === 0) {
      return;
   }

   var rect = this.getBoundingClientRect();
   var panel = panelEl.getBoundingClientRect();

   // Measured before it is placed, because it has to know whether it fits. The panel clips what
   // hangs outside it, so a tooltip that sits above the dot on the FIRST row of a list is drawn
   // half off the top of the panel and half of the sentence is gone. When there is no room above
   // it goes underneath the dot instead.
   $tooltip.text(tip).removeClass("is-below").addClass("is-open");

   var box = $tooltip[0].getBoundingClientRect();
   var below = (rect.top - panel.top - 8 - box.height) < 0;

   // And the same care sideways. It is centred on the dot, so a dot near either edge would push
   // half the sentence out of the panel, where it is clipped exactly like the top was.
   var half = box.width / 2;
   var left = rect.left - panel.left + rect.width / 2;

   left = Math.max(half + 8, Math.min(left, panel.width - half - 8));

   $tooltip
      .toggleClass("is-below", below)
      .css("left", left + "px")
      .css("top", (below ? rect.bottom - panel.top + 8 : rect.top - panel.top - 8) + "px");
});

$(document).on("mouseleave", ".gymp-tip", function () {
   $(".gymp-tooltip").removeClass("is-open");
});

$(document).on("click", "#gymp-close", function () {
   $("#gym-stats").removeClass("is-open");
   gymSendNui("gymp_close");
});

window.addEventListener("message", function (event) {
   var item = event.data || {};

   if (item.message === "GymStats") {
      STATS_STATE.stats = item.stats || {};
      STATS_STATE.totals = item.totals || STATS_STATE.totals;

      if ($("#gym-stats").hasClass("is-open")) {
         statsRender();
      }
   }

   if (item.message === "GymStatsOpen") {
      if (item.stats) {
         STATS_STATE.stats = item.stats;
      }

      if (item.totals) {
         STATS_STATE.totals = item.totals;
      }

      if (item.energy) {
         STATS_STATE.energy = {
            enabled: item.energy.enabled === true,
            value: Number(item.energy.value) || 0,
            max: Number(item.energy.max) || 100,
            min: Number(item.energy.min) || 0
         };
      }

      statsRender();
      $("#gym-stats").addClass("is-open");
   }

   if (item.message === "GymStatsHide") {
      $("#gym-stats").removeClass("is-open");
   }
});
