// This script was leaked inside at TCHub Website so check that out https://tchub.st/dashboard

/* ------------------------------------------------------------------------------------------------
   MACHINE PLACEMENT PANEL

   The gizmo is great for shoving a machine roughly where you want it, but it is no good at all when
   you already know the exact number, or when you want the same bench half a metre further along the
   wall. So the panel on the left carries the six values, a pair of nudge buttons on every one of
   them, copy and paste for a whole position or rotation, and the two things people ask for most:
   put it on the ground and bring it to me.

   The gizmo stays on next to it, and both write into the same object, so whichever way you work the
   numbers here always tell you the truth.
--------------------------------------------------------------------------------------------------*/

var GymPlacement = (function () {
   var els = null;

   var clipboard = {pos: null, rot: null};

   // While Lua is pushing new numbers into the boxes we must not send them straight back, or the
   // object walks away from under the gizmo.
   var ignore = false;
   var active = false;

   var timers = {pos: null, rot: null};

   function ensure() {
      if (els === null) {
         els = {
            root: $("#gymc-place"),
            title: $("#gymc-place-title"),
            sub: $("#gymc-place-sub"),
            pos: {x: $("#gymc-pos-x"), y: $("#gymc-pos-y"), z: $("#gymc-pos-z")},
            rot: {x: $("#gymc-rot-x"), y: $("#gymc-rot-y"), z: $("#gymc-rot-z")},
            pastepos: $("#gymc-paste-pos"),
            pasterot: $("#gymc-paste-rot"),
            gizmo: $("#gymc-place-gizmo"),
            gizmolabel: $("#gymc-place-gizmo-label"),
            gizmoicon: $("#gymc-place-gizmo-icon"),
            mode: $("#gymc-place-mode"),
            modelabel: $("#gymc-place-mode-label"),
            modeicon: $("#gymc-place-mode-icon"),
            space: $("#gymc-place-space"),
            spacelabel: $("#gymc-place-space-label"),
            spaceicon: $("#gymc-place-space-icon"),
            hint: $("#gymc-place-hint")
         };
      }

      return els;
   }

   function num(v) {
      var n = parseFloat(v);

      return isFinite(n) ? n : 0;
   }

   function fmt(v) {
      var n = Number(v);

      return isFinite(n) ? n.toFixed(3) : "0.000";
   }

   function snapshot() {
      var e = ensure();

      return {
         position: {x: num(e.pos.x.val()), y: num(e.pos.y.val()), z: num(e.pos.z.val())},
         rotation: {x: num(e.rot.x.val()), y: num(e.rot.y.val()), z: num(e.rot.z.val())}
      };
   }

   function emit(sourcedata) {
      if (ignore === true || !active) {
         return;
      }

      var data = snapshot();

      data.source = sourcedata;

      gymSendNui("gymc_place_transform", data);
   }

   function schedule(kinddata, sourcedata, delaydata) {
      if (ignore === true || !active) {
         return;
      }

      window.clearTimeout(timers[kinddata]);

      timers[kinddata] = window.setTimeout(function () {
         emit(sourcedata);
      }, delaydata === undefined ? 250 : delaydata);
   }

   function flush(kinddata, sourcedata) {
      window.clearTimeout(timers[kinddata]);
      timers[kinddata] = null;

      emit(sourcedata);
   }

   function setPosition(x, y, z) {
      var e = ensure();

      ignore = true;
      e.pos.x.val(fmt(x));
      e.pos.y.val(fmt(y));
      e.pos.z.val(fmt(z));
      ignore = false;
   }

   function setRotation(x, y, z) {
      var e = ensure();

      ignore = true;
      e.rot.x.val(fmt(x));
      e.rot.y.val(fmt(y));
      e.rot.z.val(fmt(z));
      ignore = false;
   }

   // "gizmo" = drag the arrows, "look" = the machine goes where the player is looking. Some people
   // will never touch a gizmo and some will never use anything else, so both are one key apart.
   var placeMode = "gizmo";

   function setPlaceMode(modedata) {
      var e = ensure();
      var look = modedata === "look";

      placeMode = look ? "look" : "gizmo";

      e.gizmo.toggleClass("is-on", look === false);
      e.gizmolabel.text(look ? t("creator.placeLook") : t("creator.placeGizmo"));
      e.gizmoicon.removeClass().addClass(look ? "fa-solid fa-eye" : "fa-solid fa-up-down-left-right");

      // Moving and turning only mean anything to the gizmo. In look mode the arrows turn it and the
      // crosshair moves it, so the button would be a lie.
      e.mode.toggleClass("is-disabled", look);
      e.space.toggleClass("is-disabled", look);
      e.hint.text(t(look ? "creator.placeControlsLook" : "creator.placeControlsGizmo"));
   }

   function setMode(rotatedata) {
      var e = ensure();

      e.mode.toggleClass("is-on", rotatedata === true);
      e.modelabel.text(rotatedata === true ? t("creator.placeModeTurn") : t("creator.placeModeMove"));
      e.modeicon.removeClass().addClass(rotatedata === true ? "fa-solid fa-rotate" : "fa-solid fa-arrows-up-down-left-right");
   }

   function setSpace(localdata) {
      // Which axes the arrows point along: the object's own, or the world's.
      //
      // A bench turned 40 degrees is the case that needs it. In the object's space "forward" is
      // along the bench, which is what you want when you are nudging a barbell along it. In the
      // world's it is north, which is what you want when you are lining two benches up with a wall.
      var e = ensure();

      e.space.toggleClass("is-on", localdata === true);
      e.spacelabel.text(t(localdata === true ? "creator.placeSpaceLocal" : "creator.placeSpaceWorld"));
      e.spaceicon.removeClass().addClass(localdata === true ? "fa-solid fa-cube" : "fa-solid fa-globe");
   }

   function open(optionsdata) {
      var e = ensure();
      var o = optionsdata || {};
      close();
      active = true;

      if (o.label) {
         e.title.text(o.label);
      }

      if (o.sub) {
         e.sub.text(o.sub);
      } else {
         e.sub.text(t("creator.placeSub"));
      }

      // The clipboard deliberately survives closing the placer. Copying a position off one bench
      // and pasting it onto the next one is the whole reason it exists, and that means picking a
      // different machine in between. It used to be wiped every time the panel opened, so the paste
      // buttons were always dead by the time you had something to paste them onto.
      e.pastepos.prop("disabled", clipboard.pos === null);
      e.pasterot.prop("disabled", clipboard.rot === null);

      setPlaceMode(o.mode === "look" ? "look" : "gizmo");
      setMode(o.rotate === true);

      e.root.addClass("is-open");
   }

   function close() {
      active = false;
      ensure().root.removeClass("is-open");

      window.clearTimeout(timers.pos);
      window.clearTimeout(timers.rot);
      timers.pos = null;
      timers.rot = null;
   }

   function bind($el, kinddata) {
      $el.on("input", function () {
         schedule(kinddata, "typed");
      });

      $el.on("focus", function () {
         // While a number is being typed, ENTER belongs to this box. The game is told so it does
         // not read the same key as "drop the machine here".
         gymSendNui("gymc_place_typing", {on: true});
      });

      $el.on("keydown", function (event) {
         // Enter in a box means "use this number", not "finish placing". The placing keys live in
         // the game itself, this one belongs to the input.
         if (event.key === "Enter") {
            event.stopPropagation();

            $(this).val(fmt(num($(this).val())));
            $(this).blur();
         }
      });

      $el.on("blur", function () {
         $(this).val(fmt(num($(this).val())));
         flush(kinddata, "blur");

         gymSendNui("gymc_place_typing", {on: false});
      });
   }

   $(function () {
      var e = ensure();

      bind(e.pos.x, "pos");
      bind(e.pos.y, "pos");
      bind(e.pos.z, "pos");

      bind(e.rot.x, "rot");
      bind(e.rot.y, "rot");
      bind(e.rot.z, "rot");

      $(document).on("click", ".gymc-step-btn", function () {
         var type = $(this).data("type");
         var axis = $(this).data("axis");
         var dir = $(this).data("dir");
         var step = parseFloat($(this).attr("data-step"));

         if (!isFinite(step)) {
            step = 0.05;
         }

         var input = ensure()[type][axis];
         var value = num(input.val()) + (dir === "+" ? step : -step);

         input.val(fmt(value));
         flush(type, "step");
      });

      $(document).on("click", "#gymc-copy-pos", function () {
         var e2 = ensure();

         clipboard.pos = {x: num(e2.pos.x.val()), y: num(e2.pos.y.val()), z: num(e2.pos.z.val())};
         e2.pastepos.prop("disabled", false);
      });

      $(document).on("click", "#gymc-paste-pos", function () {
         if (clipboard.pos === null) {
            return;
         }

         setPosition(clipboard.pos.x, clipboard.pos.y, clipboard.pos.z);
         flush("pos", "paste");
      });

      $(document).on("click", "#gymc-copy-rot", function () {
         var e2 = ensure();

         clipboard.rot = {x: num(e2.rot.x.val()), y: num(e2.rot.y.val()), z: num(e2.rot.z.val())};
         e2.pasterot.prop("disabled", false);
      });

      $(document).on("click", "#gymc-paste-rot", function () {
         if (clipboard.rot === null) {
            return;
         }

         setRotation(clipboard.rot.x, clipboard.rot.y, clipboard.rot.z);
         flush("rot", "paste");
      });

      $(document).on("click", "#gymc-place-snap", function () {
         gymSendNui("gymc_place_snap", {});
      });

      $(document).on("click", "#gymc-place-bring", function () {
         gymSendNui("gymc_place_bring", {});
      });

      $(document).on("click", "#gymc-place-gizmo", function () {
         var next = placeMode === "look" ? "gizmo" : "look";

         setPlaceMode(next);
         gymSendNui("gymc_place_gizmo", {mode: next});
      });

      $(document).on("click", "#gymc-place-mode", function () {
         if (placeMode === "look") {
            return;
         }

         var rotate = !$(this).hasClass("is-on");

         setMode(rotate);
         gymSendNui("gymc_place_mode", {rotate: rotate});
      });

      $(document).on("click", "#gymc-place-space", function () {
         if (placeMode === "look") {
            // The crosshair moves it, so there are no arrows to point anywhere.
            return;
         }

         var localspace = !$(this).hasClass("is-on");

         setSpace(localspace);
         gymSendNui("gymc_place_space", {localspace: localspace});
      });

      $(document).on("click", "#gymc-place-confirm", function () {
         if (!active) { return; }
         var data = snapshot();
         close();
         gymSendNui("gymc_place_confirm", data);
      });

      $(document).on("click", "#gymc-place-cancel", function () {
         if (!active) { return; }
         close();
         gymSendNui("gymc_place_cancel", {});
      });
   });

   $(document).on("keydown", function (event) {
      if (event.key !== "Escape" || ensure().root.hasClass("is-open") === false) {
         return;
      }

      event.stopPropagation();

      gymSendNui("gymc_place_cancel", {});
   });

   return {
      open: open,
      close: close,
      setPosition: setPosition,
      setRotation: setRotation,
      setPlaceMode: setPlaceMode,
      setMode: setMode,
      setSpace: setSpace
   };
})();

window.addEventListener("message", function (event) {
   var item = event.data || {};

   if (item.message === "GymPlaceOpen") {
      GymPlacement.open({
         label: item.label,
         sub: item.sub,
         mode: item.mode,
         rotate: item.rotate
      });
   }

   if (item.message === "GymPlaceClose") {
      GymPlacement.close();
   }

   if (item.message === "GymPlacePosition") {
      GymPlacement.setPosition(item.x, item.y, item.z);
   }

   if (item.message === "GymPlaceRotation") {
      GymPlacement.setRotation(item.x, item.y, item.z);
   }

   if (item.message === "GymPlaceMachineMode") {
      GymPlacement.setPlaceMode(item.mode === "look" ? "look" : "gizmo");
   }

   if (item.message === "GymPlaceMode") {
      GymPlacement.setMode(item.rotate === true);
   }

   if (item.message === "GymPlaceSpace") {
      GymPlacement.setSpace(item.localspace === true);
   }
});
