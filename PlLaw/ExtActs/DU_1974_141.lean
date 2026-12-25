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
  | "DU/1991/350" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/305" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/55" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2025/1661" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨12, "DU/1974/141"⟩, ⟨13, "DU/1974/141"⟩, ⟨17, "DU/1974/141"⟩, ⟨20, "DU/2025/1661"⟩, ⟨91, "DU/1964/296"⟩, ⟨137, "DU/1982/230"⟩, ⟨146, "DU/1982/230"⟩, ⟨234, "DU/2025/1661"⟩, ⟨466, "DU/2018/1629"⟩, ⟨516, "DU/2025/1661"⟩, ⟨536, "DU/1991/350"⟩, ⟨610, "DU/1974/141"⟩, ⟨611, "DU/2025/1661"⟩, ⟨619, "DU/2025/1661"⟩, ⟨665, "DU/2018/2215"⟩, ⟨691, "DU/1964/296"⟩, ⟨810, "DU/2012/1529"⟩, ⟨945, "DU/1964/296"⟩, ⟨1044, "DU/2016/1860"⟩, ⟨1047, "DU/2017/59"⟩, ⟨1120, "DU/2025/1661"⟩, ⟨1132, "DU/2018/305"⟩, ⟨1280, "DU/1998/887"⟩, ⟨1281, "DU/1998/887"⟩, ⟨1282, "DU/1999/636"⟩, ⟨1283, "DU/1999/636"⟩, ⟨1349, "DU/1998/887"⟩, ⟨1353, "DU/1998/887"⟩, ⟨1378, "DU/2016/1860"⟩, ⟨1399, "DU/2016/1860"⟩, ⟨1442, "DU/2016/1860"⟩, ⟨1446, "DU/2016/1860"⟩, ⟨1449, "DU/2016/1860"⟩, ⟨1459, "DU/1999/636"⟩, ⟨1953, "DU/1964/296"⟩, ⟨1997, "DU/2007/589"⟩, ⟨2011, "DU/2019/55"⟩, ⟨2018, "DU/2019/55"⟩, ⟨2038, "DU/1964/93"⟩, ⟨2054, "DU/1974/141"⟩, ⟨2064, "DU/1964/93"⟩, ⟨2066, "DU/2022/655"⟩, ⟨2070, "DU/1998/887"⟩, ⟨2072, "DU/1964/93"⟩, ⟨2079, "DU/2018/646"⟩, ⟨2081, "DU/1998/887"⟩, ⟨2084, "DU/1998/887"⟩, ⟨2084, "DU/2018/646"⟩, ⟨2085, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1974_141
