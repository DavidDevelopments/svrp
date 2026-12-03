// This script was leaked inside at TCHub Website so check that out https://tchub.st/dashboard

window.Locales = window.Locales || {};

window.loadLocale = function (code) {
   if (!code) {
      return null;
   }

   if (window.Locales[code]) {
      return window.Locales[code];
   }

   try {
      var xhr = new XMLHttpRequest();

      xhr.open("GET", "languages/" + code + ".json", false);
      xhr.send(null);

      if (xhr.responseText) {
         window.Locales[code] = JSON.parse(xhr.responseText) || {};
      }
   } catch (e) {
      console.error("[RTX Gym] languages/" + code + ".json load failed:", e);
   }

   return window.Locales[code] || null;
};

(function () {
   window.LANG = "en";
   window.L = {};
   window.RTX_CUR = "$";
   window.RTX_CUR_SUFFIX = false;
   window.loadLocale("en");
   window.L = window.Locales[window.LANG] || window.Locales.en || {};
})();

window.rtxCur = function (n) {
   var s = window.RTX_CUR || "$";

   return window.RTX_CUR_SUFFIX ? String(n) + " " + s : s + String(n);
};

window.rtxApplyCurrencyPrefixes = function () {
   try {
      var els = document.querySelectorAll(".gym-input-prefix");

      for (var i = 0; i < els.length; i++) {
         els[i].textContent = window.RTX_CUR || "$";
      }
   } catch (e) {}
};

window.t = function (key, vars) {
   var pick = function (root) {
      return String(key).split(".").reduce(function (o, k) {
         return o && o[k] != null ? o[k] : null;
      }, root || {});
   };

   var str = pick(window.L);

   if (str == null) {
      str = pick(window.Locales.en);
   }

   if (typeof str !== "string") {
      return key;
   }

   if (vars) {
      str = str.replace(/\{(\w+)\}/g, function (m, name) {
         return vars[name] != null ? vars[name] : m;
      });
   }

   return str;
};

window.applyStaticTranslations = function (root) {
   var scope = root || document;

   scope.querySelectorAll("[data-i18n]").forEach(function (el) {
      el.textContent = window.t(el.getAttribute("data-i18n"));
   });

   scope.querySelectorAll("[data-i18n-html]").forEach(function (el) {
      el.innerHTML = window.t(el.getAttribute("data-i18n-html"));
   });

   scope.querySelectorAll("[data-i18n-placeholder]").forEach(function (el) {
      el.setAttribute("placeholder", window.t(el.getAttribute("data-i18n-placeholder")));
   });

   scope.querySelectorAll("[data-i18n-title]").forEach(function (el) {
      el.setAttribute("title", window.t(el.getAttribute("data-i18n-title")));
   });
};

window.setLocale = function (lang) {
   if (!lang) {
      return;
   }

   if (lang === window.LANG && window.__i18nApplied) {
      return;
   }

   window.loadLocale(lang);
   window.LANG = lang;
   window.L = window.Locales[lang] || window.Locales.en || {};
   window.__i18nApplied = true;
   window.applyStaticTranslations(document);
   document.dispatchEvent(new CustomEvent("i18n:ready"));
};

function rtxI18nReady() {
   window.__i18nApplied = true;
   window.applyStaticTranslations(document);
   document.dispatchEvent(new CustomEvent("i18n:ready"));
}

if (document.readyState === "loading") {
   document.addEventListener("DOMContentLoaded", rtxI18nReady);
} else {
   rtxI18nReady();
}

var RTX_LANG_NAMES = {
   english: "en",
   czech: "cs",
   german: "de",
   spanish: "es",
   french: "fr",
   polish: "pl",
   portuguese: "pt",
   italian: "it",
   russian: "ru",
   turkish: "tr",
   korean: "ko",
   dutch: "nl",
   chinese: "zh",
   romanian: "ro",
   hungarian: "hu",
   thai: "th",
   japanese: "ja",
   arabic: "ar"
};

var RTX_VALID_CODES = {};

for (var __rtxk in RTX_LANG_NAMES) {
   RTX_VALID_CODES[RTX_LANG_NAMES[__rtxk]] = true;
}

window.resolveLocale = function (value) {
   if (!value) {
      return null;
   }

   var v = String(value).trim().toLowerCase();

   if (RTX_LANG_NAMES[v]) {
      return RTX_LANG_NAMES[v];
   }

   if (RTX_VALID_CODES[v]) {
      return v;
   }

   return null;
};

window.addEventListener("message", function (event) {
   var item = event.data || {};

   if (item.message === "setLanguage" || item.message === "setLocale") {
      var code = window.resolveLocale(item.language || item.locale);

      if (code) {
         window.setLocale(code);
      }
   }

   if (item.message === "rtx:currency") {
      if (typeof item.symbol === "string") {
         window.RTX_CUR = item.symbol;
      }

      if (typeof item.suffix === "boolean") {
         window.RTX_CUR_SUFFIX = item.suffix;
      }

      window.rtxApplyCurrencyPrefixes();
   }

   // Every panel that opens gets the current symbol, the interface data can arrive at any time.
   if (typeof item.message === "string" && item.message.indexOf("Open") > 0) {
      window.rtxApplyCurrencyPrefixes();
   }
});
