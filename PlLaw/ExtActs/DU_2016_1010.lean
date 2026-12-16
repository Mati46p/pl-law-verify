import PlLaw.Ext

/-! DU/2016/1010: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1010
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2009/458" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2016/35" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/425"⟩, ⟨189, "DU/1982/19"⟩, ⟨192, "DU/1991/350"⟩, ⟨196, "DU/2011/814"⟩, ⟨208, "DU/2016/64"⟩, ⟨209, "DU/2016/35"⟩, ⟨243, "DU/2009/458"⟩, ⟨275, "DU/1982/19"⟩, ⟨275, "DU/2016/64"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨195, "DU/2005/1365"⟩, ⟨263, "DU/1982/228"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1010
