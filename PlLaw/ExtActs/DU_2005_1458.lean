import PlLaw.Ext

/-! DU/2005/1458: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1458
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/638" => .uchylony
  | "DU/2001/639" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2004/1263" => .uchylony
  | "DU/2005/202" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨189, "DU/2001/627"⟩, ⟨202, "DU/2002/1360"⟩, ⟨218, "DU/2001/639"⟩, ⟨267, "DU/2005/202"⟩, ⟨278, "DU/2001/627"⟩, ⟨279, "DU/2001/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/628"⟩, ⟨195, "DU/2001/638"⟩, ⟨227, "DU/2001/628"⟩, ⟨228, "DU/2001/628"⟩, ⟨266, "DU/2004/1263"⟩, ⟨266, "DU/2001/628"⟩, ⟨267, "DU/2001/628"⟩, ⟨278, "DU/2001/628"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1458
