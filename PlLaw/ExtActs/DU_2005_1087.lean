import PlLaw.Ext

/-! DU/2005/1087: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1087
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/750" => .uchylony
  | "DU/2000/1086" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/747" => .obowiazujacy
  | "DU/2002/84" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1492" => .obowiazujacy
  | "DU/2004/2603" => .uchylony
  | "DU/2004/2782" => .obowiazujacy
  | "DU/2004/41" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/954" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨258, "DU/1985/91"⟩, ⟨267, "DU/1989/163"⟩, ⟨268, "DU/1991/31"⟩, ⟨271, "DU/2004/2782"⟩, ⟨271, "DU/1997/741"⟩, ⟨272, "DU/2001/627"⟩, ⟨285, "DU/2001/747"⟩, ⟨290, "DU/2003/717"⟩, ⟨290, "DU/2004/41"⟩, ⟨290, "DU/2004/1492"⟩, ⟨290, "DU/2005/954"⟩, ⟨293, "DU/2004/880"⟩, ⟨293, "DU/2005/954"⟩, ⟨299, "DU/1964/93"⟩, ⟨310, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/1229"⟩, ⟨258, "DU/1999/750"⟩, ⟨267, "DU/2000/1086"⟩, ⟨268, "DU/2002/84"⟩, ⟨271, "DU/2004/2603"⟩, ⟨281, "DU/2001/628"⟩, ⟨310, "DU/1998/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1087
