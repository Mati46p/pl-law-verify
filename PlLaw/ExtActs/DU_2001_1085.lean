import PlLaw.Ext

/-! DU/2001/1085: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1085
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/230" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/492" => .uchylony
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/592" => .uchylony
  | "DU/1997/628" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1157" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/959" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/537" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/84" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2001/627"⟩, ⟨35, "DU/1997/926"⟩, ⟨99, "DU/1995/78"⟩, ⟨133, "DU/1996/622"⟩, ⟨192, "DU/1991/335"⟩, ⟨339, "DU/1994/414"⟩, ⟨349, "DU/1994/627"⟩, ⟨354, "DU/1995/78"⟩, ⟨362, "DU/1995/433"⟩, ⟨363, "DU/1996/622"⟩, ⟨393, "DU/1997/628"⟩, ⟨399, "DU/2000/959"⟩, ⟨411, "DU/2001/18"⟩, ⟨414, "DU/2001/43"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2001/628"⟩, ⟨3, "DU/1980/6"⟩, ⟨4, "DU/1997/592"⟩, ⟨5, "DU/2000/1157"⟩, ⟨90, "DU/1974/230"⟩, ⟨100, "DU/1991/492"⟩, ⟨146, "DU/1974/230"⟩, ⟨225, "DU/1991/492"⟩, ⟨343, "DU/1994/415"⟩, ⟨394, "DU/2000/550"⟩, ⟨400, "DU/2000/960"⟩, ⟨420, "DU/2001/84"⟩, ⟨421, "DU/2001/537"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1085
