import PlLaw.Ext

/-! DU/2012/769: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_769
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/462" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/2013/1650"⟩, ⟨26, "DU/2013/1650"⟩, ⟨36, "DU/1997/553"⟩, ⟨43, "DU/2009/1240"⟩, ⟨48, "DU/2025/621"⟩, ⟨50, "DU/2001/1148"⟩, ⟨61, "DU/1990/462"⟩, ⟨65, "DU/2025/621"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨62, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_769
