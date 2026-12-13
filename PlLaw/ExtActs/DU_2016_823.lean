import PlLaw.Ext

/-! DU/2016/823: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_823
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2009/417" => .obowiazujacy
  | "DU/2012/361" => .uchylony
  | "DU/2013/947" => .uchylony
  | "DU/2014/332" => .uchylony
  | "DU/2016/186" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/681"⟩, ⟨48, "DU/1991/350"⟩, ⟨51, "DU/2001/1381"⟩, ⟨57, "DU/2009/417"⟩, ⟨58, "DU/2008/1570"⟩, ⟨65, "DU/2008/1570"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/332"⟩, ⟨48, "DU/2012/361"⟩, ⟨51, "DU/2008/271"⟩, ⟨57, "DU/2016/186"⟩, ⟨58, "DU/2013/947"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_823
