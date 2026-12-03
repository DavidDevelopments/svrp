local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = lib
if not L0_1 then
  L0_1 = print
  L1_1 = "ox_lib is not loaded! Please ensure ox_lib is started before this resource."
  L0_1(L1_1)
  return
end
L0_1 = {}
L1_1 = {}
L2_1 = vec3
L3_1 = 93.300003051758
L4_1 = -362.14999389648
L5_1 = 43.0
L2_1 = L2_1(L3_1, L4_1, L5_1)
L3_1 = vec3
L4_1 = 76.449996948242
L5_1 = -362.14999389648
L6_1 = 43.0
L3_1 = L3_1(L4_1, L5_1, L6_1)
L4_1 = vec3
L5_1 = 76.400001525879
L6_1 = -379.0
L7_1 = 43.0
L4_1 = L4_1(L5_1, L6_1, L7_1)
L5_1 = vec3
L6_1 = 93.300003051758
L7_1 = -379.0
L8_1 = 43.0
L5_1, L6_1, L7_1, L8_1 = L5_1(L6_1, L7_1, L8_1)
L1_1[1] = L2_1
L1_1[2] = L3_1
L1_1[3] = L4_1
L1_1[4] = L5_1
L1_1[5] = L6_1
L1_1[6] = L7_1
L1_1[7] = L8_1
L0_1.points = L1_1
L0_1.thickness = 85.45
L1_1 = {}
L2_1 = {}
function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L6_2 = string
  L6_2 = L6_2.format
  L7_2 = "%.2f_%.2f_%.2f_%.2f_%.2f_%.2f"
  L8_2 = A0_2
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = A3_2
  L12_2 = A4_2
  L13_2 = A5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L7_2 = L1_1
  L7_2 = L7_2[L6_2]
  if L7_2 then
    L7_2 = Config
    L7_2 = L7_2.Debug
    if L7_2 then
      L7_2 = print
      L8_2 = "Dry volume already created for key: "
      L9_2 = L6_2
      L8_2 = L8_2 .. L9_2
      L7_2(L8_2)
    end
    L7_2 = L1_1
    L7_2 = L7_2[L6_2]
    return L7_2
  end
  L7_2 = Citizen
  L7_2 = L7_2.InvokeNative
  L8_2 = 246531805
  L9_2 = A0_2
  L10_2 = A1_2
  L11_2 = A2_2
  L12_2 = A3_2
  L13_2 = A4_2
  L14_2 = A5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L8_2 = L1_1
  L8_2[L6_2] = L7_2
  L8_2 = table
  L8_2 = L8_2.insert
  L9_2 = L2_1
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  return L7_2
end
L4_1 = AddEventHandler
L5_1 = "onResourceStop"
function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = GetCurrentResourceName
  L1_2 = L1_2()
  if A0_2 == L1_2 then
    L1_2 = ipairs
    L2_2 = L2_1
    L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
    for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
      L7_2 = Citizen
      L7_2 = L7_2.InvokeNative
      L8_2 = 2076878567
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
    L1_2 = Config
    L1_2 = L1_2.Debug
    if L1_2 then
      L1_2 = print
      L2_2 = "All dry volumes removed"
      L1_2(L2_2)
    end
  end
end
L4_1(L5_1, L6_1)
L4_1 = lib
L4_1 = L4_1.zones
L4_1 = L4_1.poly
L5_1 = {}
L6_1 = L0_1.points
L5_1.points = L6_1
L6_1 = L0_1.thickness
L5_1.thickness = L6_1
L6_1 = Config
L6_1 = L6_1.Debug
L5_1.debug = L6_1
function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = Config
  L1_2 = L1_2.Debug
  if L1_2 then
    L1_2 = print
    L2_2 = "Entered dry volume zone"
    L1_2(L2_2)
  end
end
L5_1.onEnter = L6_1
function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = Config
  L1_2 = L1_2.Debug
  if L1_2 then
    L1_2 = print
    L2_2 = "Exited dry volume zone"
    L1_2(L2_2)
  end
end
L5_1.onExit = L6_1
L4_1 = L4_1(L5_1)
L5_1 = Citizen
L5_1 = L5_1.CreateThread
function L6_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L0_2 = {}
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L0_1.points
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L0_2
    L10_2 = L7_2.x
    L8_2(L9_2, L10_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2
    L10_2 = L7_2.y
    L8_2(L9_2, L10_2)
  end
  L2_2 = math
  L2_2 = L2_2.min
  L3_2 = table
  L3_2 = L3_2.unpack
  L4_2 = L0_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L3_2(L4_2)
  L2_2 = math.min(table.unpack(L0_2))
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = table
  L4_2 = L4_2.unpack
  L5_2 = L0_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L4_2(L5_2)
  L3_2 = math.max(table.unpack(L0_2))
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = table
  L5_2 = L5_2.unpack
  L6_2 = L1_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L5_2(L6_2)
  L4_2 = math.min(table.unpack(L1_2))
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = table
  L6_2 = L6_2.unpack
  L7_2 = L1_2
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L6_2(L7_2)
  L5_2 = math.max(table.unpack(L1_2))
  L6_2 = L0_1.points
  L6_2 = L6_2[1]
  L6_2 = L6_2.z
  L7_2 = L0_1.thickness
  L7_2 = L7_2 / 2
  L6_2 = L6_2 - L7_2
  L7_2 = L0_1.points
  L7_2 = L7_2[1]
  L7_2 = L7_2.z
  L8_2 = L0_1.thickness
  L8_2 = L8_2 / 2
  L7_2 = L7_2 + L8_2
  L8_2 = L3_1
  L9_2 = L2_2
  L10_2 = L4_2
  L11_2 = L6_2
  L12_2 = L3_2
  L13_2 = L5_2
  L14_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = Config
  L9_2 = L9_2.Debug
  if L9_2 then
    L9_2 = print
    L10_2 = "Permanent dry volume created! ID: "
    L11_2 = tostring
    L12_2 = L8_2
    L11_2 = L11_2(L12_2)
    L10_2 = L10_2 .. L11_2
    L9_2(L10_2)
    L9_2 = print
    L10_2 = string
    L10_2 = L10_2.format
    L11_2 = "Dry volume AABB: xMin=%.2f, yMin=%.2f, zMin=%.2f, xMax=%.2f, yMax=%.2f, zMax=%.2f"
    L12_2 = L2_2
    L13_2 = L4_2
    L14_2 = L6_2
    L15_2 = L3_2
    L16_2 = L5_2
    L17_2 = L7_2
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  end
end
L5_1(L6_1)
