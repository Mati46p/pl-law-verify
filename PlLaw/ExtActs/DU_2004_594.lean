import PlLaw.Ext

/-! DU/2004/594: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_594
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/442" => .uchylony
  | "DU/1997/754" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2002/447" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2003/2216" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/65" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨199, "DU/1997/939"⟩, ⟨200, "DU/2000/1099"⟩, ⟨201, "DU/2000/1315"⟩, ⟨215, "DU/2001/1351"⟩, ⟨215, "DU/2003/535"⟩, ⟨215, "DU/2003/2216"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2002/447"⟩, ⟨0, "DU/1997/754"⟩, ⟨198, "DU/2004/65"⟩, ⟨198, "DU/1991/442"⟩, ⟨199, "DU/2002/665"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_594
