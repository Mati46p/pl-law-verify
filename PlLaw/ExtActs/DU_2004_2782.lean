import PlLaw.Ext

/-! DU/2004/2782: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_2782
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/31" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/2002/1361" => .uchylony
  | "DU/2002/1683" => .obowiazujacy
  | "DU/2002/447" => .uchylony
  | "DU/2002/84" => .uchylony
  | "DU/2002/967" => .uchylony
  | "DU/2004/2603" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2002/1683"⟩, ⟨0, "DU/2004/1766"⟩, ⟨0, "DU/1997/44"⟩, ⟨13, "DU/1991/31"⟩, ⟨14, "DU/1997/741"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2002/967"⟩, ⟨0, "DU/2002/1361"⟩, ⟨13, "DU/2002/84"⟩, ⟨14, "DU/2004/2603"⟩, ⟨25, "DU/2002/447"⟩, ⟨25, "DU/1997/754"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_2782
