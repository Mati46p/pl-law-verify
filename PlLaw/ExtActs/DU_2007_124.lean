import PlLaw.Ext

/-! DU/2007/124: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_124
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/348" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2004/2087" => .uchylony
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1832" => .obowiazujacy
  | "DU/2006/625" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/902" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/708"⟩, ⟨0, "DU/2006/1123"⟩, ⟨0, "DU/1997/348"⟩, ⟨39, "DU/2006/1199"⟩, ⟨39, "DU/2006/1832"⟩, ⟨39, "DU/2001/627"⟩, ⟨40, "DU/2002/1360"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/625"⟩, ⟨0, "DU/2006/1217"⟩, ⟨39, "DU/2006/902"⟩, ⟨39, "DU/2006/1217"⟩, ⟨40, "DU/2004/2087"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_124
