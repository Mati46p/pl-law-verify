import PlLaw.Ext

/-! DU/2005/64: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_64
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/2" => .uchylony
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2004/1551" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/572" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2003/2273"⟩, ⟨3, "DU/2004/386"⟩, ⟨3, "DU/2004/1551"⟩, ⟨3, "DU/2004/1709"⟩, ⟨4, "DU/2003/2221"⟩, ⟨4, "DU/2004/386"⟩, ⟨4, "DU/2004/959"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1994/2"⟩, ⟨5, "DU/2004/572"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_64
