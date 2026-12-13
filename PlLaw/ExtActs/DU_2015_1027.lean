import PlLaw.Ext

/-! DU/2015/1027: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1027
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/404" => .uchylony
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/1649" => .uchylony
  | "DU/2014/878" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/378" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨72, "DU/2004/1291"⟩, ⟨260, "DU/2015/349"⟩, ⟨260, "DU/2006/1658"⟩, ⟨278, "DU/2014/1146"⟩, ⟨278, "DU/2015/378"⟩, ⟨280, "DU/2014/1146"⟩, ⟨281, "DU/2014/1146"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨72, "DU/2007/404"⟩, ⟨95, "DU/2014/878"⟩, ⟨260, "DU/2014/1649"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1027
