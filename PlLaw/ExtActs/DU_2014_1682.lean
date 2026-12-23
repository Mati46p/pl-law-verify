import PlLaw.Ext

/-! DU/2014/1682: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1682
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/537" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2006/1824" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1322" => .uchylony
  | "DU/2009/800" => .obowiazujacy
  | "DU/2010/1465" => .obowiazujacy
  | "DU/2010/648" => .uchylony
  | "DU/2011/398" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2012/637" => .obowiazujacy
  | "DU/2013/1403" => .uchylony
  | "DU/2013/1440" => .uchylony
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2013/170" => .uchylony
  | "DU/2013/666" => .uchylony
  | "DU/2013/667" => .uchylony
  | "DU/2013/737" => .uchylony
  | "DU/2013/885" => .uchylony
  | "DU/2013/982" => .uchylony
  | "DU/2014/1001" => .uchylony
  | "DU/2014/1097" => .uchylony
  | "DU/2014/1175" => .obowiazujacy
  | "DU/2014/1198" => .obowiazujacy
  | "DU/2014/1206" => .uchylony
  | "DU/2014/1373" => .uchylony
  | "DU/2014/191" => .uchylony
  | "DU/2014/598" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/1118"⟩, ⟨3, "DU/1974/117"⟩, ⟨4, "DU/1991/24"⟩, ⟨7, "DU/2013/1650"⟩, ⟨7, "DU/2014/1175"⟩, ⟨7, "DU/2003/1268"⟩, ⟨10, "DU/2014/598"⟩, ⟨10, "DU/2004/1252"⟩, ⟨24, "DU/1974/117"⟩, ⟨25, "DU/1991/24"⟩, ⟨26, "DU/1991/75"⟩, ⟨27, "DU/1994/36"⟩, ⟨28, "DU/1994/214"⟩, ⟨29, "DU/1998/1118"⟩, ⟨30, "DU/2002/1673"⟩, ⟨31, "DU/2002/1674"⟩, ⟨32, "DU/2014/598"⟩, ⟨32, "DU/2004/1252"⟩, ⟨33, "DU/2006/1824"⟩, ⟨33, "DU/2010/1465"⟩, ⟨33, "DU/2011/696"⟩, ⟨34, "DU/2008/1507"⟩, ⟨35, "DU/2008/1656"⟩, ⟨36, "DU/2009/800"⟩, ⟨36, "DU/2011/398"⟩, ⟨36, "DU/2012/637"⟩, ⟨38, "DU/2014/1198"⟩, ⟨38, "DU/1982/19"⟩, ⟨39, "DU/1991/75"⟩, ⟨40, "DU/1994/537"⟩, ⟨42, "DU/1998/1118"⟩, ⟨54, "DU/1982/19"⟩, ⟨55, "DU/1991/75"⟩, ⟨56, "DU/1994/537"⟩, ⟨58, "DU/1998/1118"⟩, ⟨59, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/1440"⟩, ⟨3, "DU/2010/648"⟩, ⟨4, "DU/2013/1403"⟩, ⟨7, "DU/2013/982"⟩, ⟨10, "DU/2013/170"⟩, ⟨24, "DU/2010/648"⟩, ⟨25, "DU/2013/1403"⟩, ⟨26, "DU/2014/1206"⟩, ⟨27, "DU/2013/666"⟩, ⟨28, "DU/2013/667"⟩, ⟨29, "DU/2013/1440"⟩, ⟨30, "DU/2009/1322"⟩, ⟨31, "DU/2013/737"⟩, ⟨32, "DU/2013/170"⟩, ⟨34, "DU/2014/1097"⟩, ⟨38, "DU/2014/191"⟩, ⟨40, "DU/2014/1373"⟩, ⟨41, "DU/2014/1001"⟩, ⟨59, "DU/2013/885"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1682
