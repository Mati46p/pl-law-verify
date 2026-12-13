import PlLaw.Ext

/-! DU/2010/992: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_992
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/2000/654" => .uchylony
  | "DU/2001/906" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2007/1095" => .uchylony
  | "DU/2010/307" => .uchylony
  | "DU/2010/352" => .obowiazujacy
  | "DU/2010/473" => .obowiazujacy
  | "DU/2010/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2001/906"⟩, ⟨111, "DU/1992/86"⟩, ⟨112, "DU/2010/352"⟩, ⟨112, "DU/2010/473"⟩, ⟨112, "DU/2010/655"⟩, ⟨112, "DU/1991/350"⟩, ⟨112, "DU/1992/86"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2007/1095"⟩, ⟨2, "DU/2004/1807"⟩, ⟨111, "DU/2000/654"⟩, ⟨112, "DU/2010/307"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_992
