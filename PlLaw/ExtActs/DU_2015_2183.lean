import PlLaw.Ext

/-! DU/2015/2183: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_2183
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2012/1137" => .uchylony
  | "DU/2013/1446" => .obowiazujacy
  | "DU/2015/1273" => .obowiazujacy
  | "DU/2015/1359" => .obowiazujacy
  | "DU/2015/155" => .uchylony
  | "DU/2015/1649" => .obowiazujacy
  | "DU/2015/541" => .obowiazujacy
  | "DU/2015/827" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨7, "DU/2011/151"⟩, ⟨15, "DU/2013/1446"⟩, ⟨16, "DU/2014/970"⟩, ⟨19, "DU/2015/541"⟩, ⟨20, "DU/2015/1359"⟩, ⟨21, "DU/2015/1273"⟩, ⟨31, "DU/2015/1649"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/1137"⟩, ⟨4, "DU/2015/827"⟩, ⟨4, "DU/1967/220"⟩, ⟨7, "DU/2015/155"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_2183
