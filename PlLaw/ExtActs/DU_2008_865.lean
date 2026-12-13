import PlLaw.Ext

/-! DU/2008/865: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_865
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/78" => .obowiazujacy
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2004/1266" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/1947" => .uchylony
  | "DU/2005/2019" => .uchylony
  | "DU/2007/251" => .uchylony
  | "DU/2007/276" => .uchylony
  | "DU/2007/287" => .uchylony
  | "DU/2007/493" => .obowiazujacy
  | "DU/2007/587" => .obowiazujacy
  | "DU/2007/859" => .obowiazujacy
  | "DU/2007/921" => .uchylony
  | "DU/2008/150" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2007/587"⟩, ⟨9, "DU/2008/583"⟩, ⟨9, "DU/2001/18"⟩, ⟨23, "DU/2008/708"⟩, ⟨23, "DU/2001/627"⟩, ⟨33, "DU/1960/168"⟩, ⟨37, "DU/2001/627"⟩, ⟨38, "DU/2001/627"⟩, ⟨39, "DU/2001/627"⟩, ⟨40, "DU/2001/627"⟩, ⟨46, "DU/2001/627"⟩, ⟨167, "DU/2001/627"⟩, ⟨192, "DU/2001/627"⟩, ⟨217, "DU/1995/78"⟩, ⟨218, "DU/2001/627"⟩, ⟨220, "DU/2004/880"⟩, ⟨221, "DU/2005/1399"⟩, ⟨225, "DU/2001/627"⟩, ⟨311, "DU/2001/627"⟩, ⟨313, "DU/2001/627"⟩, ⟨323, "DU/2001/627"⟩, ⟨324, "DU/2001/627"⟩, ⟨359, "DU/1960/168"⟩, ⟨393, "DU/2007/493"⟩, ⟨393, "DU/2007/587"⟩, ⟨393, "DU/2007/859"⟩, ⟨393, "DU/1991/335"⟩, ⟨397, "DU/2008/708"⟩, ⟨397, "DU/2001/627"⟩, ⟨398, "DU/2007/587"⟩, ⟨399, "DU/2007/493"⟩, ⟨423, "DU/2001/627"⟩, ⟨428, "DU/2001/1085"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/2005/1947"⟩, ⟨7, "DU/1994/96"⟩, ⟨8, "DU/2007/251"⟩, ⟨8, "DU/2001/628"⟩, ⟨9, "DU/2007/276"⟩, ⟨14, "DU/1994/96"⟩, ⟨15, "DU/1994/96"⟩, ⟨22, "DU/1994/96"⟩, ⟨23, "DU/2008/150"⟩, ⟨146, "DU/2001/628"⟩, ⟨159, "DU/2001/628"⟩, ⟨188, "DU/2001/628"⟩, ⟨201, "DU/2001/628"⟩, ⟨207, "DU/2001/628"⟩, ⟨217, "DU/2004/1266"⟩, ⟨219, "DU/2005/2019"⟩, ⟨219, "DU/2001/1229"⟩, ⟨221, "DU/2007/921"⟩, ⟨342, "DU/1994/96"⟩, ⟨343, "DU/2001/628"⟩, ⟨343, "DU/1994/96"⟩, ⟨344, "DU/1994/96"⟩, ⟨345, "DU/1994/96"⟩, ⟨393, "DU/2007/287"⟩, ⟨394, "DU/2005/1947"⟩, ⟨394, "DU/1994/96"⟩, ⟨397, "DU/2008/150"⟩, ⟨398, "DU/2007/251"⟩, ⟨398, "DU/2001/628"⟩, ⟨404, "DU/2001/628"⟩, ⟨414, "DU/2001/628"⟩, ⟨427, "DU/2001/628"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_865
