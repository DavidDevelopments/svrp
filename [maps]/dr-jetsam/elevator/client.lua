local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1, L52_1, L53_1, L54_1, L55_1, L56_1, L57_1, L58_1, L59_1, L60_1, L61_1, L62_1, L63_1, L64_1, L65_1, L66_1, L67_1, L68_1, L69_1, L70_1, L71_1, L72_1, L73_1, L74_1, L75_1, L76_1, L77_1, L78_1, L79_1, L80_1, L81_1, L82_1, L83_1, L84_1
L0_1 = Config
L0_1 = L0_1.Elevator
L1_1 = L0_1.Text
L2_1 = L0_1.StateBagPrefix
function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L0_1.Debug
  if L1_2 then
    L1_2 = print
    L2_2 = "[JETSAM ELEVATOR] "
    L3_2 = A0_2
    L2_2 = L2_2 .. L3_2
    L1_2(L2_2)
  end
end
function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L0_1.FloorLabels
  if L1_2 then
    L1_2 = L0_1.FloorLabels
    L1_2 = L1_2[A0_2]
    if L1_2 then
      goto lbl_12
    end
  end
  L1_2 = L1_1.floor
  L2_2 = L1_2
  L1_2 = L1_2.format
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  ::lbl_12::
  return L1_2
end
L5_1 = nil
function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1
  if L1_2 == A0_2 then
    return
  end
  if A0_2 then
    L1_2 = lib
    L1_2 = L1_2.showTextUI
    L2_2 = A0_2
    L1_2(L2_2)
  else
    L1_2 = lib
    L1_2 = L1_2.hideTextUI
    L1_2()
  end
  L5_1 = A0_2
end
function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = {}
  L4_2 = GetElevatorFloors
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L5_2 = #L4_2
  L6_2 = 1
  L7_2 = -1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L4_2[L8_2]
    if L9_2 ~= A1_2 then
      L10_2 = #L3_2
      L10_2 = L10_2 + 1
      L11_2 = {}
      L12_2 = L4_1
      L13_2 = L9_2
      L12_2 = L12_2(L13_2)
      L11_2.title = L12_2
      L12_2 = L1_1.goTo
      L13_2 = L12_2
      L12_2 = L12_2.format
      L14_2 = L4_1
      L15_2 = L9_2
      L14_2, L15_2 = L14_2(L15_2)
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L11_2.description = L12_2
      L11_2.icon = "building"
      function L12_2()
        local L0_3, L1_3
        L0_3 = A2_2
        L1_3 = L9_2
        L0_3(L1_3)
      end
      L11_2.onSelect = L12_2
      L3_2[L10_2] = L11_2
    end
  end
  return L3_2
end
L8_1 = 150.0
function L9_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  L0_2 = L0_1.Interior
  L0_2 = L0_2.coords
  L1_2 = GetInteriorAtCoordsWithType
  L2_2 = L0_2.x
  L3_2 = L0_2.y
  L4_2 = L0_2.z
  L5_2 = L0_1.Interior
  L5_2 = L5_2.name
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = IsValidInterior
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return L1_2
  end
  L2_2 = nil
  return L2_2
end
L10_1 = false
function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L9_1
  L1_2 = L1_2()
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = IsInteriorEntitySetActive
  L3_2 = L1_2
  L4_2 = L0_1.EntitySet
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = true
    if L2_2 then
      goto lbl_17
    end
  end
  L2_2 = false
  ::lbl_17::
  if L2_2 ~= A0_2 then
    if A0_2 then
      L3_2 = ActivateInteriorEntitySet
      L4_2 = L1_2
      L5_2 = L0_1.EntitySet
      L3_2(L4_2, L5_2)
    else
      L3_2 = DeactivateInteriorEntitySet
      L4_2 = L1_2
      L5_2 = L0_1.EntitySet
      L3_2(L4_2, L5_2)
    end
    L3_2 = RefreshInterior
    L4_2 = L1_2
    L3_2(L4_2)
    L3_2 = true
    L10_1 = L3_2
    L3_2 = L3_1
    L4_2 = "'%s' set -> %s (interior %d)"
    L5_2 = L4_2
    L4_2 = L4_2.format
    L6_2 = L0_1.EntitySet
    if A0_2 then
      L7_2 = "shown"
      if L7_2 then
        goto lbl_45
      end
    end
    L7_2 = "hidden"
    ::lbl_45::
    L8_2 = L1_2
    L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  else
    L3_2 = L10_1
    if not L3_2 then
      L3_2 = RefreshInterior
      L4_2 = L1_2
      L3_2(L4_2)
      L3_2 = true
      L10_1 = L3_2
    end
  end
  L3_2 = true
  return L3_2
end
function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = CreateThread
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L0_1.Interior
    L0_3 = L0_3.coords
    while true do
      L1_3 = GetEntityCoords
      L2_3 = PlayerPedId
      L2_3, L3_3 = L2_3()
      L1_3 = L1_3(L2_3, L3_3)
      L1_3 = L1_3 - L0_3
      L1_3 = #L1_3
      L2_3 = L8_1
      L1_3 = L1_3 < L2_3
      if L1_3 then
        L2_3 = L11_1
        L3_3 = A0_2
        L2_3(L3_3)
      else
        L2_3 = false
        L10_1 = L2_3
      end
      L2_3 = Wait
      if L1_3 then
        L3_3 = 2000
        if L3_3 then
          goto lbl_30
        end
      end
      L3_3 = 5000
      ::lbl_30::
      L2_3(L3_3)
    end
  end
  L1_2(L2_2)
end
L13_1 = L0_1.Mode
if "moving" ~= L13_1 then
  L13_1 = L12_1
  L14_1 = true
  L13_1(L14_1)
  L13_1 = 1.4
  function L14_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
    L1_2 = PlayerPedId
    L1_2 = L1_2()
    L2_2 = DoScreenFadeOut
    L3_2 = 400
    L2_2(L3_2)
    while true do
      L2_2 = IsScreenFadedOut
      L2_2 = L2_2()
      if L2_2 then
        break
      end
      L2_2 = Wait
      L3_2 = 10
      L2_2(L3_2)
    end
    L2_2 = RequestCollisionAtCoord
    L3_2 = A0_2.x
    L4_2 = A0_2.y
    L5_2 = A0_2.z
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = SetEntityCoords
    L3_2 = L1_2
    L4_2 = A0_2.x
    L5_2 = A0_2.y
    L6_2 = A0_2.z
    L7_2 = false
    L8_2 = false
    L9_2 = false
    L10_2 = false
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L2_2 = SetEntityHeading
    L3_2 = L1_2
    L4_2 = A0_2.w
    L2_2(L3_2, L4_2)
    L2_2 = GetInteriorAtCoords
    L3_2 = A0_2.x
    L4_2 = A0_2.y
    L5_2 = A0_2.z
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L3_2 = GetGameTimer
    L3_2 = L3_2()
    L3_2 = L3_2 + 3000
    while true do
      L4_2 = GetGameTimer
      L4_2 = L4_2()
      if not (L3_2 > L4_2) then
        break
      end
      L4_2 = HasCollisionLoadedAroundEntity
      L5_2 = L1_2
      L4_2 = L4_2(L5_2)
      if L4_2 then
        if 0 == L2_2 then
          break
        end
        L4_2 = IsInteriorReady
        L5_2 = L2_2
        L4_2 = L4_2(L5_2)
        if L4_2 then
          break
        end
      end
      L4_2 = Wait
      L5_2 = 50
      L4_2(L5_2)
    end
    L4_2 = DoScreenFadeIn
    L5_2 = 400
    L4_2(L5_2)
  end
  L15_1 = ipairs
  L16_1 = L0_1.Elevators
  L15_1, L16_1, L17_1, L18_1 = L15_1(L16_1)
  for L19_1, L20_1 in L15_1, L16_1, L17_1, L18_1 do
    L21_1 = pairs
    L22_1 = L20_1.landings
    if not L22_1 then
      L22_1 = {}
    end
    L21_1, L22_1, L23_1, L24_1 = L21_1(L22_1)
    for L25_1, L26_1 in L21_1, L22_1, L23_1, L24_1 do
      L27_1 = lib
      L27_1 = L27_1.points
      L27_1 = L27_1.new
      L28_1 = {}
      L29_1 = vector3
      L30_1 = L26_1.x
      L31_1 = L26_1.y
      L32_1 = L26_1.z
      L29_1 = L29_1(L30_1, L31_1, L32_1)
      L28_1.coords = L29_1
      L28_1.distance = L13_1
      function L29_1()
        local L0_2, L1_2
        L0_2 = L6_1
        L1_2 = L1_1.useLift
        L0_2(L1_2)
      end
      L28_1.onEnter = L29_1
      function L29_1()
        local L0_2, L1_2
        L0_2 = L6_1
        L1_2 = nil
        L0_2(L1_2)
      end
      L28_1.onExit = L29_1
      function L29_1()
        local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
        L0_2 = IsControlJustReleased
        L1_2 = 0
        L2_2 = 38
        L0_2 = L0_2(L1_2, L2_2)
        if L0_2 then
          L0_2 = "jetsam_lift_%d_%d"
          L1_2 = L0_2
          L0_2 = L0_2.format
          L2_2 = L19_1
          L3_2 = L25_1
          L0_2 = L0_2(L1_2, L2_2, L3_2)
          L1_2 = lib
          L1_2 = L1_2.registerContext
          L2_2 = {}
          L2_2.id = L0_2
          L3_2 = L1_1.title
          L2_2.title = L3_2
          L3_2 = L7_1
          L4_2 = L19_1
          L5_2 = L25_1
          function L6_2(A0_3)
            local L1_3, L2_3
            L1_3 = L14_1
            L2_3 = L20_1.landings
            L2_3 = L2_3[A0_3]
            L1_3(L2_3)
          end
          L3_2 = L3_2(L4_2, L5_2, L6_2)
          L2_2.options = L3_2
          L1_2(L2_2)
          L1_2 = lib
          L1_2 = L1_2.showContext
          L2_2 = L0_2
          L1_2(L2_2)
        end
      end
      L28_1.nearby = L29_1
      L27_1(L28_1)
    end
  end
  L15_1 = AddEventHandler
  L16_1 = "onResourceStop"
  function L17_1(A0_2)
    local L1_2, L2_2
    L1_2 = GetCurrentResourceName
    L1_2 = L1_2()
    if A0_2 == L1_2 then
      L1_2 = L6_1
      L2_2 = nil
      L1_2(L2_2)
    end
  end
  L15_1(L16_1, L17_1)
  return
end
L13_1 = SetInteriorProbeLength
L14_1 = 50.0
L13_1(L14_1)
L13_1 = L12_1
L14_1 = false
L13_1(L14_1)
L13_1 = {}
L14_1 = {}
L15_1 = {}
L16_1 = {}
L17_1 = {}
L18_1 = {}
L19_1 = {}
L20_1 = {}
L21_1 = 1
L22_1 = L0_1.Elevators
L22_1 = #L22_1
L23_1 = 1
for L24_1 = L21_1, L22_1, L23_1 do
  L25_1 = {}
  L14_1[L24_1] = L25_1
  L25_1 = {}
  L15_1[L24_1] = L25_1
  L25_1 = {}
  L16_1[L24_1] = L25_1
end
function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = GlobalState
  L2_2 = L2_1
  L3_2 = A0_2
  L2_2 = L2_2 .. L3_2
  L1_2 = L1_2[L2_2]
  return L1_2
end
function L22_1(A0_2)
  local L1_2
  L1_2 = L0_1.Elevators
  L1_2 = L1_2[A0_2]
  L1_2 = L1_2.heading
  if not L1_2 then
    L1_2 = 0.0
  end
  return L1_2
end
function L23_1(A0_2)
  local L1_2
  L1_2 = L0_1.Elevators
  L1_2 = L1_2[A0_2]
  L1_2 = L1_2.motion
  L1_2 = "velocity" == L1_2
  return L1_2
end
function L24_1()
  local L0_2, L1_2
  L0_2 = L0_1.UseTarget
  if L0_2 then
    L0_2 = GetResourceState
    L1_2 = "ox_target"
    L0_2 = L0_2(L1_2)
    L0_2 = "started" == L0_2
  end
  return L0_2
end
function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = nil
  L3_2 = nil
  L4_2 = ipairs
  L5_2 = GetElevatorFloors
  L6_2 = A0_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2)
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = math
    L10_2 = L10_2.abs
    L11_2 = L0_1.FloorHeights
    L11_2 = L11_2[L9_2]
    L11_2 = L11_2 - A1_2
    L10_2 = L10_2(L11_2)
    if not L3_2 or L3_2 > L10_2 then
      L11_2 = L10_2
      L2_2 = L9_2
      L3_2 = L11_2
    end
  end
  return L2_2
end
function L26_1(A0_2)
  local L1_2, L2_2
  if A0_2 then
    L1_2 = DoesEntityExist
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = DeleteEntity
      L2_2 = A0_2
      L1_2(L2_2)
    end
  end
end
L27_1 = 1000
function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = TriggerServerEvent
  L3_2 = "prompt_jetsam:elevator:request"
  L4_2 = A0_2
  L5_2 = {}
  L5_2.targetFloor = A1_2
  L6_2 = GetNetworkTimeAccurate
  L6_2 = L6_2()
  L7_2 = L27_1
  L6_2 = L6_2 + L7_2
  L5_2.departAt = L6_2
  L2_2(L3_2, L4_2, L5_2)
end
function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = PlaySoundFromCoord
  L3_2 = -1
  if A1_2 then
    L4_2 = "OPENING"
    if L4_2 then
      goto lbl_9
    end
  end
  L4_2 = "CLOSING"
  ::lbl_9::
  L5_2 = A0_2.x
  L6_2 = A0_2.y
  L7_2 = A0_2.z
  L8_2 = L0_1.Sounds
  L8_2 = L8_2.doors
  L9_2 = true
  L10_2 = 0
  L11_2 = false
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
end
function L30_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L20_1
  L1_2 = L1_2[A0_2]
  if not L1_2 then
    return
  end
  L2_2 = StopSound
  L3_2 = L1_2
  L2_2(L3_2)
  L2_2 = ReleaseSoundId
  L3_2 = L1_2
  L2_2(L3_2)
  L2_2 = L20_1
  L2_2[A0_2] = nil
end
L31_1 = {}
function L32_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if not A0_2 then
    L1_2 = false
    return L1_2
  end
  while true do
    L1_2 = L31_1
    L1_2 = L1_2[A0_2]
    if "loading" ~= L1_2 then
      break
    end
    L1_2 = Wait
    L2_2 = 50
    L1_2(L2_2)
  end
  L1_2 = L31_1
  L1_2 = L1_2[A0_2]
  if nil ~= L1_2 then
    L1_2 = L31_1
    L1_2 = L1_2[A0_2]
    return L1_2
  end
  L1_2 = L31_1
  L1_2[A0_2] = "loading"
  L1_2 = ipairs
  L2_2 = {}
  L3_2 = A0_2
  L4_2 = "SCRIPT\\"
  L5_2 = A0_2
  L4_2 = L4_2 .. L5_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = GetGameTimer
    L7_2 = L7_2()
    L7_2 = L7_2 + 1000
    while true do
      L8_2 = GetGameTimer
      L8_2 = L8_2()
      if not (L7_2 > L8_2) then
        break
      end
      L8_2 = RequestScriptAudioBank
      L9_2 = L6_2
      L10_2 = false
      L11_2 = -1
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if L8_2 then
        L8_2 = L31_1
        L8_2[A0_2] = L6_2
        return L6_2
      end
      L8_2 = Wait
      L9_2 = 0
      L8_2(L9_2)
    end
  end
  L1_2 = L3_1
  L2_2 = "audio bank '"
  L3_2 = A0_2
  L4_2 = "' did not load"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2(L2_2)
  L1_2 = L31_1
  L1_2[A0_2] = false
  L1_2 = false
  return L1_2
end
function L33_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.ambientBank
  if L1_2 then
    L1_2 = GetGameTimer
    L1_2 = L1_2()
    L1_2 = L1_2 + 1000
    while true do
      L2_2 = RequestAmbientAudioBank
      L3_2 = A0_2.ambientBank
      L4_2 = false
      L5_2 = -1
      L2_2 = L2_2(L3_2, L4_2, L5_2)
      if L2_2 then
        break
      end
      L2_2 = GetGameTimer
      L2_2 = L2_2()
      if not (L1_2 > L2_2) then
        break
      end
      L2_2 = Wait
      L3_2 = 0
      L2_2(L3_2)
    end
  else
    L1_2 = L32_1
    L2_2 = A0_2.scriptBank
    L1_2(L2_2)
  end
end
function L34_1()
  local L0_2, L1_2
  L0_2 = CreateThread
  function L1_2()
    local L0_3, L1_3
    L0_3 = L0_1.Sounds
    L0_3 = L0_3.move
    if L0_3 then
      L0_3 = L33_1
      L1_3 = L0_1.Sounds
      L1_3 = L1_3.move
      L0_3(L1_3)
    end
    L0_3 = L0_1.Voice
    if L0_3 then
      L0_3 = L32_1
      L1_3 = L0_1.Voice
      L1_3 = L1_3.scriptBank
      L0_3(L1_3)
    end
  end
  L0_2(L1_2)
end
function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L0_1.Voice
  if not L2_2 or not A1_2 then
    return
  end
  L3_2 = L32_1
  L4_2 = L2_2.scriptBank
  L3_2(L4_2)
  L3_2 = L13_1
  L3_2 = L3_2[A0_2]
  if L3_2 then
    L4_2 = DoesEntityExist
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_20
    end
  end
  do return end
  ::lbl_20::
  L4_2 = GetSoundId
  L4_2 = L4_2()
  L5_2 = PlaySoundFromEntity
  L6_2 = L4_2
  L7_2 = A1_2
  L8_2 = L3_2
  L9_2 = L2_2.set
  L10_2 = false
  L11_2 = 0
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2 = GetGameTimer
  L5_2 = L5_2()
  L5_2 = L5_2 + 4000
  while true do
    L6_2 = HasSoundFinished
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    if L6_2 then
      break
    end
    L6_2 = GetGameTimer
    L6_2 = L6_2()
    if not (L5_2 > L6_2) then
      break
    end
    L6_2 = Wait
    L7_2 = 50
    L6_2(L7_2)
  end
  L6_2 = ReleaseSoundId
  L7_2 = L4_2
  L6_2(L7_2)
end
function L36_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L0_1.Sounds
  L1_2 = L1_2.move
  if L1_2 then
    L2_2 = L20_1
    L2_2 = L2_2[A0_2]
    if not L2_2 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L2_2 = L33_1
  L3_2 = L1_2
  L2_2(L3_2)
  L2_2 = L21_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = L13_1
  L3_2 = L3_2[A0_2]
  if L2_2 then
    L4_2 = L2_2.isMoving
    if L4_2 and L3_2 then
      L4_2 = DoesEntityExist
      L5_2 = L3_2
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L4_2 = L20_1
        L4_2 = L4_2[A0_2]
        if not L4_2 then
          goto lbl_35
        end
      end
    end
  end
  do return end
  ::lbl_35::
  L4_2 = GetSoundId
  L4_2 = L4_2()
  L5_2 = PlaySoundFromEntity
  L6_2 = L4_2
  L7_2 = L1_2.name
  L8_2 = L3_2
  L9_2 = L1_2.set
  L10_2 = false
  L11_2 = 0
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2 = L1_2.speed
  if L5_2 then
    L5_2 = SetVariableOnSound
    L6_2 = L4_2
    L7_2 = "Speed"
    L8_2 = L1_2.speed
    L5_2(L6_2, L7_2, L8_2)
  end
  L5_2 = L20_1
  L5_2[A0_2] = L4_2
end
L37_1 = "prompt_jetsam_elev_rt"
L38_1 = "lights"
L39_1 = 64
L40_1 = 32
L41_1 = 6
L42_1 = {}
L43_1 = {}
L44_1 = 58
L45_1 = 26
L43_1[1] = L44_1
L43_1[2] = L45_1
L42_1[1] = L43_1
L43_1 = {}
L44_1 = 52
L45_1 = 26
L43_1[1] = L44_1
L43_1[2] = L45_1
L42_1[2] = L43_1
L43_1 = {}
L44_1 = 52
L45_1 = 20
L43_1[1] = L44_1
L43_1[2] = L45_1
L42_1[3] = L43_1
L43_1 = {}
L44_1 = 58
L45_1 = 20
L43_1[1] = L44_1
L43_1[2] = L45_1
L42_1[4] = L43_1
L43_1 = nil
L44_1 = {}
function L45_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L0_1.Elevators
  L2_2 = L2_2[A0_2]
  L2_2 = L2_2.callButtons
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L2_2[A1_2]
  end
  return L3_2
end
function L46_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = L42_1
  L2_2 = L2_2[A0_2]
  L3_2 = L2_2[1]
  L4_2 = L2_2[1]
  L5_2 = L41_1
  L4_2 = L4_2 + L5_2
  L4_2 = L4_2 - 1
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_2[2]
    L8_2 = L2_2[2]
    L9_2 = L41_1
    L8_2 = L8_2 + L9_2
    L8_2 = L8_2 - 1
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = SetRuntimeTexturePixel
      L12_2 = L43_1
      L13_2 = L6_2
      L14_2 = L10_2
      L15_2 = 255
      L16_2 = 255
      L17_2 = 255
      if A1_2 then
        L18_2 = 255
        if L18_2 then
          goto lbl_34
        end
      end
      L18_2 = 0
      ::lbl_34::
      L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    end
  end
end
function L47_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = L0_1.CallButton
  if L2_2 then
    L3_2 = L2_2.light
    if L3_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L3_2 = {}
  L4_2 = 1
  L5_2 = L0_1.Elevators
  L5_2 = #L5_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A1_2 or L8_2
    if L7_2 ~= A0_2 or not A1_2 then
      L8_2 = L21_1
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
    end
    L9_2 = L8_2 or L9_2
    if L8_2 then
      L9_2 = L8_2.isMoving
      if L9_2 then
        L9_2 = L8_2.targetFloor
        if L9_2 then
          L9_2 = L45_1
          L10_2 = L7_2
          L11_2 = L8_2.targetFloor
          L9_2 = L9_2(L10_2, L11_2)
        end
      end
    end
    if L9_2 then
      L10_2 = L42_1
      L10_2 = L10_2[L9_2]
      if L10_2 then
        L3_2[L9_2] = true
      end
    end
  end
  L4_2 = L43_1
  if not L4_2 then
    L4_2 = next
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      return
    end
    L4_2 = CreateRuntimeTxd
    L5_2 = L37_1
    L4_2 = L4_2(L5_2)
    L5_2 = CreateRuntimeTexture
    L6_2 = L4_2
    L7_2 = L38_1
    L8_2 = L39_1
    L9_2 = L40_1
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L43_1 = L5_2
    L5_2 = 0
    L6_2 = L39_1
    L6_2 = L6_2 - 1
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = 0
      L10_2 = L40_1
      L10_2 = L10_2 - 1
      L11_2 = 1
      for L12_2 = L9_2, L10_2, L11_2 do
        L13_2 = SetRuntimeTexturePixel
        L14_2 = L43_1
        L15_2 = L8_2
        L16_2 = L12_2
        L17_2 = 0
        L18_2 = 0
        L19_2 = 0
        L20_2 = 0
        L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      end
    end
    L5_2 = AddReplaceTexture
    L6_2 = L2_2.txd
    L7_2 = L2_2.tex
    L8_2 = L37_1
    L9_2 = L38_1
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
  L4_2 = false
  L5_2 = pairs
  L6_2 = L42_1
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  for L9_2 in L5_2, L6_2, L7_2, L8_2 do
    L10_2 = L3_2[L9_2]
    if not L10_2 then
      L10_2 = false
    end
    L11_2 = L44_1
    L11_2 = L11_2[L9_2]
    if not L11_2 then
      L11_2 = false
    end
    if L10_2 ~= L11_2 then
      L10_2 = L46_1
      L11_2 = L9_2
      L12_2 = L3_2[L9_2]
      L10_2(L11_2, L12_2)
      L4_2 = true
    end
  end
  L44_1 = L3_2
  if L4_2 then
    L5_2 = CommitRuntimeTexture
    L6_2 = L43_1
    L5_2(L6_2)
  end
end
function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1.CabinDoorOffsets
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.heading
  L3_2 = L22_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2 + L3_2
  L2_2 = L2_2 % 360.0
  return L2_2
end
function L49_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L0_1.FloorDoors
  L3_2 = L3_2[A0_2]
  L3_2 = L3_2[A1_2]
  L4_2 = vector3
  L5_2 = L3_2.coords
  L5_2 = L5_2.x
  L6_2 = L3_2.coords
  L6_2 = L6_2.y
  L7_2 = L3_2.coords
  L7_2 = L7_2.z
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = vector3
  L6_2 = L3_2.coords2
  L6_2 = L6_2.x
  L7_2 = L3_2.coords2
  L7_2 = L7_2.y
  L8_2 = L3_2.coords2
  L8_2 = L8_2.z
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if A2_2 then
    L6_2 = GetDoorOpenCoords
    L7_2 = L4_2
    L8_2 = L3_2.coords
    L8_2 = L8_2.w
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = GetDoorOpenCoords
    L8_2 = L5_2
    L9_2 = L3_2.coords2
    L9_2 = L9_2.w
    L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
    return L6_2, L7_2, L8_2, L9_2
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end
function L50_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = GetCabinDoorCoords
  L4_2 = A1_2
  L5_2 = L22_1
  L6_2 = A0_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  if A2_2 then
    L5_2 = GetDoorOpenCoords
    L6_2 = L3_2
    L7_2 = L48_1
    L8_2 = A0_2
    L9_2 = 1
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
    L6_2 = GetDoorOpenCoords
    L7_2 = L4_2
    L8_2 = L48_1
    L9_2 = A0_2
    L10_2 = 2
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
    L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    return L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end
function L51_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = CreateObjectNoOffset
  L4_2 = A0_2
  L5_2 = A1_2.x
  L6_2 = A1_2.y
  L7_2 = A1_2.z
  L8_2 = false
  L9_2 = false
  L10_2 = false
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2 = SetEntityRotation
  L5_2 = L3_2
  L6_2 = 0.0
  L7_2 = 0.0
  L8_2 = A2_2
  L9_2 = 2
  L10_2 = true
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2 = FreezeEntityPosition
  L5_2 = L3_2
  L6_2 = true
  L4_2(L5_2, L6_2)
  return L3_2
end
function L52_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if A0_2 then
    L2_2 = DoesEntityExist
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = SetEntityCoords
      L3_2 = A0_2
      L4_2 = A1_2.x
      L5_2 = A1_2.y
      L6_2 = A1_2.z
      L7_2 = false
      L8_2 = false
      L9_2 = false
      L10_2 = false
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    end
  end
end
L53_1 = {}
function L54_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L53_1
  L4_2 = L53_1
  L4_2 = L4_2[A0_2]
  if not L4_2 then
    L4_2 = 0
  end
  L4_2 = L4_2 + 1
  L3_2[A0_2] = L4_2
  L3_2 = L53_1
  L3_2 = L3_2[A0_2]
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do
    L11_2 = DoesEntityExist
    L12_2 = L10_2.ent
    L11_2 = L11_2(L12_2)
    if L11_2 then
      L11_2 = GetEntityCoords
      L12_2 = L10_2.ent
      L11_2 = L11_2(L12_2)
      if L11_2 then
        goto lbl_29
      end
    end
    L11_2 = L10_2.to
    ::lbl_29::
    L4_2[L9_2] = L11_2
  end
  L5_2 = GetGameTimer
  L5_2 = L5_2()
  L6_2 = CreateThread
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    while true do
      L1_3 = A0_2
      L0_3 = L53_1
      L0_3 = L0_3[L1_3]
      L1_3 = L3_2
      if L0_3 ~= L1_3 then
        break
      end
      L0_3 = math
      L0_3 = L0_3.min
      L1_3 = GetGameTimer
      L1_3 = L1_3()
      L2_3 = L5_2
      L1_3 = L1_3 - L2_3
      L2_3 = A2_2
      L1_3 = L1_3 / L2_3
      L2_3 = 1.0
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = ipairs
      L2_3 = A1_2
      L1_3, L2_3, L3_3, L4_3 = L1_3(L2_3)
      for L5_3, L6_3 in L1_3, L2_3, L3_3, L4_3 do
        L7_3 = L4_2
        L7_3 = L7_3[L5_3]
        L8_3 = L52_1
        L9_3 = L6_3.ent
        L10_3 = L6_3.to
        L10_3 = L10_3 - L7_3
        L10_3 = L10_3 * L0_3
        L10_3 = L7_3 + L10_3
        L8_3(L9_3, L10_3)
      end
      if L0_3 >= 1.0 then
        break
      end
      L1_3 = Wait
      L2_3 = 0
      L1_3(L2_3)
    end
  end
  L6_2(L7_2)
end
function L55_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = {}
  L4_2 = L13_1
  L4_2 = L4_2[A0_2]
  L5_2 = L15_1
  L5_2 = L5_2[A0_2]
  if L4_2 then
    L6_2 = DoesEntityExist
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = L5_2[1]
      if L6_2 then
        L6_2 = L50_1
        L7_2 = A0_2
        L8_2 = GetEntityCoords
        L9_2 = L4_2
        L8_2 = L8_2(L9_2)
        L9_2 = A2_2
        L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
        L8_2 = #L3_2
        L8_2 = L8_2 + 1
        L9_2 = {}
        L10_2 = L5_2[1]
        L9_2.ent = L10_2
        L9_2.to = L6_2
        L3_2[L8_2] = L9_2
        L8_2 = #L3_2
        L8_2 = L8_2 + 1
        L9_2 = {}
        L10_2 = L5_2[2]
        L9_2.ent = L10_2
        L9_2.to = L7_2
        L3_2[L8_2] = L9_2
      end
    end
  end
  L6_2 = A1_2 or L6_2
  if A1_2 then
    L6_2 = L14_1
    L6_2 = L6_2[A0_2]
    L6_2 = L6_2[A1_2]
  end
  if L6_2 then
    L7_2 = L49_1
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = A2_2
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = #L3_2
    L9_2 = L9_2 + 1
    L10_2 = {}
    L11_2 = L6_2[1]
    L10_2.ent = L11_2
    L10_2.to = L7_2
    L3_2[L9_2] = L10_2
    L9_2 = #L3_2
    L9_2 = L9_2 + 1
    L10_2 = {}
    L11_2 = L6_2[2]
    L10_2.ent = L11_2
    L10_2.to = L8_2
    L3_2[L9_2] = L10_2
  end
  return L3_2
end
function L56_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = pairs
  L3_2 = L14_1
  L3_2 = L3_2[A0_2]
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    if L6_2 ~= A1_2 then
      L8_2 = L49_1
      L9_2 = A0_2
      L10_2 = L6_2
      L11_2 = false
      L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
      L10_2 = L52_1
      L11_2 = L7_2[1]
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
      L10_2 = L52_1
      L11_2 = L7_2[2]
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
end
function L57_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = pairs
  L2_2 = L14_1
  L2_2 = L2_2[A0_2]
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = L26_1
    L8_2 = L6_2[1]
    L7_2(L8_2)
    L7_2 = L26_1
    L8_2 = L6_2[2]
    L7_2(L8_2)
  end
  L1_2 = L14_1
  L2_2 = {}
  L1_2[A0_2] = L2_2
  L1_2 = joaat
  L2_2 = L0_1.DoorModel
  L1_2 = L1_2(L2_2)
  L2_2 = lib
  L2_2 = L2_2.requestModel
  L3_2 = L1_2
  L2_2(L3_2)
  L2_2 = pairs
  L3_2 = L0_1.FloorDoors
  L3_2 = L3_2[A0_2]
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L49_1
    L9_2 = A0_2
    L10_2 = L6_2
    L11_2 = false
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = L14_1
    L10_2 = L10_2[A0_2]
    L11_2 = {}
    L12_2 = L51_1
    L13_2 = L1_2
    L14_2 = L8_2
    L15_2 = L7_2.coords
    L15_2 = L15_2.w
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = L51_1
    L14_2 = L1_2
    L15_2 = L9_2
    L16_2 = L7_2.coords2
    L16_2 = L16_2.w
    L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2, L15_2, L16_2)
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L11_2[3] = L14_2
    L11_2[4] = L15_2
    L11_2[5] = L16_2
    L10_2[L6_2] = L11_2
  end
end
function L58_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L15_1
  L1_2 = L1_2[A0_2]
  L2_2 = L26_1
  L3_2 = L1_2[1]
  L2_2(L3_2)
  L2_2 = L26_1
  L3_2 = L1_2[2]
  L2_2(L3_2)
  L2_2 = L15_1
  L3_2 = {}
  L2_2[A0_2] = L3_2
  L2_2 = L13_1
  L2_2 = L2_2[A0_2]
  if not L2_2 then
    return
  end
  L3_2 = joaat
  L4_2 = L0_1.DoorModel
  L3_2 = L3_2(L4_2)
  L4_2 = lib
  L4_2 = L4_2.requestModel
  L5_2 = L3_2
  L4_2(L5_2)
  L4_2 = L50_1
  L5_2 = A0_2
  L6_2 = GetEntityCoords
  L7_2 = L2_2
  L6_2 = L6_2(L7_2)
  L7_2 = false
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L15_1
  L7_2 = {}
  L8_2 = L51_1
  L9_2 = L3_2
  L10_2 = L4_2
  L11_2 = L48_1
  L12_2 = A0_2
  L13_2 = 1
  L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = L51_1
  L10_2 = L3_2
  L11_2 = L5_2
  L12_2 = L48_1
  L13_2 = A0_2
  L14_2 = 2
  L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L7_2[5] = L12_2
  L7_2[6] = L13_2
  L7_2[7] = L14_2
  L6_2[A0_2] = L7_2
end
function L59_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L21_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.isMoving
    if not L2_2 then
      L2_2 = L1_2.doorsOpen
      if L2_2 then
        L2_2 = L1_2.currentFloor
        if L2_2 then
          goto lbl_16
        end
      end
    end
  end
  L2_2 = nil
  ::lbl_16::
  L3_2 = L56_1
  L4_2 = A0_2
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = ipairs
  L4_2 = L55_1
  L5_2 = A0_2
  L6_2 = L2_2
  L7_2 = nil ~= L2_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L4_2(L5_2, L6_2, L7_2)
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = L52_1
    L10_2 = L8_2.ent
    L11_2 = L8_2.to
    L9_2(L10_2, L11_2)
  end
end
function L60_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.CabinLight
  if L1_2 then
    L1_2 = L19_1
    L1_2 = L1_2[A0_2]
    if not L1_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L1_2 = L19_1
  L1_2[A0_2] = true
  L1_2 = CreateThread
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3
    L0_3 = L0_1.CabinLight
    L0_3 = L0_3.color
    while true do
      L2_3 = A0_2
      L1_3 = L19_1
      L1_3 = L1_3[L2_3]
      if not L1_3 then
        break
      end
      L2_3 = A0_2
      L1_3 = L13_1
      L1_3 = L1_3[L2_3]
      if L1_3 then
        L2_3 = DoesEntityExist
        L3_3 = L1_3
        L2_3 = L2_3(L3_3)
        if L2_3 then
          L2_3 = GetEntityCoords
          L3_3 = L1_3
          L2_3 = L2_3(L3_3)
          L3_3 = DrawSpotLight
          L4_3 = L2_3.x
          L5_3 = L2_3.y
          L6_3 = L2_3.z
          L7_3 = L0_1.CabinLight
          L7_3 = L7_3.offsetZ
          L6_3 = L6_3 + L7_3
          L7_3 = 0.0
          L8_3 = 0.0
          L9_3 = -1.0
          L10_3 = L0_3[1]
          L11_3 = L0_3[2]
          L12_3 = L0_3[3]
          L13_3 = 4.5
          L14_3 = 1.0
          L15_3 = 0.0
          L16_3 = 100.0
          L17_3 = 1.12
          L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3)
        end
      end
      L2_3 = Wait
      L3_3 = 0
      L2_3(L3_3)
    end
  end
  L1_2(L2_2)
end
function L61_1(A0_2)
  local L1_2, L2_2
  L1_2 = L17_1
  L1_2 = L1_2[A0_2]
  if not L1_2 then
    L1_2 = L18_1
    L1_2 = L1_2[A0_2]
    if not L1_2 then
      goto lbl_13
    end
  end
  L1_2 = L60_1
  L2_2 = A0_2
  L1_2(L2_2)
  goto lbl_15
  ::lbl_13::
  L1_2 = L19_1
  L1_2[A0_2] = false
  ::lbl_15::
end
L62_1 = 6.0
function L63_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L0_1.FloorDoors
  L2_2 = L2_2[A0_2]
  L2_2 = L2_2[A1_2]
  L3_2 = vector3
  L4_2 = L2_2.coords
  L4_2 = L4_2.x
  L5_2 = L2_2.coords2
  L5_2 = L5_2.x
  L4_2 = L4_2 + L5_2
  L4_2 = L4_2 * 0.5
  L5_2 = L2_2.coords
  L5_2 = L5_2.y
  L6_2 = L2_2.coords2
  L6_2 = L6_2.y
  L5_2 = L5_2 + L6_2
  L5_2 = L5_2 * 0.5
  L6_2 = L2_2.coords
  L6_2 = L6_2.z
  return L3_2(L4_2, L5_2, L6_2)
end
function L64_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = "jetsam_elev_call_%d_%d"
  L3_2 = L2_2
  L2_2 = L2_2.format
  L4_2 = A0_2
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end
function L65_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = L24_1
  L1_2 = L1_2()
  L2_2 = ipairs
  L3_2 = GetElevatorFloors
  L4_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L3_2(L4_2)
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L45_1
    L9_2 = A0_2
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L8_2 or L9_2
    if L8_2 then
      L9_2 = joaat
      L10_2 = L0_1.CallButton
      L10_2 = L10_2.model
      L11_2 = L10_2
      L10_2 = L10_2.format
      L12_2 = L8_2
      L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L10_2(L11_2, L12_2)
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
    end
    L10_2 = L16_1
    L10_2 = L10_2[A0_2]
    L10_2 = L10_2[L7_2]
    if L10_2 then
      L11_2 = DoesEntityExist
      L12_2 = L10_2
      L11_2 = L11_2(L12_2)
      if L11_2 then
        L11_2 = GetEntityModel
        L12_2 = L10_2
        L11_2 = L11_2(L12_2)
        if L11_2 == L9_2 then
          goto lbl_46
        end
      end
      if L1_2 then
        L11_2 = pcall
        function L12_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
          L0_3 = exports
          L0_3 = L0_3.ox_target
          L1_3 = L0_3
          L0_3 = L0_3.removeLocalEntity
          L2_3 = L10_2
          L3_3 = L64_1
          L4_3 = A0_2
          L5_3 = L7_2
          L3_3, L4_3, L5_3 = L3_3(L4_3, L5_3)
          L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
        end
        L11_2(L12_2)
      end
      L11_2 = L16_1
      L11_2 = L11_2[A0_2]
      L11_2[L7_2] = nil
      L10_2 = nil
    end
    ::lbl_46::
    L11_2 = 0
    if L9_2 and not L10_2 then
      L12_2 = L63_1
      L13_2 = A0_2
      L14_2 = L7_2
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = GetClosestObjectOfType
      L14_2 = L12_2.x
      L15_2 = L12_2.y
      L16_2 = L12_2.z
      L16_2 = L16_2 + 1.0
      L17_2 = L62_1
      L18_2 = L9_2
      L19_2 = false
      L20_2 = false
      L21_2 = false
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
      L11_2 = L13_2
    end
    if 0 ~= L11_2 then
      L12_2 = DoesEntityExist
      L13_2 = L11_2
      L12_2 = L12_2(L13_2)
      if L12_2 then
        L12_2 = L16_1
        L12_2 = L12_2[A0_2]
        L12_2[L7_2] = L11_2
        if L1_2 then
          L12_2 = exports
          L12_2 = L12_2.ox_target
          L13_2 = L12_2
          L12_2 = L12_2.addLocalEntity
          L14_2 = L11_2
          L15_2 = {}
          L16_2 = {}
          L17_2 = L64_1
          L18_2 = A0_2
          L19_2 = L7_2
          L17_2 = L17_2(L18_2, L19_2)
          L16_2.name = L17_2
          L17_2 = L1_1.callTarget
          L18_2 = L17_2
          L17_2 = L17_2.format
          L19_2 = L4_1
          L20_2 = L7_2
          L19_2, L20_2, L21_2 = L19_2(L20_2)
          L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
          L16_2.label = L17_2
          L16_2.icon = "fa-solid fa-elevator"
          L16_2.distance = 1.5
          function L17_2()
            local L0_3, L1_3, L2_3
            L0_3 = L21_1
            L1_3 = A0_2
            L0_3 = L0_3(L1_3)
            L1_3 = nil ~= L0_3
            return L1_3
          end
          L16_2.canInteract = L17_2
          function L17_2()
            local L0_3, L1_3, L2_3, L3_3, L4_3
            L0_3 = PlaySoundFrontend
            L1_3 = -1
            L2_3 = "SELECT"
            L3_3 = "HUD_FRONTEND_DEFAULT_SOUNDSET"
            L4_3 = false
            L0_3(L1_3, L2_3, L3_3, L4_3)
            L0_3 = L28_1
            L1_3 = A0_2
            L2_3 = L7_2
            L0_3(L1_3, L2_3)
          end
          L16_2.onSelect = L17_2
          L15_2[1] = L16_2
          L12_2(L13_2, L14_2, L15_2)
        end
        L12_2 = L3_1
        L13_2 = "call button %d: elevator %d floor %d entity %d"
        L14_2 = L13_2
        L13_2 = L13_2.format
        L15_2 = L8_2
        L16_2 = A0_2
        L17_2 = L7_2
        L18_2 = L11_2
        L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
        L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
      end
    end
  end
end
L66_1 = {}
function L67_1(A0_2)
  local L1_2, L2_2
  L1_2 = L66_1
  L1_2 = L1_2[A0_2]
  if L1_2 then
    return
  end
  L1_2 = L66_1
  L1_2[A0_2] = true
  L1_2 = CreateThread
  function L2_2()
    local L0_3, L1_3
    while true do
      L1_3 = A0_2
      L0_3 = L13_1
      L0_3 = L0_3[L1_3]
      if not L0_3 then
        break
      end
      L0_3 = L65_1
      L1_3 = A0_2
      L0_3(L1_3)
      L0_3 = Wait
      L1_3 = 2000
      L0_3(L1_3)
    end
    L1_3 = A0_2
    L0_3 = L66_1
    L0_3[L1_3] = nil
  end
  L1_2(L2_2)
end
function L68_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L24_1
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = pairs
    L2_2 = L16_1
    L2_2 = L2_2[A0_2]
    L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
    for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
      L7_2 = DoesEntityExist
      L8_2 = L6_2
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L7_2 = pcall
        function L8_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
          L0_3 = exports
          L0_3 = L0_3.ox_target
          L1_3 = L0_3
          L0_3 = L0_3.removeLocalEntity
          L2_3 = L6_2
          L3_3 = L64_1
          L4_3 = A0_2
          L5_3 = L5_2
          L3_3, L4_3, L5_3 = L3_3(L4_3, L5_3)
          L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
        end
        L7_2(L8_2)
      end
    end
  end
  L1_2 = L16_1
  L2_2 = {}
  L1_2[A0_2] = L2_2
end
function L69_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L13_1
  L2_2 = L2_2[A0_2]
  if L2_2 then
    L2_2 = DoesEntityExist
    L3_2 = L13_1
    L3_2 = L3_2[A0_2]
    L2_2 = L2_2(L3_2)
    if L2_2 then
      return
    end
    L2_2 = L13_1
    L2_2[A0_2] = nil
  end
  L2_2 = joaat
  L3_2 = L0_1.CabinModel
  L2_2 = L2_2(L3_2)
  L3_2 = joaat
  L4_2 = L0_1.DoorModel
  L3_2 = L3_2(L4_2)
  L4_2 = GetGameTimer
  L4_2 = L4_2()
  L4_2 = L4_2 + 10000
  while true do
    L5_2 = IsModelValid
    L6_2 = L2_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = IsModelValid
      L6_2 = L3_2
      L5_2 = L5_2(L6_2)
      if L5_2 then
        break
      end
    end
    L5_2 = GetGameTimer
    L5_2 = L5_2()
    if L4_2 < L5_2 then
      L5_2 = print
      L6_2 = "[JETSAM ELEVATOR] Model invalid: "
      L7_2 = IsModelValid
      L8_2 = L2_2
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L7_2 = L0_1.DoorModel
        if L7_2 then
          goto lbl_49
        end
      end
      L7_2 = L0_1.CabinModel
      ::lbl_49::
      L6_2 = L6_2 .. L7_2
      L5_2(L6_2)
      return
    end
    L5_2 = Wait
    L6_2 = 100
    L5_2(L6_2)
  end
  L5_2 = lib
  L5_2 = L5_2.requestModel
  L6_2 = L2_2
  L5_2(L6_2)
  L5_2 = GetElevatorCoords
  L6_2 = A0_2
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = CreateObjectNoOffset
  L7_2 = L2_2
  L8_2 = L5_2.x
  L9_2 = L5_2.y
  L10_2 = L5_2.z
  L11_2 = false
  L12_2 = false
  L13_2 = false
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  if L6_2 then
    L7_2 = DoesEntityExist
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      goto lbl_86
    end
  end
  L7_2 = print
  L8_2 = "[JETSAM ELEVATOR] Failed to spawn elevator "
  L9_2 = A0_2
  L8_2 = L8_2 .. L9_2
  L7_2(L8_2)
  do return end
  ::lbl_86::
  L7_2 = L13_1
  L7_2[A0_2] = L6_2
  L7_2 = SetEntityRotation
  L8_2 = L6_2
  L9_2 = 0.0
  L10_2 = 0.0
  L11_2 = L22_1
  L12_2 = A0_2
  L11_2 = L11_2(L12_2)
  L12_2 = 2
  L13_2 = true
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L7_2 = FreezeEntityPosition
  L8_2 = L6_2
  L9_2 = true
  L7_2(L8_2, L9_2)
  L7_2 = L57_1
  L8_2 = A0_2
  L7_2(L8_2)
  L7_2 = L58_1
  L8_2 = A0_2
  L7_2(L8_2)
  L7_2 = L59_1
  L8_2 = A0_2
  L7_2(L8_2)
  L7_2 = L67_1
  L8_2 = A0_2
  L7_2(L8_2)
  L7_2 = L47_1
  L7_2()
  L7_2 = L34_1
  L7_2()
  L7_2 = L3_1
  L8_2 = "elevator %d spawned at floor %d"
  L9_2 = L8_2
  L8_2 = L8_2.format
  L10_2 = A0_2
  L11_2 = A1_2
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2, L10_2, L11_2)
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
end
function L70_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L19_1
  L1_2[A0_2] = false
  L1_2 = L30_1
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L53_1
  L2_2 = L53_1
  L2_2 = L2_2[A0_2]
  if not L2_2 then
    L2_2 = 0
  end
  L2_2 = L2_2 + 1
  L1_2[A0_2] = L2_2
  L1_2 = ElevatorAnimGen
  L2_2 = "cabin_"
  L3_2 = A0_2
  L2_2 = L2_2 .. L3_2
  L3_2 = ElevatorAnimGen
  L4_2 = "cabin_"
  L5_2 = A0_2
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 + 1
  L1_2[L2_2] = L3_2
  L1_2 = L68_1
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = pairs
  L2_2 = L15_1
  L2_2 = L2_2[A0_2]
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = DoesEntityExist
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = IsEntityAttached
      L8_2 = L6_2
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L7_2 = DetachEntity
        L8_2 = L6_2
        L9_2 = false
        L10_2 = false
        L7_2(L8_2, L9_2, L10_2)
      end
    end
    L7_2 = L26_1
    L8_2 = L6_2
    L7_2(L8_2)
  end
  L1_2 = L15_1
  L2_2 = {}
  L1_2[A0_2] = L2_2
  L1_2 = pairs
  L2_2 = L14_1
  L2_2 = L2_2[A0_2]
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = L26_1
    L8_2 = L6_2[1]
    L7_2(L8_2)
    L7_2 = L26_1
    L8_2 = L6_2[2]
    L7_2(L8_2)
  end
  L1_2 = L14_1
  L2_2 = {}
  L1_2[A0_2] = L2_2
  L1_2 = L26_1
  L2_2 = L13_1
  L2_2 = L2_2[A0_2]
  L1_2(L2_2)
  L1_2 = L13_1
  L1_2[A0_2] = nil
end
function L71_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = L13_1
  L1_2 = L1_2[A0_2]
  L2_2 = L15_1
  L2_2 = L2_2[A0_2]
  if L1_2 then
    L3_2 = L2_2[1]
    if L3_2 then
      L3_2 = L2_2[2]
      if L3_2 then
        goto lbl_14
      end
    end
  end
  do return end
  ::lbl_14::
  L3_2 = 1
  L4_2 = 2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.CabinDoorOffsets
    L7_2 = L7_2[L6_2]
    L8_2 = SetEntityNoCollisionEntity
    L9_2 = L1_2
    L10_2 = L2_2[L6_2]
    L11_2 = false
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = AttachEntityToEntity
    L9_2 = L2_2[L6_2]
    L10_2 = L1_2
    L11_2 = 0
    L12_2 = L7_2.x
    L13_2 = L7_2.y
    L14_2 = L7_2.z
    L15_2 = 0.0
    L16_2 = 0.0
    L17_2 = L7_2.heading
    L18_2 = false
    L19_2 = false
    L20_2 = true
    L21_2 = false
    L22_2 = 2
    L23_2 = true
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
  end
  L3_2 = pairs
  L4_2 = L14_1
  L4_2 = L4_2[A0_2]
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = SetEntityNoCollisionEntity
    L10_2 = L1_2
    L11_2 = L8_2[1]
    L12_2 = false
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = SetEntityNoCollisionEntity
    L10_2 = L1_2
    L11_2 = L8_2[2]
    L12_2 = false
    L9_2(L10_2, L11_2, L12_2)
  end
end
function L72_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = "cabin_"
  L2_2 = A0_2
  L1_2 = L1_2 .. L2_2
  L2_2 = ElevatorAnimGen
  L3_2 = ElevatorAnimGen
  L3_2 = L3_2[L1_2]
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 + 1
  L2_2[L1_2] = L3_2
  L2_2 = L13_1
  L2_2 = L2_2[A0_2]
  if L2_2 then
    L3_2 = DoesEntityExist
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = SetEntityVelocity
      L4_2 = L2_2
      L5_2 = 0.0
      L6_2 = 0.0
      L7_2 = 0.0
      L3_2(L4_2, L5_2, L6_2, L7_2)
      L3_2 = FreezeEntityPosition
      L4_2 = L2_2
      L5_2 = true
      L3_2(L4_2, L5_2)
      L3_2 = SetEntityRotation
      L4_2 = L2_2
      L5_2 = 0.0
      L6_2 = 0.0
      L7_2 = L22_1
      L8_2 = A0_2
      L7_2 = L7_2(L8_2)
      L8_2 = 2
      L9_2 = true
      L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
  L3_2 = pairs
  L4_2 = L15_1
  L4_2 = L4_2[A0_2]
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = DoesEntityExist
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L9_2 = IsEntityAttached
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L9_2 = DetachEntity
        L10_2 = L8_2
        L11_2 = false
        L12_2 = false
        L9_2(L10_2, L11_2, L12_2)
      end
    end
  end
end
function L73_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = L13_1
  L3_2 = L3_2[A0_2]
  if not L3_2 then
    return
  end
  L4_2 = L53_1
  L5_2 = L53_1
  L5_2 = L5_2[A0_2]
  if not L5_2 then
    L5_2 = 0
  end
  L5_2 = L5_2 + 1
  L4_2[A0_2] = L5_2
  L4_2 = L23_1
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = L71_1
    L5_2 = A0_2
    L4_2(L5_2)
    L4_2 = L0_1.Elevators
    L4_2 = L4_2[A0_2]
    L4_2 = L4_2.baseCoords
    L5_2 = FollowRidePathVelocity
    L6_2 = L3_2
    L7_2 = L4_2.x
    L8_2 = L4_2.y
    L9_2 = BuildRidePath
    L10_2 = A0_2
    L11_2 = A1_2
    L12_2 = A2_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = "cabin_"
    L11_2 = A0_2
    L10_2 = L10_2 .. L11_2
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
    return
  end
  L4_2 = GetElevatorTravelMs
  L5_2 = A0_2
  L6_2 = A1_2.currentFloor
  L7_2 = A1_2.targetFloor
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = GetElevatorCoords
  L6_2 = A0_2
  L7_2 = A1_2.targetFloor
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TranslateObjectCoordsCubicBezier
  L7_2 = L3_2
  L8_2 = L5_2
  L9_2 = L4_2
  L10_2 = L0_1.BezierCurve
  L11_2 = A2_2
  L12_2 = "cabin_"
  L13_2 = A0_2
  L12_2 = L12_2 .. L13_2
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L6_2 = L15_1
  L6_2 = L6_2[A0_2]
  L7_2 = L50_1
  L8_2 = A0_2
  L9_2 = L5_2
  L10_2 = false
  L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
  L9_2 = TranslateObjectCoordsCubicBezier
  L10_2 = L6_2[1]
  L11_2 = L7_2
  L12_2 = L4_2
  L13_2 = L0_1.BezierCurve
  L14_2 = A2_2
  L15_2 = "door1_"
  L16_2 = A0_2
  L15_2 = L15_2 .. L16_2
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L9_2 = TranslateObjectCoordsCubicBezier
  L10_2 = L6_2[2]
  L11_2 = L8_2
  L12_2 = L4_2
  L13_2 = L0_1.BezierCurve
  L14_2 = A2_2
  L15_2 = "door2_"
  L16_2 = A0_2
  L15_2 = L15_2 .. L16_2
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
end
function L74_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L21_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.isMoving
    if not L2_2 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L2_2 = "jetsam_elevator_menu_"
  L3_2 = A0_2
  L2_2 = L2_2 .. L3_2
  L3_2 = lib
  L3_2 = L3_2.registerContext
  L4_2 = {}
  L4_2.id = L2_2
  L5_2 = L1_1.title
  L4_2.title = L5_2
  L5_2 = L7_1
  L6_2 = A0_2
  L7_2 = L1_2.currentFloor
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L28_1
    L2_3 = A0_2
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2.options = L5_2
  L3_2(L4_2)
  L3_2 = lib
  L3_2 = L3_2.showContext
  L4_2 = L2_2
  L3_2(L4_2)
end
L75_1 = 0
L76_1 = ipairs
L77_1 = L0_1.Elevators
L76_1, L77_1, L78_1, L79_1 = L76_1(L77_1)
for L80_1, L81_1 in L76_1, L77_1, L78_1, L79_1 do
  L82_1 = lib
  L82_1 = L82_1.points
  L82_1 = L82_1.new
  L83_1 = {}
  L84_1 = L81_1.spawnZone
  L84_1 = L84_1.coords
  L83_1.coords = L84_1
  L84_1 = L81_1.spawnZone
  L84_1 = L84_1.radius
  L83_1.distance = L84_1
  function L84_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
    L0_2 = L75_1
    L0_2 = L0_2 + 1
    L75_1 = L0_2
    L0_2 = SetInteriorProbeLength
    L1_2 = 50.0
    L0_2(L1_2)
    L0_2 = L21_1
    L1_2 = L80_1
    L0_2 = L0_2(L1_2)
    L1_2 = nil
    if L0_2 then
      L2_2 = L0_2.isMoving
      if L2_2 then
        L2_2 = L0_2.targetFloor
        L1_2 = L2_2 or L1_2
      end
      if not L2_2 then
        L1_2 = L0_2.currentFloor
      end
    else
      L2_2 = L25_1
      L3_2 = L80_1
      L4_2 = GetEntityCoords
      L5_2 = PlayerPedId
      L5_2 = L5_2()
      L4_2 = L4_2(L5_2)
      L4_2 = L4_2.z
      L2_2 = L2_2(L3_2, L4_2)
      L1_2 = L2_2
    end
    L2_2 = L69_1
    L3_2 = L80_1
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
  L83_1.onEnter = L84_1
  function L84_1()
    local L0_2, L1_2, L2_2
    L0_2 = math
    L0_2 = L0_2.max
    L1_2 = 0
    L2_2 = L75_1
    L2_2 = L2_2 - 1
    L0_2 = L0_2(L1_2, L2_2)
    L75_1 = L0_2
    L0_2 = L75_1
    if 0 == L0_2 then
      L0_2 = SetInteriorProbeLength
      L1_2 = 0.0
      L0_2(L1_2)
    end
    L0_2 = L70_1
    L1_2 = L80_1
    L0_2(L1_2)
  end
  L83_1.onExit = L84_1
  L82_1(L83_1)
  L82_1 = lib
  L82_1 = L82_1.zones
  L82_1 = L82_1.box
  L83_1 = {}
  L84_1 = L81_1.insideZone
  L84_1 = L84_1.coords
  L83_1.coords = L84_1
  L84_1 = L81_1.insideZone
  L84_1 = L84_1.size
  L83_1.size = L84_1
  L84_1 = L81_1.insideZone
  L84_1 = L84_1.rotation
  L83_1.rotation = L84_1
  L84_1 = L0_1.Debug
  L83_1.debug = L84_1
  function L84_1()
    local L0_2, L1_2
    L1_2 = L80_1
    L0_2 = L17_1
    L0_2[L1_2] = true
    L0_2 = L61_1
    L1_2 = L80_1
    L0_2(L1_2)
    L0_2 = L0_1.AutoOpenMenu
    if L0_2 then
      L0_2 = L74_1
      L1_2 = L80_1
      L0_2(L1_2)
    end
  end
  L83_1.onEnter = L84_1
  function L84_1()
    local L0_2, L1_2
    L1_2 = L80_1
    L0_2 = L17_1
    L0_2[L1_2] = false
    L0_2 = L61_1
    L1_2 = L80_1
    L0_2(L1_2)
    L0_2 = L6_1
    L1_2 = nil
    L0_2(L1_2)
  end
  L83_1.onExit = L84_1
  function L84_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = L21_1
    L1_2 = L80_1
    L0_2 = L0_2(L1_2)
    if L0_2 then
      L1_2 = L0_2.isMoving
      if not L1_2 then
        goto lbl_18
      end
    end
    L1_2 = L6_1
    if L0_2 then
      L2_2 = L1_1.moving
      if L2_2 then
        goto lbl_16
      end
    end
    L2_2 = nil
    ::lbl_16::
    L1_2(L2_2)
    do return end
    ::lbl_18::
    L1_2 = L6_1
    L2_2 = L1_1.selectFloor
    L1_2(L2_2)
    L1_2 = IsControlJustPressed
    L2_2 = 0
    L3_2 = 38
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L1_2 = L74_1
      L2_2 = L80_1
      L1_2(L2_2)
    end
  end
  L83_1.inside = L84_1
  L82_1(L83_1)
  L82_1 = lib
  L82_1 = L82_1.zones
  L82_1 = L82_1.box
  L83_1 = {}
  L84_1 = L81_1.callZone
  L84_1 = L84_1.coords
  L83_1.coords = L84_1
  L84_1 = L81_1.callZone
  L84_1 = L84_1.size
  L83_1.size = L84_1
  L84_1 = L81_1.callZone
  L84_1 = L84_1.rotation
  L83_1.rotation = L84_1
  L84_1 = L0_1.Debug
  L83_1.debug = L84_1
  function L84_1()
    local L0_2, L1_2
    L1_2 = L80_1
    L0_2 = L18_1
    L0_2[L1_2] = true
    L0_2 = L61_1
    L1_2 = L80_1
    L0_2(L1_2)
  end
  L83_1.onEnter = L84_1
  function L84_1()
    local L0_2, L1_2
    L1_2 = L80_1
    L0_2 = L18_1
    L0_2[L1_2] = false
    L0_2 = L61_1
    L1_2 = L80_1
    L0_2(L1_2)
    L0_2 = L6_1
    L1_2 = nil
    L0_2(L1_2)
  end
  L83_1.onExit = L84_1
  function L84_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L0_2 = L21_1
    L1_2 = L80_1
    L0_2 = L0_2(L1_2)
    if not L0_2 then
      return
    end
    L1_2 = L0_2.isMoving
    if L1_2 then
      L1_2 = L6_1
      L2_2 = L1_1.moving
      L1_2(L2_2)
      return
    end
    L1_2 = GetEntityCoords
    L2_2 = PlayerPedId
    L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L2_2()
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
    L2_2 = L25_1
    L3_2 = L80_1
    L4_2 = L1_2.z
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L80_1
    L3_2 = L16_1
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2[L2_2]
    if L3_2 then
      L4_2 = DoesEntityExist
      L5_2 = L3_2
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L4_2 = L24_1
        L4_2 = L4_2()
        if not L4_2 then
          L4_2 = GetEntityCoords
          L5_2 = L3_2
          L4_2 = L4_2(L5_2)
          L4_2 = L1_2 - L4_2
          L4_2 = #L4_2
          L5_2 = L0_1.CallButton
          L5_2 = L5_2.distance
          if not (L4_2 > L5_2) then
            goto lbl_51
          end
        end
        L4_2 = L6_1
        L5_2 = nil
        L4_2(L5_2)
        return
      end
    end
    ::lbl_51::
    L4_2 = L0_2.currentFloor
    if L2_2 == L4_2 then
      L4_2 = L6_1
      L5_2 = nil
      L4_2(L5_2)
      return
    end
    L4_2 = L6_1
    L5_2 = L1_1.call
    L4_2(L5_2)
    L4_2 = IsControlJustPressed
    L5_2 = 0
    L6_2 = 38
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = PlaySoundFrontend
      L5_2 = -1
      L6_2 = "SELECT"
      L7_2 = "HUD_FRONTEND_DEFAULT_SOUNDSET"
      L8_2 = false
      L4_2(L5_2, L6_2, L7_2, L8_2)
      L4_2 = L28_1
      L5_2 = L80_1
      L6_2 = L2_2
      L4_2(L5_2, L6_2)
    end
  end
  L83_1.inside = L84_1
  L82_1(L83_1)
end
L76_1 = {}
L77_1 = 1
L78_1 = L0_1.Elevators
L78_1 = #L78_1
L79_1 = 1
for L80_1 = L77_1, L78_1, L79_1 do
  L81_1 = AddStateBagChangeHandler
  L82_1 = L2_1
  L83_1 = L80_1
  L82_1 = L82_1 .. L83_1
  L83_1 = nil
  function L84_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
    if not A2_2 then
      return
    end
    L3_2 = L47_1
    L4_2 = L80_1
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
    L4_2 = L80_1
    L3_2 = L13_1
    L3_2 = L3_2[L4_2]
    if not L3_2 then
      return
    end
    L4_2 = L80_1
    L3_2 = L76_1
    L6_2 = L80_1
    L5_2 = L76_1
    L5_2 = L5_2[L6_2]
    if not L5_2 then
      L5_2 = 0
    end
    L5_2 = L5_2 + 1
    L3_2[L4_2] = L5_2
    L4_2 = L80_1
    L3_2 = L76_1
    L3_2 = L3_2[L4_2]
    L4_2 = L0_1.Voice
    L5_2 = A2_2.isMoving
    if L5_2 then
      L5_2 = A2_2.targetFloor
      if L5_2 then
        L5_2 = GetNetworkTimeAccurate
        L5_2 = L5_2()
        L6_2 = tonumber
        L7_2 = A2_2.departAt
        L6_2 = L6_2(L7_2)
        if L6_2 then
          L7_2 = L6_2 - L5_2
          L8_2 = L27_1
          L8_2 = 2 * L8_2
          if not (L7_2 > L8_2) then
            goto lbl_52
          end
        end
        L7_2 = L27_1
        L6_2 = L5_2 + L7_2
        ::lbl_52::
        L7_2 = L56_1
        L8_2 = L80_1
        L9_2 = A2_2.currentFloor
        L7_2(L8_2, L9_2)
        L7_2 = L54_1
        L8_2 = L80_1
        L9_2 = L55_1
        L10_2 = L80_1
        L11_2 = A2_2.currentFloor
        L12_2 = false
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L10_2 = math
        L10_2 = L10_2.max
        L11_2 = 200
        L12_2 = math
        L12_2 = L12_2.min
        L13_2 = L0_1.DoorMs
        L14_2 = L6_2 - L5_2
        L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2, L14_2)
        L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2, L12_2)
        L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
        L7_2 = L29_1
        L8_2 = GetEntityCoords
        L10_2 = L80_1
        L9_2 = L13_1
        L9_2 = L9_2[L10_2]
        L8_2 = L8_2(L9_2)
        L9_2 = false
        L7_2(L8_2, L9_2)
        L7_2 = CreateThread
        function L8_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3
          L0_3 = L6_2
          L1_3 = GetNetworkTimeAccurate
          L1_3 = L1_3()
          L0_3 = L0_3 - L1_3
          if L0_3 > 0 then
            L1_3 = Wait
            L2_3 = L0_3
            L1_3(L2_3)
          end
          L2_3 = L80_1
          L1_3 = L13_1
          L1_3 = L1_3[L2_3]
          if not L1_3 then
            return
          end
          L2_3 = L80_1
          L1_3 = L17_1
          L1_3 = L1_3[L2_3]
          if L1_3 then
            L1_3 = L73_1
            L2_3 = L80_1
            L3_3 = A2_2
            L4_3 = L6_2
            L1_3(L2_3, L3_3, L4_3)
          end
          L1_3 = L36_1
          L2_3 = L80_1
          L1_3(L2_3)
        end
        L7_2(L8_2)
        if L4_2 then
          L7_2 = CreateThread
          function L8_2()
            local L0_3, L1_3, L2_3, L3_3
            L0_3 = L35_1
            L1_3 = L80_1
            L2_3 = L4_2.doorsClosing
            L0_3(L1_3, L2_3)
            L1_3 = L80_1
            L0_3 = L76_1
            L0_3 = L0_3[L1_3]
            L1_3 = L3_2
            if L0_3 ~= L1_3 then
              return
            end
            L0_3 = L0_1.FloorHeights
            L1_3 = A2_2.targetFloor
            L0_3 = L0_3[L1_3]
            L1_3 = L0_1.FloorHeights
            L2_3 = A2_2.currentFloor
            L1_3 = L1_3[L2_3]
            L0_3 = L0_3 > L1_3
            L1_3 = L35_1
            L2_3 = L80_1
            if L0_3 then
              L3_3 = L4_2.goingUp
              if L3_3 then
                goto lbl_30
              end
            end
            L3_3 = L4_2.goingDown
            ::lbl_30::
            L1_3(L2_3, L3_3)
          end
          L7_2(L8_2)
        end
    end
    else
      L5_2 = A2_2.isMoving
      if not L5_2 then
        L5_2 = A2_2.doorsOpen
        if L5_2 then
          L5_2 = L23_1
          L6_2 = L80_1
          L5_2 = L5_2(L6_2)
          if L5_2 then
            L5_2 = L72_1
            L6_2 = L80_1
            L5_2(L6_2)
          end
          L6_2 = L80_1
          L5_2 = L13_1
          L5_2 = L5_2[L6_2]
          L6_2 = GetElevatorCoords
          L7_2 = L80_1
          L8_2 = A2_2.currentFloor
          L6_2 = L6_2(L7_2, L8_2)
          L7_2 = SetEntityCoords
          L8_2 = L5_2
          L9_2 = L6_2.x
          L10_2 = L6_2.y
          L11_2 = L6_2.z
          L12_2 = false
          L13_2 = false
          L14_2 = false
          L15_2 = false
          L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
          L7_2 = L30_1
          L8_2 = L80_1
          L7_2(L8_2)
          L8_2 = L80_1
          L7_2 = L15_1
          L7_2 = L7_2[L8_2]
          L8_2 = L50_1
          L9_2 = L80_1
          L10_2 = L6_2
          L11_2 = false
          L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
          L10_2 = L52_1
          L11_2 = L7_2[1]
          L12_2 = L8_2
          L10_2(L11_2, L12_2)
          L10_2 = L52_1
          L11_2 = L7_2[2]
          L12_2 = L9_2
          L10_2(L11_2, L12_2)
          L10_2 = L56_1
          L11_2 = L80_1
          L12_2 = A2_2.currentFloor
          L10_2(L11_2, L12_2)
          L10_2 = CreateThread
          function L11_2()
            local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
            L0_3 = L35_1
            L1_3 = L80_1
            L2_3 = L4_2
            if L2_3 then
              L2_3 = L4_2.floors
              if L2_3 then
                L2_3 = L4_2.floors
                L3_3 = A2_2.currentFloor
                L2_3 = L2_3[L3_3]
              end
            end
            L0_3(L1_3, L2_3)
            L1_3 = L80_1
            L0_3 = L76_1
            L0_3 = L0_3[L1_3]
            L1_3 = L3_2
            if L0_3 == L1_3 then
              L1_3 = L80_1
              L0_3 = L13_1
              L0_3 = L0_3[L1_3]
              if L0_3 then
                goto lbl_25
              end
            end
            do return end
            ::lbl_25::
            L0_3 = L54_1
            L1_3 = L80_1
            L2_3 = L55_1
            L3_3 = L80_1
            L4_3 = A2_2.currentFloor
            L5_3 = true
            L2_3 = L2_3(L3_3, L4_3, L5_3)
            L3_3 = L0_1.DoorMs
            L0_3(L1_3, L2_3, L3_3)
            L0_3 = L29_1
            L1_3 = L6_2
            L2_3 = true
            L0_3(L1_3, L2_3)
            L0_3 = L35_1
            L1_3 = L80_1
            L2_3 = L4_2
            if L2_3 then
              L2_3 = L4_2.doorsOpening
            end
            L0_3(L1_3, L2_3)
          end
          L10_2(L11_2)
        end
      end
    end
  end
  L81_1(L82_1, L83_1, L84_1)
end
L77_1 = AddEventHandler
L78_1 = "onResourceStop"
function L79_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = GetCurrentResourceName
  L1_2 = L1_2()
  if L1_2 ~= A0_2 then
    return
  end
  L1_2 = 1
  L2_2 = L0_1.Elevators
  L2_2 = #L2_2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = L70_1
    L6_2 = L4_2
    L5_2(L6_2)
  end
  L1_2 = L43_1
  if L1_2 then
    L1_2 = RemoveReplaceTexture
    L2_2 = L0_1.CallButton
    L2_2 = L2_2.txd
    L3_2 = L0_1.CallButton
    L3_2 = L3_2.tex
    L1_2(L2_2, L3_2)
  end
  L1_2 = L6_1
  L2_2 = nil
  L1_2(L2_2)
  L1_2 = ReleaseAmbientAudioBank
  L1_2()
  L1_2 = pairs
  L2_2 = L31_1
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = type
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    if "string" == L7_2 and "loading" ~= L6_2 then
      L7_2 = ReleaseNamedScriptAudioBank
      L8_2 = L6_2
      L7_2(L8_2)
    end
  end
end
L77_1(L78_1, L79_1)
