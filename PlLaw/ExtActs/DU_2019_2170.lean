import PlLaw.Ext

/-! DU/2019/2170: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_2170
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/91" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/308" => .uchylony
  | "DU/2017/1566" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/1566"⟩, ⟨73, "DU/1994/414"⟩, ⟨173, "DU/1994/414"⟩, ⟨176, "DU/2009/1240"⟩, ⟨236, "DU/1994/414"⟩, ⟨246, "DU/1997/943"⟩, ⟨249, "DU/2001/43"⟩, ⟨256, "DU/2007/1033"⟩, ⟨261, "DU/2008/1227"⟩, ⟨262, "DU/1985/91"⟩, ⟨270, "DU/2003/717"⟩, ⟨340, "DU/1994/414"⟩, ⟨340, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨30, "DU/2015/308"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_2170
