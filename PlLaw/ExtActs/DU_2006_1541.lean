import PlLaw.Ext

/-! DU/2006/1541: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1541
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/2" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2004/1808" => .uchylony
  | "DU/2004/292" => .uchylony
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/897" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/1577" => .uchylony
  | "DU/2005/2081" => .uchylony
  | "DU/2005/264" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1225" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/386"⟩, ⟨24, "DU/2006/1225"⟩, ⟨24, "DU/2001/44"⟩, ⟨25, "DU/2004/959"⟩, ⟨25, "DU/2006/1225"⟩, ⟨36, "DU/2006/363"⟩, ⟨36, "DU/2004/897"⟩, ⟨55, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨23, "DU/2005/264"⟩, ⟨23, "DU/1994/2"⟩, ⟨24, "DU/2005/1577"⟩, ⟨24, "DU/2006/1217"⟩, ⟨25, "DU/2004/292"⟩, ⟨25, "DU/2004/1808"⟩, ⟨36, "DU/2005/2081"⟩, ⟨55, "DU/2005/60"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1541
