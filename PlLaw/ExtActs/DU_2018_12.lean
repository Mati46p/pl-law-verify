import PlLaw.Ext

/-! DU/2018/12: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_12
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2007/136" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1985/60"⟩, ⟨7, "DU/1994/627"⟩, ⟨12, "DU/1994/627"⟩, ⟨19, "DU/1994/414"⟩, ⟨20, "DU/1994/627"⟩, ⟨23, "DU/1997/602"⟩, ⟨30, "DU/1985/60"⟩, ⟨40, "DU/2001/1371"⟩, ⟨42, "DU/1985/60"⟩, ⟨44, "DU/1985/60"⟩, ⟨50, "DU/1994/627"⟩, ⟨55, "DU/2007/136"⟩, ⟨65, "DU/2010/618"⟩, ⟨79, "DU/2012/1529"⟩, ⟨84, "DU/1993/211"⟩, ⟨154, "DU/1994/414"⟩, ⟨154, "DU/2007/136"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨67, "DU/2004/177"⟩, ⟨81, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_12
