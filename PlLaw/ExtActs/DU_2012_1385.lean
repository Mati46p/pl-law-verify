import PlLaw.Ext

/-! DU/2012/1385: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1385
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/719" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2009/1439" => .uchylony
  | "DU/2009/341" => .obowiazujacy
  | "DU/2010/1384" => .uchylony
  | "DU/2010/189" => .uchylony
  | "DU/2010/66" => .obowiazujacy
  | "DU/2010/743" => .uchylony
  | "DU/2012/1149" => .uchylony
  | "DU/2012/1166" => .obowiazujacy
  | "DU/2012/1376" => .uchylony
  | "DU/2012/836" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/1538"⟩, ⟨31, "DU/1997/934"⟩, ⟨40, "DU/1997/939"⟩, ⟨58, "DU/2001/1351"⟩, ⟨63, "DU/2010/66"⟩, ⟨66, "DU/2004/1546"⟩, ⟨76, "DU/2005/719"⟩, ⟨76, "DU/2006/1119"⟩, ⟨76, "DU/2009/341"⟩, ⟨88, "DU/2005/1537"⟩, ⟨98, "DU/2010/1129"⟩, ⟨98, "DU/2012/836"⟩, ⟨98, "DU/2005/1539"⟩, ⟨113, "DU/2012/1166"⟩, ⟨113, "DU/2006/1119"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2010/1384"⟩, ⟨31, "DU/2010/189"⟩, ⟨40, "DU/2012/1376"⟩, ⟨58, "DU/2010/743"⟩, ⟨63, "DU/2003/1151"⟩, ⟨98, "DU/2009/1439"⟩, ⟨113, "DU/2012/1149"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1385
