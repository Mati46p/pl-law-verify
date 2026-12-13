import PlLaw.Ext

/-! DU/2016/2188: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2188
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/2294" => .uchylony
  | "DU/2016/1822" => .uchylony
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2138" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2004/1546"⟩, ⟨7, "DU/2004/1546"⟩, ⟨23, "DU/2016/1823"⟩, ⟨23, "DU/2016/1860"⟩, ⟨23, "DU/2016/1948"⟩, ⟨23, "DU/2016/2138"⟩, ⟨23, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨23, "DU/2016/1822"⟩, ⟨43, "DU/2004/2294"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2188
