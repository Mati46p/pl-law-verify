import PlLaw.Ext

/-! DU/2012/118: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_118
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/117" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/537" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/622" => .uchylony
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/371" => .uchylony
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/66" => .uchylony
  | "DU/2004/67" => .uchylony
  | "DU/2004/873" => .obowiazujacy
  | "DU/2006/1824" => .obowiazujacy
  | "DU/2006/674" => .uchylony
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2008/291" => .uchylony
  | "DU/2009/1227" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1322" => .uchylony
  | "DU/2009/33" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2010/1465" => .obowiazujacy
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2010/1726" => .obowiazujacy
  | "DU/2010/648" => .uchylony
  | "DU/2010/745" => .obowiazujacy
  | "DU/2011/1016" => .obowiazujacy
  | "DU/2011/398" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2011/808" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/1118"⟩, ⟨1, "DU/2010/745"⟩, ⟨1, "DU/2011/654"⟩, ⟨1, "DU/1974/117"⟩, ⟨2, "DU/2004/1252"⟩, ⟨2, "DU/2009/33"⟩, ⟨2, "DU/2011/79"⟩, ⟨2, "DU/2011/398"⟩, ⟨13, "DU/2008/1507"⟩, ⟨13, "DU/2010/1700"⟩, ⟨13, "DU/2010/1726"⟩, ⟨13, "DU/2011/398"⟩, ⟨17, "DU/1998/1118"⟩, ⟨18, "DU/1991/24"⟩, ⟨19, "DU/2004/1252"⟩, ⟨19, "DU/2009/33"⟩, ⟨19, "DU/2011/79"⟩, ⟨19, "DU/2011/398"⟩, ⟨20, "DU/2002/1673"⟩, ⟨21, "DU/2002/1674"⟩, ⟨22, "DU/2003/1268"⟩, ⟨23, "DU/1994/36"⟩, ⟨24, "DU/1994/214"⟩, ⟨25, "DU/1991/75"⟩, ⟨26, "DU/2010/745"⟩, ⟨26, "DU/2011/654"⟩, ⟨26, "DU/1974/117"⟩, ⟨27, "DU/2001/539"⟩, ⟨27, "DU/2003/2273"⟩, ⟨27, "DU/2004/873"⟩, ⟨28, "DU/2006/1824"⟩, ⟨28, "DU/2010/1465"⟩, ⟨28, "DU/2011/696"⟩, ⟨29, "DU/2008/1656"⟩, ⟨29, "DU/2011/398"⟩, ⟨29, "DU/2011/808"⟩, ⟨29, "DU/2011/1016"⟩, ⟨30, "DU/2009/800"⟩, ⟨30, "DU/2011/398"⟩, ⟨31, "DU/2008/1507"⟩, ⟨33, "DU/1998/1118"⟩, ⟨34, "DU/1982/19"⟩, ⟨35, "DU/1991/75"⟩, ⟨36, "DU/1994/537"⟩, ⟨37, "DU/1996/395"⟩, ⟨50, "DU/1998/1118"⟩, ⟨51, "DU/1982/19"⟩, ⟨52, "DU/1991/75"⟩, ⟨53, "DU/1994/537"⟩, ⟨55, "DU/2009/1240"⟩, ⟨59, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2009/1227"⟩, ⟨1, "DU/2010/648"⟩, ⟨17, "DU/2009/1227"⟩, ⟨18, "DU/2008/291"⟩, ⟨20, "DU/2009/1322"⟩, ⟨23, "DU/2004/66"⟩, ⟨24, "DU/2004/67"⟩, ⟨25, "DU/2002/371"⟩, ⟨26, "DU/2010/648"⟩, ⟨34, "DU/2006/674"⟩, ⟨36, "DU/2001/622"⟩, ⟨59, "DU/2000/1071"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_118
