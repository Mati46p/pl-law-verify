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
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/747" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨47, "DU/1997/741"⟩, ⟨64, "DU/1964/93"⟩, ⟨127, "DU/2004/1206"⟩, ⟨297, "DU/1997/926"⟩, ⟨322, "DU/1985/91"⟩, ⟨331, "DU/1989/163"⟩, ⟨332, "DU/1991/31"⟩, ⟨335, "DU/1997/741"⟩, ⟨336, "DU/2001/627"⟩, ⟨351, "DU/2001/747"⟩, ⟨356, "DU/2003/717"⟩, ⟨359, "DU/2004/880"⟩, ⟨365, "DU/1964/93"⟩, ⟨376, "DU/1974/141"⟩, ⟨384, "DU/1985/91"⟩, ⟨384, "DU/2003/717"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/1229"⟩, ⟨347, "DU/2001/628"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1087
