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
def okRefs : List ExtRef := [⟨1, "DU/2001/627"⟩, ⟨36, "DU/1997/926"⟩, ⟨109, "DU/1995/78"⟩, ⟨150, "DU/1996/622"⟩, ⟨210, "DU/1991/335"⟩, ⟨266, "DU/1994/414"⟩, ⟨276, "DU/1994/627"⟩, ⟨281, "DU/1995/78"⟩, ⟨289, "DU/1995/433"⟩, ⟨290, "DU/1996/622"⟩, ⟨316, "DU/1997/628"⟩, ⟨322, "DU/2000/959"⟩, ⟨328, "DU/2001/18"⟩, ⟨331, "DU/2001/43"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2001/628"⟩, ⟨4, "DU/1980/6"⟩, ⟨5, "DU/1997/592"⟩, ⟨6, "DU/2000/1157"⟩, ⟨100, "DU/1974/230"⟩, ⟨110, "DU/1991/492"⟩, ⟨164, "DU/1974/230"⟩, ⟨238, "DU/1991/492"⟩, ⟨270, "DU/1994/415"⟩, ⟨317, "DU/2000/550"⟩, ⟨323, "DU/2000/960"⟩, ⟨337, "DU/2001/84"⟩, ⟨338, "DU/2001/537"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1085
