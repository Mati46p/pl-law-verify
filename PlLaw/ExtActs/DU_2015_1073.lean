import PlLaw.Ext

/-! DU/2015/1073: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1073
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1983" => .obowiazujacy
  | "DU/2005/141" => .obowiazujacy
  | "DU/2007/404" => .uchylony
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/121" => .uchylony
  | "DU/2014/1502" => .uchylony
  | "DU/2014/1662" => .obowiazujacy
  | "DU/2015/1066" => .obowiazujacy
  | "DU/2015/149" => .uchylony
  | "DU/2015/357" => .obowiazujacy
  | "DU/2015/573" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2014/1662"⟩, ⟨8, "DU/2015/1066"⟩, ⟨8, "DU/1974/141"⟩, ⟨9, "DU/1964/93"⟩, ⟨16, "DU/2015/357"⟩, ⟨16, "DU/2015/1066"⟩, ⟨19, "DU/2005/141"⟩, ⟨27, "DU/2014/1146"⟩, ⟨42, "DU/2004/1291"⟩, ⟨50, "DU/2004/1291"⟩, ⟨51, "DU/2004/1291"⟩, ⟨69, "DU/2004/1983"⟩, ⟨69, "DU/2006/1355"⟩, ⟨69, "DU/2009/1008"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2014/1502"⟩, ⟨9, "DU/2014/121"⟩, ⟨16, "DU/2015/149"⟩, ⟨16, "DU/2004/1001"⟩, ⟨19, "DU/2015/573"⟩, ⟨42, "DU/2007/404"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1073
