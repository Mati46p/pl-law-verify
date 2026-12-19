import PlLaw.Ext

/-! DU/2026/605: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_605
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/49" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/747"⟩, ⟨10, "DU/2006/1225"⟩, ⟨12, "DU/2011/981"⟩, ⟨13, "DU/2005/1399"⟩, ⟨14, "DU/2011/981"⟩, ⟨58, "DU/1985/49"⟩, ⟨66, "DU/1994/414"⟩, ⟨66, "DU/2014/1200"⟩, ⟨66, "DU/2001/747"⟩, ⟨67, "DU/2001/627"⟩, ⟨68, "DU/2001/747"⟩, ⟨73, "DU/2017/1566"⟩, ⟨80, "DU/2001/747"⟩, ⟨150, "DU/1985/49"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_605
