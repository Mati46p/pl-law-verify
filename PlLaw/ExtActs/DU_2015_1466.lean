import PlLaw.Ext

/-! DU/2015/1466: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1466
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2007/404" => .uchylony
  | "DU/2010/675" => .obowiazujacy
  | "DU/2013/1409" => .uchylony
  | "DU/2013/330" => .uchylony
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/243" => .uchylony
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2015/880" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2015/1045"⟩, ⟨10, "DU/2010/675"⟩, ⟨17, "DU/1994/591"⟩, ⟨30, "DU/2014/1146"⟩, ⟨39, "DU/2004/1291"⟩, ⟨40, "DU/2010/675"⟩, ⟨44, "DU/2004/1291"⟩, ⟨73, "DU/1994/414"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨10, "DU/2015/880"⟩, ⟨10, "DU/2014/243"⟩, ⟨10, "DU/2004/1800"⟩, ⟨17, "DU/2013/330"⟩, ⟨34, "DU/2004/1800"⟩, ⟨39, "DU/2007/404"⟩, ⟨41, "DU/2004/1800"⟩, ⟨73, "DU/2013/1409"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1466
