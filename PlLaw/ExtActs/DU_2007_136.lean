import PlLaw.Ext

/-! DU/2007/136: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_136
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/792" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1985/60"⟩, ⟨16, "DU/2000/1037"⟩, ⟨17, "DU/2000/1037"⟩, ⟨21, "DU/1985/60"⟩, ⟨22, "DU/1985/60"⟩, ⟨23, "DU/1985/60"⟩, ⟨28, "DU/1994/627"⟩, ⟨36, "DU/1994/627"⟩, ⟨37, "DU/1995/792"⟩, ⟨39, "DU/2019/2019"⟩, ⟨40, "DU/2016/1920"⟩, ⟨40, "DU/2009/100"⟩, ⟨41, "DU/1985/60"⟩, ⟨77, "DU/1994/627"⟩, ⟨83, "DU/1997/484"⟩, ⟨91, "DU/2019/2019"⟩, ⟨106, "DU/1994/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_136
