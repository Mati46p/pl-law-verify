import PlLaw.Ext

/-! DU/2013/1645: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1645
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2012/1456" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/163"⟩, ⟨1, "DU/1997/152"⟩, ⟨5, "DU/1997/776"⟩, ⟨10, "DU/1999/1255"⟩, ⟨11, "DU/2000/306"⟩, ⟨13, "DU/2009/11"⟩, ⟨22, "DU/2011/1039"⟩, ⟨24, "DU/1982/19"⟩, ⟨25, "DU/1982/19"⟩, ⟨26, "DU/1982/19"⟩, ⟨27, "DU/1982/19"⟩, ⟨30, "DU/2009/1240"⟩, ⟨31, "DU/2009/1240"⟩, ⟨32, "DU/2012/1456"⟩, ⟨44, "DU/2009/1240"⟩, ⟨54, "DU/2009/1240"⟩, ⟨57, "DU/2009/1240"⟩, ⟨58, "DU/2009/1240"⟩, ⟨65, "DU/2009/1240"⟩, ⟨68, "DU/2009/1240"⟩, ⟨71, "DU/2009/1240"⟩, ⟨74, "DU/2004/2135"⟩, ⟨76, "DU/2009/1240"⟩, ⟨79, "DU/2000/306"⟩, ⟨101, "DU/1994/36"⟩, ⟨102, "DU/1994/214"⟩, ⟨104, "DU/2009/1540"⟩, ⟨111, "DU/2006/1199"⟩, ⟨112, "DU/2006/1199"⟩, ⟨115, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/2004/1001"⟩, ⟨28, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1645
