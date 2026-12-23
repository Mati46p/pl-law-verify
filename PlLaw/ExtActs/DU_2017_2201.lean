import PlLaw.Ext

/-! DU/2017/2201: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2201
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2015/1710" => .uchylony
  | "DU/2015/1767" => .obowiazujacy
  | "DU/2016/1047" => .uchylony
  | "DU/2016/1206" => .obowiazujacy
  | "DU/2016/1311" => .obowiazujacy
  | "DU/2016/1888" => .uchylony
  | "DU/2016/1933" => .obowiazujacy
  | "DU/2016/2032" => .uchylony
  | "DU/2016/2045" => .uchylony
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/359" => .uchylony
  | "DU/2017/1040" => .uchylony
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1158" => .uchylony
  | "DU/2017/1314" => .uchylony
  | "DU/2017/1447" => .uchylony
  | "DU/2017/1452" => .obowiazujacy
  | "DU/2017/1475" => .obowiazujacy
  | "DU/2017/1556" => .obowiazujacy
  | "DU/2017/1869" => .uchylony
  | "DU/2017/1907" => .uchylony
  | "DU/2017/2077" => .uchylony
  | "DU/2017/2183" => .uchylony
  | "DU/2017/245" => .obowiazujacy
  | "DU/2017/791" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨11, "DU/1992/86"⟩, ⟨26, "DU/2016/2255"⟩, ⟨26, "DU/2017/61"⟩, ⟨26, "DU/2017/245"⟩, ⟨26, "DU/2017/791"⟩, ⟨26, "DU/2017/1089"⟩, ⟨26, "DU/1994/591"⟩, ⟨27, "DU/2016/2260"⟩, ⟨27, "DU/2017/1089"⟩, ⟨27, "DU/2017/1475"⟩, ⟨27, "DU/2000/1158"⟩, ⟨37, "DU/2017/1555"⟩, ⟨37, "DU/2000/1321"⟩, ⟨40, "DU/2001/509"⟩, ⟨58, "DU/2016/1206"⟩, ⟨58, "DU/2017/1089"⟩, ⟨58, "DU/2008/730"⟩, ⟨77, "DU/2017/1452"⟩, ⟨77, "DU/2010/618"⟩, ⟨78, "DU/2017/1556"⟩, ⟨78, "DU/2010/616"⟩, ⟨93, "DU/2010/619"⟩, ⟨109, "DU/2015/1767"⟩, ⟨109, "DU/2016/1311"⟩, ⟨109, "DU/2016/1933"⟩, ⟨132, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/2032"⟩, ⟨11, "DU/2016/1888"⟩, ⟨26, "DU/2016/1047"⟩, ⟨27, "DU/2016/359"⟩, ⟨37, "DU/2017/1040"⟩, ⟨40, "DU/2017/1314"⟩, ⟨43, "DU/2017/1907"⟩, ⟨43, "DU/2004/1800"⟩, ⟨46, "DU/2017/2183"⟩, ⟨46, "DU/2005/1365"⟩, ⟨58, "DU/2015/1710"⟩, ⟨77, "DU/2017/1158"⟩, ⟨78, "DU/2017/1447"⟩, ⟨93, "DU/2017/1869"⟩, ⟨98, "DU/2016/2045"⟩, ⟨98, "DU/2010/615"⟩, ⟨132, "DU/2017/2077"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2201
