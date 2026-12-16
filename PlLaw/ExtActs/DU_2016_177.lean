import PlLaw.Ext

/-! DU/2016/177: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_177
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2005/1417" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2016/178" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2025/1178" => .obowiazujacy
  | "DU/2025/304" => .obowiazujacy
  | "DU/2026/26" => .obowiazujacy
  | "DU/2026/370" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/2018/1668"⟩, ⟨64, "DU/1974/141"⟩, ⟨87, "DU/1990/179"⟩, ⟨87, "DU/1990/462"⟩, ⟨87, "DU/1996/491"⟩, ⟨87, "DU/2001/1353"⟩, ⟨87, "DU/2002/676"⟩, ⟨87, "DU/2006/708"⟩, ⟨87, "DU/2006/709"⟩, ⟨87, "DU/2010/523"⟩, ⟨87, "DU/2016/904"⟩, ⟨87, "DU/2016/1947"⟩, ⟨87, "DU/2018/138"⟩, ⟨253, "DU/1997/740"⟩, ⟨253, "DU/2010/523"⟩, ⟨255, "DU/1997/602"⟩, ⟨342, "DU/2009/1240"⟩, ⟨343, "DU/2009/1240"⟩, ⟨344, "DU/2009/1240"⟩, ⟨347, "DU/2022/655"⟩, ⟨362, "DU/1997/555"⟩, ⟨364, "DU/2010/1228"⟩, ⟨401, "DU/2001/1070"⟩, ⟨404, "DU/1960/168"⟩, ⟨404, "DU/2022/655"⟩, ⟨427, "DU/1998/1016"⟩, ⟨448, "DU/2006/1592"⟩, ⟨504, "DU/1982/124"⟩, ⟨504, "DU/1982/145"⟩, ⟨504, "DU/1991/91"⟩, ⟨543, "DU/2001/1070"⟩, ⟨554, "DU/1997/555"⟩, ⟨614, "DU/2001/1198"⟩, ⟨621, "DU/2005/1538"⟩, ⟨630, "DU/2010/1228"⟩, ⟨631, "DU/2001/1198"⟩, ⟨669, "DU/1974/141"⟩, ⟨670, "DU/1974/141"⟩, ⟨671, "DU/1974/141"⟩, ⟨672, "DU/2001/1371"⟩, ⟨701, "DU/1974/141"⟩, ⟨710, "DU/1998/887"⟩, ⟨713, "DU/1999/636"⟩, ⟨714, "DU/1999/636"⟩, ⟨715, "DU/1999/636"⟩, ⟨718, "DU/1999/636"⟩, ⟨719, "DU/1999/636"⟩, ⟨728, "DU/2001/1070"⟩, ⟨742, "DU/1999/636"⟩, ⟨749, "DU/2022/655"⟩, ⟨771, "DU/1998/1118"⟩, ⟨794, "DU/1998/887"⟩, ⟨797, "DU/1998/1118"⟩, ⟨798, "DU/1998/887"⟩, ⟨799, "DU/2001/1070"⟩, ⟨800, "DU/2001/1070"⟩, ⟨802, "DU/2001/1070"⟩, ⟨807, "DU/1998/887"⟩, ⟨808, "DU/1994/214"⟩, ⟨815, "DU/1982/214"⟩, ⟨815, "DU/1974/141"⟩, ⟨818, "DU/2022/655"⟩, ⟨821, "DU/1998/1117"⟩, ⟨849, "DU/1997/555"⟩, ⟨854, "DU/1997/553"⟩, ⟨873, "DU/2001/1070"⟩, ⟨875, "DU/1971/114"⟩, ⟨875, "DU/2001/1148"⟩, ⟨940, "DU/2001/1198"⟩, ⟨972, "DU/1997/555"⟩, ⟨1015, "DU/1997/555"⟩, ⟨1022, "DU/1997/555"⟩, ⟨1073, "DU/1997/553"⟩, ⟨1087, "DU/2001/1070"⟩, ⟨1126, "DU/1998/1125"⟩, ⟨1139, "DU/1998/1125"⟩, ⟨1143, "DU/2009/157"⟩, ⟨1155, "DU/1960/168"⟩, ⟨1167, "DU/2019/125"⟩, ⟨1170, "DU/2019/125"⟩, ⟨1171, "DU/2019/125"⟩, ⟨1175, "DU/2019/125"⟩, ⟨1181, "DU/2019/125"⟩, ⟨1184, "DU/2025/304"⟩, ⟨1185, "DU/2025/304"⟩, ⟨1195, "DU/2025/1178"⟩, ⟨1197, "DU/2016/2261"⟩, ⟨1202, "DU/2026/26"⟩, ⟨1211, "DU/2026/370"⟩, ⟨1213, "DU/2016/178"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨503, "DU/2005/1417"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_177
