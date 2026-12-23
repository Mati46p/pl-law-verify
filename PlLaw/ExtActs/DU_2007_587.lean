import PlLaw.Ext

/-! DU/2007/587: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_587
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/335" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2005/1462" => .obowiazujacy
  | "DU/2005/2019" => .uchylony
  | "DU/2005/2104" => .uchylony
  | "DU/2005/954" => .obowiazujacy
  | "DU/2006/1118" => .uchylony
  | "DU/2006/1217" => .uchylony
  | "DU/2006/360" => .obowiazujacy
  | "DU/2006/902" => .uchylony
  | "DU/2007/251" => .uchylony
  | "DU/2007/287" => .uchylony
  | "DU/2007/493" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/627"⟩, ⟨156, "DU/2007/493"⟩, ⟨156, "DU/1991/335"⟩, ⟨159, "DU/1994/414"⟩, ⟨165, "DU/2005/954"⟩, ⟨165, "DU/2006/360"⟩, ⟨172, "DU/2005/1462"⟩, ⟨175, "DU/1994/414"⟩, ⟨175, "DU/2001/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/902"⟩, ⟨156, "DU/2007/287"⟩, ⟨159, "DU/2006/1118"⟩, ⟨159, "DU/2006/1217"⟩, ⟨163, "DU/2007/251"⟩, ⟨163, "DU/2001/628"⟩, ⟨164, "DU/2005/2019"⟩, ⟨164, "DU/2001/1229"⟩, ⟨168, "DU/2005/2104"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_587
