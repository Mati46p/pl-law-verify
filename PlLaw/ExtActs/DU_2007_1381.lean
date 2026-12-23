import PlLaw.Ext

/-! DU/2007/1381: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1381
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1671" => .uchylony
  | "DU/2004/2087" => .uchylony
  | "DU/2004/879" => .obowiazujacy
  | "DU/2005/1497" => .obowiazujacy
  | "DU/2007/115" => .uchylony
  | "DU/2007/1238" => .obowiazujacy
  | "DU/2007/136" => .obowiazujacy
  | "DU/2007/661" => .obowiazujacy
  | "DU/2007/874" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2007/1238"⟩, ⟨0, "DU/2001/1371"⟩, ⟨18, "DU/2007/136"⟩, ⟨18, "DU/1985/60"⟩, ⟨21, "DU/2002/1360"⟩, ⟨38, "DU/2004/879"⟩, ⟨38, "DU/2005/1497"⟩, ⟨38, "DU/2007/661"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2007/874"⟩, ⟨18, "DU/2007/115"⟩, ⟨21, "DU/2004/2087"⟩, ⟨29, "DU/2002/1671"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1381
