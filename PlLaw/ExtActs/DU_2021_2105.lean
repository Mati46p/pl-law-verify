import PlLaw.Ext

/-! DU/2021/2105: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2105
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2014/1328" => .obowiazujacy
  | "DU/2014/1478" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/1162" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2019/2200" => .obowiazujacy
  | "DU/2020/111" => .uchylony
  | "DU/2020/1383" => .uchylony
  | "DU/2020/1427" => .uchylony
  | "DU/2020/1670" => .uchylony
  | "DU/2020/1752" => .uchylony
  | "DU/2020/2296" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/287" => .uchylony
  | "DU/2020/321" => .obowiazujacy
  | "DU/2020/722" => .uchylony
  | "DU/2020/815" => .uchylony
  | "DU/2021/1100" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1192" => .obowiazujacy
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1292" => .obowiazujacy
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/1540" => .uchylony
  | "DU/2021/1559" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/162" => .uchylony
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/1666" => .obowiazujacy
  | "DU/2021/1773" => .obowiazujacy
  | "DU/2021/178" => .uchylony
  | "DU/2021/1800" => .uchylony
  | "DU/2021/1808" => .uchylony
  | "DU/2021/1834" => .obowiazujacy
  | "DU/2021/1927" => .obowiazujacy
  | "DU/2021/1981" => .obowiazujacy
  | "DU/2021/1983" => .uchylony
  | "DU/2021/1993" => .uchylony
  | "DU/2021/2076" => .obowiazujacy
  | "DU/2021/217" => .uchylony
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/291" => .uchylony
  | "DU/2021/353" => .obowiazujacy
  | "DU/2021/408" => .uchylony
  | "DU/2021/422" => .uchylony
  | "DU/2021/423" => .uchylony
  | "DU/2021/432" => .obowiazujacy
  | "DU/2021/619" => .obowiazujacy
  | "DU/2021/626" => .uchylony
  | "DU/2021/685" => .uchylony
  | "DU/2021/694" => .obowiazujacy
  | "DU/2021/794" => .obowiazujacy
  | "DU/2021/877" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨307, "DU/2021/1927"⟩, ⟨307, "DU/1992/86"⟩, ⟨554, "DU/1966/151"⟩, ⟨557, "DU/1994/591"⟩, ⟨558, "DU/1994/600"⟩, ⟨564, "DU/2021/1192"⟩, ⟨564, "DU/2021/1535"⟩, ⟨564, "DU/1996/492"⟩, ⟨567, "DU/2021/1598"⟩, ⟨567, "DU/2021/2076"⟩, ⟨567, "DU/1997/926"⟩, ⟨629, "DU/2021/432"⟩, ⟨629, "DU/2021/619"⟩, ⟨629, "DU/2021/1621"⟩, ⟨629, "DU/2021/1834"⟩, ⟨629, "DU/2021/1981"⟩, ⟨629, "DU/1998/887"⟩, ⟨642, "DU/1998/930"⟩, ⟨690, "DU/2004/2135"⟩, ⟨696, "DU/2004/2135"⟩, ⟨703, "DU/2021/353"⟩, ⟨703, "DU/2021/794"⟩, ⟨703, "DU/2021/1621"⟩, ⟨703, "DU/2021/1981"⟩, ⟨703, "DU/1998/1118"⟩, ⟨704, "DU/2021/694"⟩, ⟨704, "DU/1999/930"⟩, ⟨714, "DU/2021/255"⟩, ⟨714, "DU/2021/1666"⟩, ⟨714, "DU/2000/959"⟩, ⟨715, "DU/2021/1162"⟩, ⟨715, "DU/2021/1981"⟩, ⟨715, "DU/2003/2255"⟩, ⟨718, "DU/2004/535"⟩, ⟨774, "DU/2021/1292"⟩, ⟨774, "DU/2021/1559"⟩, ⟨774, "DU/2021/1773"⟩, ⟨774, "DU/2021/1834"⟩, ⟨774, "DU/2021/1981"⟩, ⟨774, "DU/2004/2135"⟩, ⟨797, "DU/2021/1162"⟩, ⟨797, "DU/2021/1981"⟩, ⟨797, "DU/2007/1378"⟩, ⟨798, "DU/2009/11"⟩, ⟨799, "DU/2014/827"⟩, ⟨802, "DU/2014/1328"⟩, ⟨802, "DU/2014/1478"⟩, ⟨803, "DU/2016/1947"⟩, ⟨816, "DU/2017/648"⟩, ⟨819, "DU/2018/646"⟩, ⟨822, "DU/2020/2320"⟩, ⟨822, "DU/2021/1641"⟩, ⟨822, "DU/2018/647"⟩, ⟨823, "DU/2018/1162"⟩, ⟨834, "DU/2019/2200"⟩, ⟨844, "DU/2020/321"⟩, ⟨917, "DU/2021/1192"⟩, ⟨917, "DU/2010/618"⟩, ⟨983, "DU/2005/1539"⟩, ⟨1013, "DU/2021/1162"⟩, ⟨1013, "DU/2021/1621"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1128"⟩, ⟨307, "DU/2021/1800"⟩, ⟨554, "DU/2020/1427"⟩, ⟨557, "DU/2021/217"⟩, ⟨558, "DU/2020/1670"⟩, ⟨564, "DU/2021/178"⟩, ⟨567, "DU/2021/1540"⟩, ⟨629, "DU/2021/423"⟩, ⟨642, "DU/2021/1993"⟩, ⟨703, "DU/2021/291"⟩, ⟨704, "DU/2021/408"⟩, ⟨714, "DU/2020/815"⟩, ⟨715, "DU/2020/111"⟩, ⟨718, "DU/2021/685"⟩, ⟨774, "DU/2021/1285"⟩, ⟨797, "DU/2021/877"⟩, ⟨798, "DU/2020/722"⟩, ⟨799, "DU/2020/287"⟩, ⟨803, "DU/2021/422"⟩, ⟨816, "DU/2021/626"⟩, ⟨819, "DU/2021/162"⟩, ⟨822, "DU/2020/2296"⟩, ⟨823, "DU/2020/1752"⟩, ⟨844, "DU/2021/1808"⟩, ⟨917, "DU/2020/1383"⟩, ⟨983, "DU/2021/1983"⟩, ⟨1013, "DU/2021/1100"⟩, ⟨1013, "DU/2004/1001"⟩, ⟨1014, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2105
