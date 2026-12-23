import PlLaw.Ext

/-! DU/2003/1956: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1956
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/19" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2001/1509" => .obowiazujacy
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2003/391" => .uchylony
  | "DU/2003/874" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨98, "DU/2000/1104"⟩, ⟨100, "DU/2001/1509"⟩, ⟨103, "DU/2002/1287"⟩, ⟨112, "DU/2003/874"⟩, ⟨148, "DU/1993/646"⟩, ⟨149, "DU/1996/638"⟩, ⟨150, "DU/2000/1104"⟩, ⟨151, "DU/2001/1509"⟩, ⟨152, "DU/1994/600"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨111, "DU/2003/391"⟩, ⟨133, "DU/1990/19"⟩, ⟨143, "DU/1997/754"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1956
