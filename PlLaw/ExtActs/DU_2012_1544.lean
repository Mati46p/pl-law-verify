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
  | "DU/2001/953" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/1117" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1417" => .uchylony
  | "DU/2006/674" => .uchylony
  | "DU/2007/589" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2009/1227" => .uchylony
  | "DU/2009/1323" => .uchylony
  | "DU/2009/1362" => .uchylony
  | "DU/2009/1689" => .uchylony
  | "DU/2011/1376" => .uchylony
  | "DU/2011/214" => .uchylony
  | "DU/2011/29" => .uchylony
  | "DU/2011/455" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/676" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/404" => .uchylony
  | "DU/2012/572" => .uchylony
  | "DU/2012/742" => .obowiazujacy
  | "DU/2012/759" => .obowiazujacy
  | "DU/2012/769" => .obowiazujacy
  | "DU/2012/82" => .uchylony
  | "DU/2012/933" => .uchylony
  | "DU/2012/951" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/19"⟩, ⟨6, "DU/1982/214"⟩, ⟨10, "DU/2012/1529"⟩, ⟨10, "DU/1995/59"⟩, ⟨11, "DU/2011/676"⟩, ⟨11, "DU/1996/350"⟩, ⟨12, "DU/2012/759"⟩, ⟨17, "DU/2001/508"⟩, ⟨20, "DU/2001/1070"⟩, ⟨21, "DU/2001/1071"⟩, ⟨22, "DU/2001/1381"⟩, ⟨25, "DU/2001/1545"⟩, ⟨26, "DU/2012/951"⟩, ⟨26, "DU/2002/1112"⟩, ⟨27, "DU/2004/593"⟩, ⟨31, "DU/2012/742"⟩, ⟨34, "DU/2012/769"⟩, ⟨34, "DU/2007/589"⟩, ⟨35, "DU/2008/1505"⟩, ⟨40, "DU/2011/455"⟩, ⟨40, "DU/2011/654"⟩, ⟨43, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/674"⟩, ⟨6, "DU/2001/953"⟩, ⟨7, "DU/2011/214"⟩, ⟨7, "DU/1991/442"⟩, ⟨10, "DU/2012/82"⟩, ⟨11, "DU/2011/29"⟩, ⟨12, "DU/2011/1376"⟩, ⟨12, "DU/1997/882"⟩, ⟨17, "DU/2003/1117"⟩, ⟨22, "DU/2008/271"⟩, ⟨25, "DU/2009/1689"⟩, ⟨26, "DU/2012/933"⟩, ⟨27, "DU/2009/1362"⟩, ⟨30, "DU/2005/1417"⟩, ⟨31, "DU/2012/572"⟩, ⟨31, "DU/2005/1365"⟩, ⟨34, "DU/2012/404"⟩, ⟨36, "DU/2009/1323"⟩, ⟨43, "DU/2009/1227"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1544
