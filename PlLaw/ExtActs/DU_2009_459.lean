import PlLaw.Ext

/-! DU/2009/459: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_459
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1981/101" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1997/643" => .uchylony
  | "DU/1997/753" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2004/219" => .uchylony
  | "DU/2004/353" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/1676" => .uchylony
  | "DU/2008/1571" => .obowiazujacy
  | "DU/2008/1651" => .obowiazujacy
  | "DU/2008/39" => .uchylony
  | "DU/2009/156" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2009/4" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1070"⟩, ⟨18, "DU/1981/101"⟩, ⟨19, "DU/2009/4"⟩, ⟨19, "DU/2009/156"⟩, ⟨19, "DU/2009/157"⟩, ⟨37, "DU/2008/1651"⟩, ⟨37, "DU/2009/157"⟩, ⟨37, "DU/1997/753"⟩, ⟨38, "DU/2006/1119"⟩, ⟨38, "DU/2008/1571"⟩, ⟨41, "DU/2009/157"⟩, ⟨50, "DU/2001/1070"⟩, ⟨67, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨19, "DU/2008/39"⟩, ⟨19, "DU/1985/138"⟩, ⟨34, "DU/1997/643"⟩, ⟨37, "DU/2007/1676"⟩, ⟨38, "DU/2002/2052"⟩, ⟨38, "DU/2004/219"⟩, ⟨50, "DU/1985/138"⟩, ⟨67, "DU/2004/353"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_459
