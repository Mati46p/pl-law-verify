import PlLaw.Ext

/-! DU/2010/531: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_531
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/152" => .obowiazujacy
  | "DU/2002/1823" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/1694" => .uchylony
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2007/818" => .obowiazujacy
  | "DU/2008/1198" => .obowiazujacy
  | "DU/2008/1367" => .obowiazujacy
  | "DU/2008/415" => .uchylony
  | "DU/2008/857" => .uchylony
  | "DU/2009/1472" => .uchylony
  | "DU/2010/233" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨48, "DU/1997/152"⟩, ⟨49, "DU/2003/1176"⟩, ⟨57, "DU/2006/1043"⟩, ⟨57, "DU/2007/818"⟩, ⟨57, "DU/2008/1367"⟩, ⟨58, "DU/2006/1635"⟩, ⟨59, "DU/2007/1170"⟩, ⟨59, "DU/2008/1198"⟩, ⟨59, "DU/2008/1367"⟩, ⟨59, "DU/2010/233"⟩, ⟨60, "DU/2010/233"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/1694"⟩, ⟨0, "DU/2003/1175"⟩, ⟨47, "DU/2002/1823"⟩, ⟨48, "DU/2008/857"⟩, ⟨49, "DU/2009/1472"⟩, ⟨54, "DU/2008/415"⟩, ⟨54, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_531
