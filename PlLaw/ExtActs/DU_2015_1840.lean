import PlLaw.Ext

/-! DU/2015/1840: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1840
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/627" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/1232" => .uchylony
  | "DU/2014/1789" => .uchylony
  | "DU/2015/277" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2015/277"⟩, ⟨7, "DU/2007/493"⟩, ⟨10, "DU/2001/627"⟩, ⟨21, "DU/2011/981"⟩, ⟨26, "DU/2011/981"⟩, ⟨45, "DU/2011/981"⟩, ⟨47, "DU/2001/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/2014/1789"⟩, ⟨10, "DU/2013/1232"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1840
