import PlLaw.Ext

/-! DU/2010/996: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_996
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1999/690" => .obowiazujacy
  | "DU/2000/654" => .uchylony
  | "DU/2000/959" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2001/907" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2009/545" => .obowiazujacy
  | "DU/2010/307" => .uchylony
  | "DU/2010/352" => .obowiazujacy
  | "DU/2010/473" => .obowiazujacy
  | "DU/2010/649" => .uchylony
  | "DU/2010/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/906"⟩, ⟨14, "DU/2010/352"⟩, ⟨14, "DU/2010/473"⟩, ⟨14, "DU/2010/655"⟩, ⟨14, "DU/1991/350"⟩, ⟨15, "DU/1992/86"⟩, ⟨16, "DU/1999/690"⟩, ⟨16, "DU/2001/907"⟩, ⟨16, "DU/2009/545"⟩, ⟨17, "DU/2000/959"⟩, ⟨18, "DU/2003/717"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨14, "DU/2010/307"⟩, ⟨15, "DU/2000/654"⟩, ⟨17, "DU/2010/649"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_996
