import PlLaw.Ext

/-! DU/2014/773: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_773
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/282" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2012/361" => .uchylony
  | "DU/2012/461" => .uchylony
  | "DU/2013/1211" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨110, "DU/1991/350"⟩, ⟨111, "DU/1998/1117"⟩, ⟨114, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/461"⟩, ⟨0, "DU/1967/220"⟩, ⟨99, "DU/2013/1211"⟩, ⟨99, "DU/1974/282"⟩, ⟨110, "DU/2012/361"⟩, ⟨114, "DU/2008/1027"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_773
