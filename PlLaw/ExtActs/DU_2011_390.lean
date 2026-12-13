import PlLaw.Ext

/-! DU/2011/390: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_390
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2007/921" => .uchylony
  | "DU/2008/1027" => .uchylony
  | "DU/2009/1323" => .uchylony
  | "DU/2009/1472" => .uchylony
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/531" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/1399"⟩, ⟨0, "DU/2009/504"⟩, ⟨54, "DU/2010/531"⟩, ⟨54, "DU/2003/1176"⟩, ⟨55, "DU/2004/2135"⟩, ⟨56, "DU/2007/589"⟩, ⟨57, "DU/2009/1540"⟩, ⟨57, "DU/2010/1228"⟩, ⟨57, "DU/2011/322"⟩, ⟨68, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2007/921"⟩, ⟨54, "DU/2009/1472"⟩, ⟨55, "DU/2008/1027"⟩, ⟨57, "DU/2009/1323"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_390
