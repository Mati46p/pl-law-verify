import PlLaw.Ext

/-! DU/2000/703: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_703
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/775" => .obowiazujacy
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/933" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/270" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/383" => .obowiazujacy
  | "DU/2000/654" => .uchylony
  | "DU/2000/700" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1991/350"⟩, ⟨6, "DU/2000/700"⟩, ⟨6, "DU/1992/86"⟩, ⟨7, "DU/1994/591"⟩, ⟨7, "DU/1997/183"⟩, ⟨7, "DU/1997/272"⟩, ⟨7, "DU/1997/554"⟩, ⟨7, "DU/1997/939"⟩, ⟨7, "DU/1998/382"⟩, ⟨7, "DU/1998/668"⟩, ⟨7, "DU/1998/669"⟩, ⟨7, "DU/1999/75"⟩, ⟨7, "DU/1999/931"⟩, ⟨8, "DU/1996/561"⟩, ⟨8, "DU/1996/775"⟩, ⟨8, "DU/1997/184"⟩, ⟨8, "DU/1997/603"⟩, ⟨8, "DU/1997/673"⟩, ⟨8, "DU/1997/770"⟩, ⟨8, "DU/1997/926"⟩, ⟨8, "DU/1998/668"⟩, ⟨8, "DU/1999/400"⟩, ⟨8, "DU/2000/180"⟩, ⟨8, "DU/2000/306"⟩, ⟨8, "DU/2000/383"⟩, ⟨11, "DU/1998/669"⟩, ⟨11, "DU/1998/715"⟩, ⟨11, "DU/2000/702"⟩, ⟨12, "DU/1999/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/945"⟩, ⟨1, "DU/2000/176"⟩, ⟨1, "DU/2000/270"⟩, ⟨6, "DU/2000/654"⟩, ⟨7, "DU/1997/754"⟩, ⟨7, "DU/1997/933"⟩, ⟨7, "DU/1997/945"⟩, ⟨7, "DU/1998/1014"⟩, ⟨8, "DU/1997/945"⟩, ⟨8, "DU/1999/1178"⟩, ⟨11, "DU/1997/754"⟩, ⟨11, "DU/1997/945"⟩, ⟨11, "DU/2000/270"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_703
