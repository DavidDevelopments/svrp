// This script was leaked inside at TCHub Website so check that out https://tchub.st/dashboard

var ENTRY_STATE = {
   gymid: null,
   name: "",
   address: "",
   owned: false,
   ownername: "",
   locked: false,
   free: false,
   entry: { enabled: true, price: 0, minutes: 60 },
   passes: [],
   item: { enabled: false, label: "", days: 0 },
   access: { type: "none", text: "" },
   shop: { enabled: false, open: false, items: 0 }
};

function entryMergeState(data) {
   if (!data) {
      return;
   }

   ENTRY_STATE.gymid = data.gymid || null;
   ENTRY_STATE.name = data.name || "";
   ENTRY_STATE.address = data.address || "";
   ENTRY_STATE.owned = data.owned === true;
   ENTRY_STATE.ownername = data.ownername || "";
   ENTRY_STATE.locked = data.locked === true;
   ENTRY_STATE.free = data.free === true;
   ENTRY_STATE.entry = data.entry || ENTRY_STATE.entry;
   ENTRY_STATE.passes = data.passes || [];
   ENTRY_STATE.item = data.item || { enabled: false, label: "", days: 0 };
   ENTRY_STATE.access = data.access || { type: "none", text: "" };
   ENTRY_STATE.shop = data.shop || { enabled: false, open: false, items: 0 };
}

function entryRenderHead() {
   var owner = ENTRY_STATE.owned === true ? ENTRY_STATE.ownername || t("entry.privatelyOwned") : t("entry.cityOwned");

   $("#gyme-name").text(ENTRY_STATE.name);
   $("#gyme-sub").text(ENTRY_STATE.address ? ENTRY_STATE.address + " \u00b7 " + owner : owner);
}

function entryHasAccess() {
   var type = (ENTRY_STATE.access || {}).type;

   return type === "pass" || type === "entry" || type === "owner" || type === "free";
}

function entryRenderAccess() {
   var access = ENTRY_STATE.access || {};

   $("#gyme-access-meter").addClass("gym-hidden");

   // The bar shows whenever the player is actually allowed in, including when the gym is his own.
   // Before this an owner saw nothing at all and was still offered a ticket to his own gym.
   if (ENTRY_STATE.locked === true || entryHasAccess() !== true) {
      $("#gyme-access").addClass("gym-hidden");
      return;
   }

   $("#gyme-access").removeClass("gym-hidden");
   $("#gyme-access-text").html("<b>" + gymEscape(access.title || t("entry.youCanTrain")) + "</b> &middot; " + gymEscape(access.text || ""));

   if (access.percent !== undefined) {
      $("#gyme-access-meter").removeClass("gym-hidden").find("span").css("width", access.percent + "%");
   }
}

function entryRenderShop() {
   if (ENTRY_STATE.shop.enabled !== true) {
      $("#gyme-shop-block").addClass("gym-hidden");
      return;
   }

   $("#gyme-shop-block").removeClass("gym-hidden");

   if (ENTRY_STATE.shop.open !== true) {
      $("#gyme-shop-block").addClass("gym-hidden");
      return;
   }

   $("#gyme-shop-sub").text(t("entry.storeCount", { count: ENTRY_STATE.shop.items }));
}

function entryRenderRow(titledata, subdata, pricedata, labeldata, classdata, attrsdata) {
   var html = "";

   html += '<div class="gym-row">';
   html += '<div class="gym-row-text">';
   html += '<div class="gym-row-title">' + titledata + "</div>";
   html += '<div class="gym-row-sub">' + subdata + "</div>";
   html += "</div>";
   html += '<div class="gym-row-right">';
   html += '<div class="gym-row-value">' + gymMoney(pricedata) + "</div>";
   html += '<button class="gym-button gym-button-primary gym-button-wide ' + classdata + '" ' + attrsdata + ">" + labeldata + "</button>";
   html += "</div>";
   html += "</div>";

   return html;
}

function entryRenderPasses() {
   var passes = ENTRY_STATE.passes;
   var html = "";

   for (var i = 0; i < passes.length; i++) {
      var pass = passes[i];

      html += entryRenderRow(
         t("entry.passTitle", { days: pass.days }),
         t("entry.perDay", { price: gymMoney(Math.round(pass.price / pass.days)) }),
         pass.price,
         t("entry.buyPass"),
         "gyme-buy-pass",
         'data-days="' + pass.days + '"'
      );
   }

   $("#gyme-pass-list").html(html);
}

function entryRenderBody() {
   $("#gyme-pass-note").addClass("gym-hidden");
   if (ENTRY_STATE.locked === true) {
      $("#gyme-entry-block, #gyme-pass-block, #gyme-shop-block, #gyme-free-block").addClass("gym-hidden");
      $("#gyme-locked-block").removeClass("gym-hidden");
      return;
   }
   if (ENTRY_STATE.free === true) {
      $("#gyme-entry-block").addClass("gym-hidden");
      $("#gyme-pass-block").addClass("gym-hidden");
      $("#gyme-locked-block").addClass("gym-hidden");
      $("#gyme-free-block").removeClass("gym-hidden");
      entryRenderShop();
      return;
   }

   $("#gyme-free-block").addClass("gym-hidden");

   $("#gyme-locked-block").addClass("gym-hidden");

   if (ENTRY_STATE.entry.enabled === true && (ENTRY_STATE.access || {}).type !== "owner") {
      $("#gyme-entry-block").removeClass("gym-hidden");
      $("#gyme-entry-list").html(entryRenderRow(
         t("entry.oneTimeEntry"),
         t("entry.oneTimeEntrySub", { minutes: ENTRY_STATE.entry.minutes }),
         ENTRY_STATE.entry.price,
         t("entry.buyEntry"),
         "gyme-buy-entry",
         ""
      ));
   } else {
      $("#gyme-entry-block").addClass("gym-hidden");
   }

   if (ENTRY_STATE.passes.length === 0 || (ENTRY_STATE.access || {}).type === "owner") {
      // Nobody buys a ticket to a gym he already owns.
      $("#gyme-pass-block").addClass("gym-hidden");
   } else {
      $("#gyme-pass-block").removeClass("gym-hidden");
      entryRenderPasses();
   }

   if (ENTRY_STATE.item.enabled === true) {
      // This gym gives the pass as a real item, so it can be handed to somebody else.
      $("#gyme-pass-note").removeClass("gym-hidden");
   } else {
      $("#gyme-pass-note").addClass("gym-hidden");
   }

   entryRenderShop();
}

function entryRenderAll() {
   entryRenderHead();
   entryRenderAccess();
   entryRenderBody();
}

$(document).on("click", ".gyme-buy-entry", function () {
   gymSendNui("gyme_buy", { type: "entry" });
});

$(document).on("click", ".gyme-buy-pass", function () {
   gymSendNui("gyme_buy", { type: "pass", days: Number($(this).data("days")) });
});

$(document).on("click", "#gyme-close", function () {
   $("#gym-entry").removeClass("is-open");
   gymSendNui("gyme_close");
});

$(document).on("click", "#gymb-close", function () {
   $("#gym-buy").removeClass("is-open");
   gymSendNui("gymb_close");
});

$(document).on("click", "#gymb-confirm", function () {
   gymSendNui("gymb_buy");
});

window.addEventListener("message", function (event) {
   var item = event.data || {};

   if (item.message === "GymEntryOpen") {
      entryMergeState(item.state || {});
      entryRenderAll();
      $("#gym-entry").addClass("is-open");
   }

   if (item.message === "GymEntryUpdate") {
      entryMergeState(item.state || {});
      entryRenderAll();
   }

   if (item.message === "GymEntryHide") {
      $("#gym-entry").removeClass("is-open");
   }

   if (item.message === "GymBuyOpen") {
      $("#gymb-name").text(item.name || "");
      $("#gymb-price").text(gymMoney(item.price || 0));
      $("#gymb-spec").html(gymSpec(item.rows));
      $("#gym-buy").addClass("is-open");
   }

   if (item.message === "GymBuyHide") {
      $("#gym-buy").removeClass("is-open");
   }
});
