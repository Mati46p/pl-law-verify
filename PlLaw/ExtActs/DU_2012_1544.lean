import PlLaw.Ext

/-! DU/2012/1544: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1544
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1995/59" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1071" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1417" => .uchylony
  | "DU/2007/589" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2011/455" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/19"⟩, ⟨6, "DU/1982/214"⟩, ⟨10, "DU/1995/59"⟩, ⟨11, "DU/1996/350"⟩, ⟨17, "DU/2001/508"⟩, ⟨20, "DU/2001/1070"⟩, ⟨21, "DU/2001/1071"⟩, ⟨22, "DU/2001/1381"⟩, ⟨25, "DU/2001/1545"⟩, ⟨26, "DU/2002/1112"⟩, ⟨27, "DU/2004/593"⟩, ⟨34, "DU/2007/589"⟩, ⟨35, "DU/2008/1505"⟩, ⟨40, "DU/2011/455"⟩, ⟨43, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/1991/442"⟩, ⟨12, "DU/1997/882"⟩, ⟨30, "DU/2005/1417"⟩, ⟨31, "DU/2005/1365"⟩, ⟨36, "DU/2009/1323"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1544
