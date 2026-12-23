import PlLaw.Ext

/-! DU/2025/1840: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1840
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2024/123" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1202"⟩, ⟨1, "DU/2000/306"⟩, ⟨3, "DU/1982/19"⟩, ⟨4, "DU/1982/19"⟩, ⟨5, "DU/2009/1240"⟩, ⟨7, "DU/2009/1240"⟩, ⟨9, "DU/2016/2259"⟩, ⟨11, "DU/2009/1240"⟩, ⟨23, "DU/2009/1240"⟩, ⟨25, "DU/2009/1240"⟩, ⟨27, "DU/2018/1668"⟩, ⟨29, "DU/2009/1240"⟩, ⟨30, "DU/2024/123"⟩, ⟨32, "DU/1991/24"⟩, ⟨33, "DU/2009/1240"⟩, ⟨35, "DU/1991/24"⟩, ⟨35, "DU/2009/1240"⟩, ⟨36, "DU/1996/561"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1840
