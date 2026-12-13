import PlLaw.Ext

/-! DU/1985/49: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1985_49
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1954/160" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1970/245" => .uchylony
  | "DU/1971/115" => .obowiazujacy
  | "DU/1975/91" => .uchylony
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/289" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨120, "DU/1966/151"⟩, ⟨120, "DU/1982/210"⟩, ⟨130, "DU/1960/168"⟩, ⟨147, "DU/1960/168"⟩, ⟨151, "DU/1971/115"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨120, "DU/1975/91"⟩, ⟨120, "DU/1982/289"⟩, ⟨151, "DU/1970/245"⟩, ⟨158, "DU/1954/160"⟩, ⟨158, "DU/1975/91"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1985_49
