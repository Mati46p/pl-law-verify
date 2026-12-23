import PlLaw.Ext

/-! DU/2007/1208: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1208
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2001/889" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1298" => .uchylony
  | "DU/2006/448" => .uchylony
  | "DU/2006/970" => .obowiazujacy
  | "DU/2007/206" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/970"⟩, ⟨25, "DU/1992/86"⟩, ⟨30, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2005/1298"⟩, ⟨0, "DU/2006/448"⟩, ⟨0, "DU/2007/206"⟩, ⟨25, "DU/2000/654"⟩, ⟨26, "DU/2001/889"⟩, ⟨26, "DU/1996/113"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1208
