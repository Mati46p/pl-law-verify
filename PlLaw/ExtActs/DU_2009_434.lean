import PlLaw.Ext

/-! DU/2009/434: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_434
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/18" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2007/1186" => .uchylony
  | "DU/2007/474" => .uchylony
  | "DU/2008/1214" => .uchylony
  | "DU/2008/1315" => .obowiazujacy
  | "DU/2008/888" => .obowiazujacy
  | "DU/2009/341" => .obowiazujacy
  | "DU/2009/97" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/535"⟩, ⟨185, "DU/2008/1315"⟩, ⟨186, "DU/2008/888"⟩, ⟨186, "DU/2009/97"⟩, ⟨186, "DU/2009/341"⟩, ⟨186, "DU/1997/769"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨185, "DU/2007/474"⟩, ⟨185, "DU/2008/1214"⟩, ⟨185, "DU/1995/18"⟩, ⟨186, "DU/2007/1186"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_434
