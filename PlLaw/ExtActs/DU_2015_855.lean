import PlLaw.Ext

/-! DU/2015/855: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_855
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2012/591" => .uchylony
  | "DU/2012/826" => .uchylony
  | "DU/2013/1036" => .obowiazujacy
  | "DU/2013/908" => .uchylony
  | "DU/2015/357" => .obowiazujacy
  | "DU/2015/45" => .uchylony
  | "DU/2015/636" => .uchylony
  | "DU/2015/788" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/439"⟩, ⟨46, "DU/2013/1036"⟩, ⟨46, "DU/1997/938"⟩, ⟨49, "DU/2013/1036"⟩, ⟨49, "DU/2002/1178"⟩, ⟨50, "DU/2015/357"⟩, ⟨50, "DU/2011/814"⟩, ⟨51, "DU/2015/788"⟩, ⟨51, "DU/2011/657"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/591"⟩, ⟨46, "DU/2013/908"⟩, ⟨49, "DU/2012/826"⟩, ⟨50, "DU/2015/45"⟩, ⟨51, "DU/2015/636"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_855
