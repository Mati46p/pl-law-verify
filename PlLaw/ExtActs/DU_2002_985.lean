import PlLaw.Ext

/-! DU/2002/985: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_985
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/297" => .uchylony
  | "DU/1984/24" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2005/565"⟩, ⟨33, "DU/2013/628"⟩, ⟨34, "DU/2013/628"⟩, ⟨38, "DU/1990/179"⟩, ⟨39, "DU/2013/628"⟩, ⟨40, "DU/2013/628"⟩, ⟨49, "DU/2013/628"⟩, ⟨50, "DU/2013/628"⟩, ⟨80, "DU/2002/1270"⟩, ⟨100, "DU/1984/24"⟩, ⟨108, "DU/2002/1270"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨161, "DU/1983/297"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_985
