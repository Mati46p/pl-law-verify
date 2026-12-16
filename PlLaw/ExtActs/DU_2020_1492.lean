import PlLaw.Ext

/-! DU/2020/1492: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1492
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2070" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1966/151"⟩, ⟨3, "DU/1982/230"⟩, ⟨10, "DU/1991/350"⟩, ⟨11, "DU/1992/86"⟩, ⟨12, "DU/2004/2135"⟩, ⟨16, "DU/2015/1916"⟩, ⟨18, "DU/2009/1540"⟩, ⟨21, "DU/2015/1916"⟩, ⟨25, "DU/2019/2019"⟩, ⟨26, "DU/2019/2070"⟩, ⟨35, "DU/1966/151"⟩, ⟨35, "DU/1992/86"⟩, ⟨35, "DU/2015/1916"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1492
