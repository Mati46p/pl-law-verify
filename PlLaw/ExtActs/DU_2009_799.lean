import PlLaw.Ext

/-! DU/2009/799: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_799
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/471" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/897" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨55, "DU/2006/1199"⟩, ⟨108, "DU/2004/535"⟩, ⟨149, "DU/2001/471"⟩, ⟨158, "DU/2004/897"⟩, ⟨159, "DU/1960/168"⟩, ⟨173, "DU/2005/565"⟩, ⟨176, "DU/1997/926"⟩, ⟨217, "DU/2015/222"⟩, ⟨247, "DU/1997/926"⟩, ⟨324, "DU/1997/769"⟩, ⟨329, "DU/2006/1225"⟩, ⟨334, "DU/2008/1570"⟩, ⟨348, "DU/2025/289"⟩, ⟨363, "DU/2004/897"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_799
