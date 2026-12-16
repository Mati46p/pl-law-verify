import PlLaw.Ext

/-! DU/1974/141: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1974_141
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1985/85" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/960" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/305" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/55" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2025/1423" => .obowiazujacy
  | "DU/2025/1661" => .obowiazujacy
  | "DU/2026/1046" => .obowiazujacy
  | "DU/2026/25" => .obowiazujacy
  | "DU/2026/473" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨26, "DU/1974/141"⟩, ⟨27, "DU/1974/141"⟩, ⟨31, "DU/1974/141"⟩, ⟨34, "DU/2025/1661"⟩, ⟨101, "DU/1964/296"⟩, ⟨148, "DU/1982/230"⟩, ⟨157, "DU/1982/230"⟩, ⟨236, "DU/2025/1661"⟩, ⟨467, "DU/2018/1629"⟩, ⟨519, "DU/2025/1661"⟩, ⟨539, "DU/1991/350"⟩, ⟨613, "DU/1974/141"⟩, ⟨615, "DU/2025/1661"⟩, ⟨622, "DU/2025/1661"⟩, ⟨668, "DU/2018/2215"⟩, ⟨694, "DU/1964/296"⟩, ⟨815, "DU/2012/1529"⟩, ⟨953, "DU/1964/296"⟩, ⟨1049, "DU/2016/1860"⟩, ⟨1126, "DU/2025/1661"⟩, ⟨1137, "DU/2018/305"⟩, ⟨1281, "DU/1998/887"⟩, ⟨1282, "DU/1998/887"⟩, ⟨1283, "DU/1999/636"⟩, ⟨1284, "DU/1999/636"⟩, ⟨1350, "DU/1998/887"⟩, ⟨1355, "DU/1998/887"⟩, ⟨1380, "DU/2016/1860"⟩, ⟨1401, "DU/2016/1860"⟩, ⟨1447, "DU/2016/1860"⟩, ⟨1451, "DU/2016/1860"⟩, ⟨1455, "DU/2016/1860"⟩, ⟨1960, "DU/1964/296"⟩, ⟨1988, "DU/2007/589"⟩, ⟨2002, "DU/2019/55"⟩, ⟨2007, "DU/2019/55"⟩, ⟨2026, "DU/1964/93"⟩, ⟨2042, "DU/1974/141"⟩, ⟨2053, "DU/1964/93"⟩, ⟨2055, "DU/2022/655"⟩, ⟨2060, "DU/1998/887"⟩, ⟨2062, "DU/1964/93"⟩, ⟨2070, "DU/2018/646"⟩, ⟨2072, "DU/1998/887"⟩, ⟨2075, "DU/1998/887"⟩, ⟨2075, "DU/2018/646"⟩, ⟨2076, "DU/1998/887"⟩, ⟨2119, "DU/2025/1661"⟩, ⟨2123, "DU/2026/1046"⟩, ⟨2124, "DU/2025/807"⟩, ⟨2128, "DU/2026/25"⟩, ⟨2144, "DU/2006/1587"⟩, ⟨2152, "DU/2016/960"⟩, ⟨2154, "DU/1997/943"⟩, ⟨2160, "DU/1985/85"⟩, ⟨2161, "DU/2026/473"⟩, ⟨2169, "DU/2025/1423"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1974_141
