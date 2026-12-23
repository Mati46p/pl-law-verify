import PlLaw.Ext

/-! DU/2017/2: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2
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
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2011/398" => .obowiazujacy
  | "DU/2012/637" => .obowiazujacy
  | "DU/2013/170" => .uchylony
  | "DU/2014/1001" => .uchylony
  | "DU/2014/1097" => .uchylony
  | "DU/2014/1373" => .uchylony
  | "DU/2014/1682" => .obowiazujacy
  | "DU/2014/598" => .obowiazujacy
  | "DU/2015/1220" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/1242" => .uchylony
  | "DU/2015/693" => .obowiazujacy
  | "DU/2015/965" => .uchylony
  | "DU/2016/1037" => .uchylony
  | "DU/2016/1255" => .uchylony
  | "DU/2016/1379" => .uchylony
  | "DU/2016/1807" => .obowiazujacy
  | "DU/2016/1870" => .uchylony
  | "DU/2016/1940" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1984" => .obowiazujacy
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/277" => .uchylony
  | "DU/2016/615" => .obowiazujacy
  | "DU/2016/708" => .uchylony
  | "DU/2016/871" => .uchylony
  | "DU/2016/887" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1948"⟩, ⟨0, "DU/2016/2036"⟩, ⟨0, "DU/2016/2260"⟩, ⟨0, "DU/1998/1118"⟩, ⟨3, "DU/2016/2138"⟩, ⟨3, "DU/1974/117"⟩, ⟨4, "DU/2016/2043"⟩, ⟨4, "DU/1991/24"⟩, ⟨10, "DU/2014/598"⟩, ⟨10, "DU/2014/1682"⟩, ⟨10, "DU/2016/1940"⟩, ⟨10, "DU/2004/1252"⟩, ⟨24, "DU/2016/2043"⟩, ⟨24, "DU/1991/24"⟩, ⟨25, "DU/2016/2138"⟩, ⟨25, "DU/1994/36"⟩, ⟨26, "DU/2016/2270"⟩, ⟨26, "DU/1994/214"⟩, ⟨27, "DU/2016/1948"⟩, ⟨27, "DU/2016/2036"⟩, ⟨27, "DU/2016/2260"⟩, ⟨27, "DU/1998/1118"⟩, ⟨28, "DU/2015/1442"⟩, ⟨28, "DU/2016/1807"⟩, ⟨28, "DU/2016/1948"⟩, ⟨28, "DU/2016/2255"⟩, ⟨28, "DU/2002/1673"⟩, ⟨29, "DU/2014/598"⟩, ⟨29, "DU/2014/1682"⟩, ⟨29, "DU/2016/1940"⟩, ⟨29, "DU/2004/1252"⟩, ⟨30, "DU/2008/1507"⟩, ⟨31, "DU/2015/1240"⟩, ⟨31, "DU/2016/615"⟩, ⟨31, "DU/2008/1656"⟩, ⟨32, "DU/2009/800"⟩, ⟨32, "DU/2011/398"⟩, ⟨32, "DU/2012/637"⟩, ⟨33, "DU/2012/637"⟩, ⟨35, "DU/1982/19"⟩, ⟨36, "DU/1991/75"⟩, ⟨37, "DU/1994/537"⟩, ⟨39, "DU/1998/1118"⟩, ⟨40, "DU/2015/693"⟩, ⟨40, "DU/2015/1220"⟩, ⟨55, "DU/1982/19"⟩, ⟨56, "DU/1991/75"⟩, ⟨57, "DU/1994/537"⟩, ⟨59, "DU/1998/1118"⟩, ⟨63, "DU/2016/1948"⟩, ⟨63, "DU/2016/1984"⟩, ⟨63, "DU/2016/2260"⟩, ⟨63, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/887"⟩, ⟨3, "DU/2016/871"⟩, ⟨4, "DU/2016/277"⟩, ⟨10, "DU/2013/170"⟩, ⟨24, "DU/2016/277"⟩, ⟨25, "DU/2016/1037"⟩, ⟨26, "DU/2016/708"⟩, ⟨27, "DU/2016/887"⟩, ⟨28, "DU/2015/1242"⟩, ⟨29, "DU/2013/170"⟩, ⟨30, "DU/2014/1097"⟩, ⟨31, "DU/2015/965"⟩, ⟨35, "DU/2016/1379"⟩, ⟨36, "DU/2016/1255"⟩, ⟨37, "DU/2014/1373"⟩, ⟨38, "DU/2014/1001"⟩, ⟨63, "DU/2016/1870"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2
