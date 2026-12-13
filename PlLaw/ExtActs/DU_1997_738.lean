import PlLaw.Ext

/-! DU/1997/738: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_738
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/504" => .uchylony
  | "DU/1993/584" => .uchylony
  | "DU/1995/564" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/675" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1997/554"⟩, ⟨69, "DU/1996/496"⟩, ⟨69, "DU/1997/272"⟩, ⟨69, "DU/1997/554"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/1993/584"⟩, ⟨69, "DU/1995/564"⟩, ⟨69, "DU/1997/675"⟩, ⟨69, "DU/1990/504"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_738
