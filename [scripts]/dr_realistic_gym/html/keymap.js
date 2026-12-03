// This script was leaked inside at TCHub Website so check that out https://tchub.st/dashboard

/* The keymap panel on the right, same one the housing creator uses. Lua sends it whenever the
   player is placing something, so the keys are always on screen instead of in a manual. */

var KEYMAP_ELS = null;

function keymapEnsure() {
   if (KEYMAP_ELS === null) {
      KEYMAP_ELS = {
         root: $("#pcui-keymap"),
         icon: $("#mapicon"),
         action: $("#pcui-keymap-action"),
         list: $("#pcui-keymap-list")
      };
   }

   return KEYMAP_ELS;
}

function keymapRender(optionsdata) {
   var els = keymapEnsure();

   if (!els.root.length) {
      return;
   }

   var actionLabel = optionsdata && optionsdata.actionLabel ? optionsdata.actionLabel : "";
   var actionIcon = optionsdata && optionsdata.actionIcon ? optionsdata.actionIcon : "fa-location-dot pcui-keymap-icon";
   var keys = optionsdata && Array.isArray(optionsdata.keys) ? optionsdata.keys : [];

   els.icon.removeClass().addClass("fa-solid").addClass(actionIcon);
   els.action.text(actionLabel);
   els.list.empty();

   keys.forEach(function (item) {
      if (!item) {
         return;
      }

      var row = $("<li/>", { "class": "pcui-key-row" });
      var pill = $("<span/>", { "class": "pcui-key-pill", text: String(item.key || "").toUpperCase() });
      var label = $("<span/>", { "class": "pcui-key-label", text: item.label || "" });

      row.append(pill).append(label);
      els.list.append(row);
   });
}

function keymapShow(optionsdata) {
   keymapRender(optionsdata || {});
   keymapEnsure().root.addClass("pcui-keymap-show");
}

function keymapHide() {
   var els = keymapEnsure();

   els.root.removeClass("pcui-keymap-show");
   els.list.empty();
}

window.addEventListener("message", function (event) {
   var item = event.data || {};

   if (item.message === "showKeymap") {
      keymapShow({
         actionLabel: item.actionLabel || "",
         actionIcon: item.actionIcon || "fa-location-dot pcui-keymap-icon",
         keys: item.keys || []
      });
   }

   if (item.message === "hideKeymap") {
      keymapHide();
   }

   if (item.message === "gizmoshow") {
      // Class and inline style both, so it cannot end up half shown because something else touched
      // the element first.
      $("#gizmoshow").addClass("is-on").css("display", "block");
   }

   if (item.message === "gizmohide") {
      $("#gizmoshow").removeClass("is-on").css("display", "none");
   }
});
