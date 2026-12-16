import PlLaw.Ext

/-! DU/2010/1322: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1322
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/91" => .obowiazujacy
  | "DU/2009/1471" => .uchylony
  | "DU/2010/1228" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2010/1228"⟩, ⟨0, "DU/1985/91"⟩, ⟨38, "DU/1985/91"⟩, ⟨39, "DU/1985/91"⟩, ⟨41, "DU/1985/91"⟩, ⟨44, "DU/1985/91"⟩, ⟨47, "DU/1985/91"⟩, ⟨51, "DU/1985/91"⟩, ⟨52, "DU/1985/91"⟩, ⟨53, "DU/1985/91"⟩, ⟨54, "DU/1985/91"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2009/1471"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1322
