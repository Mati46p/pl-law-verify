import PlLaw.Ext

/-! DU/1997/734: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_734
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1993/600" => .uchylony
  | "DU/1994/344" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1995/601" => .obowiazujacy
  | "DU/1995/794" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/704" => .obowiazujacy
  | "DU/1996/74" => .uchylony
  | "DU/1996/774" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1992/428"⟩, ⟨0, "DU/1995/601"⟩, ⟨0, "DU/1996/262"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1997/255"⟩, ⟨0, "DU/1997/679"⟩, ⟨47, "DU/1996/261"⟩, ⟨47, "DU/1996/496"⟩, ⟨47, "DU/1996/622"⟩, ⟨47, "DU/1997/43"⟩, ⟨47, "DU/1997/679"⟩, ⟨47, "DU/1997/686"⟩, ⟨47, "DU/1990/95"⟩, ⟨51, "DU/1995/601"⟩, ⟨51, "DU/1996/704"⟩, ⟨51, "DU/1997/484"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1994/344"⟩, ⟨0, "DU/1997/153"⟩, ⟨47, "DU/1996/74"⟩, ⟨51, "DU/1993/600"⟩, ⟨51, "DU/1994/509"⟩, ⟨51, "DU/1995/794"⟩, ⟨51, "DU/1996/774"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_734
