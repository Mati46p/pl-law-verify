import PlLaw.Ext

/-! DU/2022/1261: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1261
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/865" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2021/1376" => .uchylony
  | "DU/2021/1595" => .obowiazujacy
  | "DU/2021/1836" => .uchylony
  | "DU/2021/1972" => .uchylony
  | "DU/2022/1029" => .uchylony
  | "DU/2022/1072" => .uchylony
  | "DU/2022/1260" => .obowiazujacy
  | "DU/2022/32" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/700"⟩, ⟨1, "DU/2021/1595"⟩, ⟨1, "DU/2022/32"⟩, ⟨1, "DU/2022/655"⟩, ⟨1, "DU/1985/60"⟩, ⟨9, "DU/2008/865"⟩, ⟨10, "DU/2022/1260"⟩, ⟨10, "DU/2008/1227"⟩, ⟨11, "DU/2011/981"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1836"⟩, ⟨1, "DU/2021/1376"⟩, ⟨9, "DU/2021/1972"⟩, ⟨10, "DU/2022/1029"⟩, ⟨11, "DU/2022/1072"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1261
