import PlLaw.Ext

/-! DU/2006/1381: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1381
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1994/2" => .uchylony
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/65" => .uchylony
  | "DU/2004/76" => .obowiazujacy
  | "DU/2005/1954" => .uchylony
  | "DU/2005/2104" => .uchylony
  | "DU/2005/264" => .uchylony
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/638" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨47, "DU/1966/151"⟩, ⟨51, "DU/2004/76"⟩, ⟨51, "DU/2006/1045"⟩, ⟨52, "DU/2004/386"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/2004/65"⟩, ⟨7, "DU/1991/442"⟩, ⟨47, "DU/2005/1954"⟩, ⟨48, "DU/2005/264"⟩, ⟨48, "DU/1994/2"⟩, ⟨51, "DU/2006/638"⟩, ⟨59, "DU/2005/2104"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1381
