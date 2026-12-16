import PlLaw.Ext

/-! DU/2023/553: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_553
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/961"⟩, ⟨31, "DU/1994/414"⟩, ⟨31, "DU/2003/717"⟩, ⟨32, "DU/2000/1321"⟩, ⟨33, "DU/2003/717"⟩, ⟨41, "DU/2008/1227"⟩, ⟨45, "DU/2016/961"⟩, ⟨46, "DU/2016/961"⟩, ⟨56, "DU/2003/717"⟩, ⟨56, "DU/2015/1265"⟩, ⟨82, "DU/1994/414"⟩, ⟨83, "DU/1994/414"⟩, ⟨84, "DU/1994/414"⟩, ⟨116, "DU/1994/414"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨46, "DU/2018/1496"⟩, ⟨116, "DU/2018/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_553
