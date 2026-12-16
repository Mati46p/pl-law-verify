import PlLaw.Ext

/-! DU/2006/710: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_710
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2006/711" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2024/1871" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨51, "DU/2006/709"⟩, ⟨52, "DU/2011/1203"⟩, ⟨114, "DU/1974/141"⟩, ⟨119, "DU/1974/141"⟩, ⟨120, "DU/2006/709"⟩, ⟨351, "DU/1998/887"⟩, ⟨352, "DU/2021/2333"⟩, ⟨354, "DU/1998/1118"⟩, ⟨360, "DU/1974/141"⟩, ⟨508, "DU/2021/2333"⟩, ⟨515, "DU/2021/2333"⟩, ⟨516, "DU/2021/2333"⟩, ⟨517, "DU/2021/2333"⟩, ⟨518, "DU/2021/2333"⟩, ⟨519, "DU/2021/2333"⟩, ⟨520, "DU/2021/2333"⟩, ⟨525, "DU/2021/2333"⟩, ⟨526, "DU/2021/2333"⟩, ⟨532, "DU/2021/2333"⟩, ⟨540, "DU/1994/214"⟩, ⟨649, "DU/1974/141"⟩, ⟨650, "DU/1974/141"⟩, ⟨652, "DU/1974/141"⟩, ⟨653, "DU/1974/141"⟩, ⟨654, "DU/1974/141"⟩, ⟨656, "DU/1974/141"⟩, ⟨657, "DU/1974/141"⟩, ⟨658, "DU/1974/141"⟩, ⟨665, "DU/1999/636"⟩, ⟨670, "DU/2011/235"⟩, ⟨694, "DU/1999/636"⟩, ⟨696, "DU/1999/636"⟩, ⟨701, "DU/1999/636"⟩, ⟨754, "DU/2021/2333"⟩, ⟨824, "DU/2001/1148"⟩, ⟨874, "DU/1997/555"⟩, ⟨1010, "DU/1997/555"⟩, ⟨1033, "DU/1997/555"⟩, ⟨1055, "DU/1997/553"⟩, ⟨1056, "DU/2006/711"⟩, ⟨1057, "DU/2024/1871"⟩, ⟨1059, "DU/2006/711"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_710
