import PlLaw.Ext

/-! DU/2025/1847: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1847
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2022/1557" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/414"⟩, ⟨38, "DU/2015/478"⟩, ⟨46, "DU/2015/478"⟩, ⟨60, "DU/2024/1907"⟩, ⟨91, "DU/2003/717"⟩, ⟨91, "DU/1994/414"⟩, ⟨92, "DU/2006/1635"⟩, ⟨95, "DU/1994/414"⟩, ⟨96, "DU/1994/414"⟩, ⟨97, "DU/1994/414"⟩, ⟨98, "DU/1994/414"⟩, ⟨99, "DU/1994/414"⟩, ⟨100, "DU/1994/414"⟩, ⟨101, "DU/1994/414"⟩, ⟨102, "DU/1994/414"⟩, ⟨103, "DU/1994/414"⟩, ⟨106, "DU/1994/414"⟩, ⟨107, "DU/1994/414"⟩, ⟨108, "DU/1994/414"⟩, ⟨109, "DU/1994/414"⟩, ⟨110, "DU/1994/414"⟩, ⟨111, "DU/1994/414"⟩, ⟨112, "DU/1994/414"⟩, ⟨113, "DU/1994/414"⟩, ⟨114, "DU/1994/414"⟩, ⟨116, "DU/2008/1459"⟩, ⟨117, "DU/2011/1385"⟩, ⟨117, "DU/1994/414"⟩, ⟨118, "DU/2022/1557"⟩, ⟨136, "DU/2003/717"⟩, ⟨136, "DU/2011/1385"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1847
