import PlLaw.Ext

/-! DU/2003/1956: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1956
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1993/646" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2001/1509" => .obowiazujacy
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2003/391" => .uchylony
  | "DU/2003/874" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨164, "DU/2000/1104"⟩, ⟨167, "DU/2001/1509"⟩, ⟨170, "DU/2002/1287"⟩, ⟨181, "DU/2003/874"⟩, ⟨211, "DU/1993/646"⟩, ⟨212, "DU/1996/638"⟩, ⟨213, "DU/2000/1104"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨108, "DU/2003/1151"⟩, ⟨180, "DU/2003/391"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1956
