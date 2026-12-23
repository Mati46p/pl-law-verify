import PlLaw.Ext

/-! DU/1995/78: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_78
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/79" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2023/1597" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2023/1597"⟩, ⟨60, "DU/2001/627"⟩, ⟨64, "DU/1964/93"⟩, ⟨65, "DU/1991/350"⟩, ⟨116, "DU/1994/414"⟩, ⟨117, "DU/1994/414"⟩, ⟨144, "DU/1997/741"⟩, ⟨215, "DU/2009/1240"⟩, ⟨231, "DU/2007/493"⟩, ⟨232, "DU/2001/627"⟩, ⟨241, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨303, "DU/1982/79"⟩, ⟨325, "DU/1982/79"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_78
