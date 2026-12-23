import PlLaw.Ext

/-! DU/2018/1693: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1693
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2007/136" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2017/1057" => .uchylony
  | "DU/2017/1405" => .uchylony
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/1579" => .uchylony
  | "DU/2017/1834" => .uchylony
  | "DU/2017/1993" => .uchylony
  | "DU/2017/1999" => .obowiazujacy
  | "DU/2017/2018" => .obowiazujacy
  | "DU/2017/2077" => .uchylony
  | "DU/2017/2093" => .uchylony
  | "DU/2017/2183" => .uchylony
  | "DU/2017/2222" => .uchylony
  | "DU/2017/827" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1036" => .uchylony
  | "DU/2018/1162" => .obowiazujacy
  | "DU/2018/12" => .obowiazujacy
  | "DU/2018/121" => .uchylony
  | "DU/2018/1291" => .obowiazujacy
  | "DU/2018/1360" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1445" => .uchylony
  | "DU/2018/1458" => .uchylony
  | "DU/2018/1467" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2018/1499" => .obowiazujacy
  | "DU/2018/1508" => .uchylony
  | "DU/2018/1509" => .uchylony
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1552" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1588" => .obowiazujacy
  | "DU/2018/160" => .uchylony
  | "DU/2018/1603" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1637" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1693" => .obowiazujacy
  | "DU/2018/62" => .obowiazujacy
  | "DU/2018/762" => .uchylony
  | "DU/2018/800" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/100"⟩, ⟨39, "DU/2018/1467"⟩, ⟨39, "DU/2018/1499"⟩, ⟨39, "DU/2018/1544"⟩, ⟨39, "DU/2018/1629"⟩, ⟨39, "DU/2018/1637"⟩, ⟨39, "DU/1964/296"⟩, ⟨42, "DU/1985/60"⟩, ⟨53, "DU/2002/1679"⟩, ⟨55, "DU/2018/1588"⟩, ⟨55, "DU/2018/1669"⟩, ⟨55, "DU/1991/31"⟩, ⟨58, "DU/2018/1540"⟩, ⟨58, "DU/2018/1552"⟩, ⟨58, "DU/2018/1629"⟩, ⟨58, "DU/2018/1669"⟩, ⟨58, "DU/1991/350"⟩, ⟨59, "DU/2018/1162"⟩, ⟨59, "DU/2018/1291"⟩, ⟨59, "DU/2018/1629"⟩, ⟨59, "DU/2018/1669"⟩, ⟨59, "DU/1992/86"⟩, ⟨67, "DU/2018/12"⟩, ⟨67, "DU/2018/138"⟩, ⟨67, "DU/1994/627"⟩, ⟨70, "DU/1997/43"⟩, ⟨74, "DU/1997/741"⟩, ⟨82, "DU/1997/926"⟩, ⟨83, "DU/1997/943"⟩, ⟨84, "DU/2017/2018"⟩, ⟨84, "DU/2018/1560"⟩, ⟨84, "DU/2018/1603"⟩, ⟨84, "DU/2018/1669"⟩, ⟨87, "DU/2004/593"⟩, ⟨88, "DU/2018/1669"⟩, ⟨88, "DU/2005/114"⟩, ⟨90, "DU/2006/708"⟩, ⟨93, "DU/2018/12"⟩, ⟨93, "DU/2007/136"⟩, ⟨94, "DU/2018/62"⟩, ⟨94, "DU/2018/1000"⟩, ⟨94, "DU/2018/1366"⟩, ⟨94, "DU/2018/1669"⟩, ⟨94, "DU/2009/1240"⟩, ⟨99, "DU/2011/654"⟩, ⟨100, "DU/2016/1920"⟩, ⟨100, "DU/2018/1669"⟩, ⟨109, "DU/2017/2018"⟩, ⟨109, "DU/2018/1560"⟩, ⟨109, "DU/2018/1603"⟩, ⟨109, "DU/2018/1669"⟩, ⟨109, "DU/2018/1693"⟩, ⟨109, "DU/2016/1920"⟩, ⟨115, "DU/2017/1566"⟩, ⟨115, "DU/2017/1999"⟩, ⟨115, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1834"⟩, ⟨39, "DU/2018/1360"⟩, ⟨42, "DU/2017/2222"⟩, ⟨55, "DU/2018/1445"⟩, ⟨58, "DU/2018/1509"⟩, ⟨59, "DU/2018/1036"⟩, ⟨67, "DU/2017/1057"⟩, ⟨67, "DU/2018/1496"⟩, ⟨70, "DU/2017/827"⟩, ⟨70, "DU/2018/1496"⟩, ⟨74, "DU/2018/121"⟩, ⟨82, "DU/2018/800"⟩, ⟨83, "DU/2018/762"⟩, ⟨84, "DU/2017/1579"⟩, ⟨84, "DU/2004/177"⟩, ⟨87, "DU/2018/1508"⟩, ⟨88, "DU/2018/1458"⟩, ⟨89, "DU/2017/2183"⟩, ⟨89, "DU/2005/1365"⟩, ⟨90, "DU/2017/1993"⟩, ⟨93, "DU/2017/2093"⟩, ⟨94, "DU/2017/2077"⟩, ⟨99, "DU/2018/160"⟩, ⟨109, "DU/2017/1579"⟩, ⟨109, "DU/2004/177"⟩, ⟨115, "DU/2017/1405"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1693
