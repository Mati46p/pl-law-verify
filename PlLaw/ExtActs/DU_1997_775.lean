import PlLaw.Ext

/-! DU/1997/775: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_775
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/18" => .uchylony
  | "DU/1993/344" => .uchylony
  | "DU/1994/344" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/685" => .uchylony
  | "DU/1995/390" => .uchylony
  | "DU/1995/601" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/621" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1996/74" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/734" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/261"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1996/622"⟩, ⟨0, "DU/1997/43"⟩, ⟨0, "DU/1997/679"⟩, ⟨0, "DU/1997/686"⟩, ⟨0, "DU/1997/734"⟩, ⟨0, "DU/1990/95"⟩, ⟨1, "DU/1994/591"⟩, ⟨1, "DU/1995/601"⟩, ⟨1, "DU/1995/640"⟩, ⟨1, "DU/1996/496"⟩, ⟨1, "DU/1996/621"⟩, ⟨1, "DU/1997/348"⟩, ⟨1, "DU/1997/484"⟩, ⟨1, "DU/1997/770"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1996/74"⟩, ⟨1, "DU/1993/344"⟩, ⟨1, "DU/1994/344"⟩, ⟨1, "DU/1994/685"⟩, ⟨1, "DU/1995/390"⟩, ⟨1, "DU/1996/402"⟩, ⟨1, "DU/1996/647"⟩, ⟨1, "DU/1991/18"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_775
