import PlLaw.Ext

/-! DU/2009/106: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_106
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/49" => .obowiazujacy
  | "DU/1997/628" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/473" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | "DU/2002/1433" => .uchylony
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2003/2275" => .uchylony
  | "DU/2004/20" => .uchylony
  | "DU/2004/94" => .uchylony
  | "DU/2006/851" => .uchylony
  | "DU/2007/215" => .uchylony
  | "DU/2007/252" => .uchylony
  | "DU/2007/589" => .obowiazujacy
  | "DU/2008/1056" => .obowiazujacy
  | "DU/2008/150" => .uchylony
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2008/849" => .uchylony
  | "DU/2008/976" => .obowiazujacy
  | "DU/2009/33" => .obowiazujacy
  | "DU/2009/97" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨37, "DU/1985/49"⟩, ⟨46, "DU/1997/628"⟩, ⟨49, "DU/2001/25"⟩, ⟨53, "DU/2001/627"⟩, ⟨54, "DU/2008/1056"⟩, ⟨55, "DU/2002/1661"⟩, ⟨58, "DU/2008/976"⟩, ⟨58, "DU/2009/97"⟩, ⟨59, "DU/2008/1505"⟩, ⟨62, "DU/2007/589"⟩, ⟨62, "DU/2008/1656"⟩, ⟨62, "DU/2009/33"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/84"⟩, ⟨37, "DU/2006/851"⟩, ⟨46, "DU/2004/20"⟩, ⟨52, "DU/2001/473"⟩, ⟨53, "DU/2008/150"⟩, ⟨54, "DU/2007/252"⟩, ⟨54, "DU/2002/1433"⟩, ⟨58, "DU/2003/2275"⟩, ⟨58, "DU/2007/215"⟩, ⟨59, "DU/2008/849"⟩, ⟨59, "DU/2004/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_106
