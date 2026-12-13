import PlLaw.Ext

/-! DU/1997/255: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_255
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/428" => .obowiazujacy
  | "DU/1994/473" => .obowiazujacy
  | "DU/1995/601" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/2"⟩, ⟨0, "DU/1994/369"⟩, ⟨0, "DU/1994/473"⟩, ⟨14, "DU/1967/110"⟩, ⟨14, "DU/1982/215"⟩, ⟨14, "DU/1991/93"⟩, ⟨14, "DU/1994/362"⟩, ⟨14, "DU/1996/146"⟩, ⟨14, "DU/1996/189"⟩, ⟨15, "DU/1992/428"⟩, ⟨15, "DU/1994/344"⟩, ⟨15, "DU/1995/601"⟩, ⟨15, "DU/1996/262"⟩, ⟨15, "DU/1996/496"⟩, ⟨15, "DU/1997/153"⟩, ⟨16, "DU/1997/128"⟩, ⟨16, "DU/1997/153"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_255
