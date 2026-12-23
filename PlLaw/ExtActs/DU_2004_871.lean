import PlLaw.Ext

/-! DU/2004/871: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_871
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2005/1538"⟩, ⟨8, "DU/2004/1546"⟩, ⟨9, "DU/1997/939"⟩, ⟨9, "DU/2012/855"⟩, ⟨10, "DU/1997/934"⟩, ⟨11, "DU/2001/1351"⟩, ⟨12, "DU/2011/1175"⟩, ⟨13, "DU/2015/1844"⟩, ⟨20, "DU/2011/715"⟩, ⟨21, "DU/2011/715"⟩, ⟨24, "DU/2005/1538"⟩, ⟨25, "DU/1997/939"⟩, ⟨57, "DU/1964/93"⟩, ⟨75, "DU/2004/1546"⟩, ⟨81, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_871
