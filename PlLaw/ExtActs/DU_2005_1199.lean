import PlLaw.Ext

/-! DU/2005/1199: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1199
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/926"⟩, ⟨136, "DU/1997/926"⟩, ⟨140, "DU/1998/930"⟩, ⟨141, "DU/1999/930"⟩, ⟨142, "DU/2000/959"⟩, ⟨151, "DU/2003/2255"⟩, ⟨154, "DU/2004/535"⟩, ⟨181, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨136, "DU/1997/754"⟩, ⟨159, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1199
