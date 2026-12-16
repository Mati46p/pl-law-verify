import PlLaw.Ext

/-! DU/2001/1366: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1366
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/713" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/713"⟩, ⟨0, "DU/1997/72"⟩, ⟨0, "DU/1997/554"⟩, ⟨0, "DU/1997/715"⟩, ⟨0, "DU/1997/884"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1999/401"⟩, ⟨0, "DU/2000/1268"⟩, ⟨0, "DU/2001/875"⟩, ⟨0, "DU/2001/1189"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/369"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1366
