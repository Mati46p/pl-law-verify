import PlLaw.Ext

/-! DU/2023/2029: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_2029
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/449" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/1238" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2014/1133" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/1505" => .obowiazujacy
  | "DU/2016/1991" => .obowiazujacy
  | "DU/2016/566" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2018/1563" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | "DU/2020/1362" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/379" => .obowiazujacy
  | "DU/2021/1538" => .uchylony
  | "DU/2021/1812" => .uchylony
  | "DU/2022/1097" => .uchylony
  | "DU/2022/1385" => .uchylony
  | "DU/2022/2512" => .uchylony
  | "DU/2022/2556" => .uchylony
  | "DU/2022/2642" => .obowiazujacy
  | "DU/2023/1047" => .uchylony
  | "DU/2023/1094" => .uchylony
  | "DU/2023/1327" => .uchylony
  | "DU/2023/1414" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1478" => .uchylony
  | "DU/2023/1489" => .obowiazujacy
  | "DU/2023/1506" => .obowiazujacy
  | "DU/2023/1587" => .uchylony
  | "DU/2023/1588" => .obowiazujacy
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/162" => .uchylony
  | "DU/2023/1680" => .uchylony
  | "DU/2023/1687" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1786" => .uchylony
  | "DU/2023/1852" => .obowiazujacy
  | "DU/2023/1859" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/221" => .uchylony
  | "DU/2023/344" => .uchylony
  | "DU/2023/553" => .obowiazujacy
  | "DU/2023/589" => .uchylony
  | "DU/2023/633" => .uchylony
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/682" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/924" => .uchylony
  | "DU/2023/960" => .uchylony
  | "DU/2023/977" => .uchylony
  | "DU/2023/979" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/1688"⟩, ⟨0, "DU/2011/981"⟩, ⟨331, "DU/2023/1688"⟩, ⟨331, "DU/1991/131"⟩, ⟨335, "DU/1994/414"⟩, ⟨336, "DU/1997/348"⟩, ⟨343, "DU/1997/602"⟩, ⟨344, "DU/1997/741"⟩, ⟨347, "DU/1997/943"⟩, ⟨348, "DU/2022/2642"⟩, ⟨348, "DU/2023/1588"⟩, ⟨348, "DU/2001/43"⟩, ⟨349, "DU/2001/627"⟩, ⟨355, "DU/2003/449"⟩, ⟨358, "DU/2023/1506"⟩, ⟨358, "DU/2023/1597"⟩, ⟨358, "DU/2023/1688"⟩, ⟨358, "DU/2023/1890"⟩, ⟨358, "DU/2003/717"⟩, ⟨372, "DU/2023/1720"⟩, ⟨372, "DU/2003/789"⟩, ⟨373, "DU/2023/1890"⟩, ⟨373, "DU/2003/721"⟩, ⟨374, "DU/2008/1227"⟩, ⟨384, "DU/2009/340"⟩, ⟨385, "DU/2023/1489"⟩, ⟨385, "DU/2023/1688"⟩, ⟨385, "DU/2023/1859"⟩, ⟨385, "DU/2009/700"⟩, ⟨389, "DU/2023/1890"⟩, ⟨389, "DU/2010/963"⟩, ⟨390, "DU/2023/1597"⟩, ⟨390, "DU/2023/1688"⟩, ⟨390, "DU/2023/1852"⟩, ⟨390, "DU/2013/21"⟩, ⟨391, "DU/2013/1238"⟩, ⟨391, "DU/2015/1505"⟩, ⟨392, "DU/2014/1133"⟩, ⟨392, "DU/2016/566"⟩, ⟨392, "DU/2016/1991"⟩, ⟨392, "DU/2018/1563"⟩, ⟨392, "DU/2020/379"⟩, ⟨396, "DU/2015/1223"⟩, ⟨417, "DU/2023/1688"⟩, ⟨417, "DU/2015/1265"⟩, ⟨421, "DU/2023/1688"⟩, ⟨421, "DU/2023/1890"⟩, ⟨421, "DU/2023/1963"⟩, ⟨421, "DU/2017/1566"⟩, ⟨444, "DU/2023/641"⟩, ⟨444, "DU/2023/803"⟩, ⟨444, "DU/2023/1414"⟩, ⟨444, "DU/2018/646"⟩, ⟨445, "DU/2023/553"⟩, ⟨445, "DU/2023/803"⟩, ⟨445, "DU/2023/1688"⟩, ⟨446, "DU/2023/1688"⟩, ⟨446, "DU/2019/630"⟩, ⟨450, "DU/2023/1429"⟩, ⟨450, "DU/2023/1723"⟩, ⟨450, "DU/2023/1860"⟩, ⟨450, "DU/2020/374"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/633"⟩, ⟨331, "DU/2023/960"⟩, ⟨335, "DU/2023/682"⟩, ⟨336, "DU/2022/1385"⟩, ⟨343, "DU/2023/1047"⟩, ⟨344, "DU/2023/344"⟩, ⟨347, "DU/2022/2512"⟩, ⟨348, "DU/2022/1097"⟩, ⟨349, "DU/2022/2556"⟩, ⟨355, "DU/2020/1362"⟩, ⟨358, "DU/2023/977"⟩, ⟨372, "DU/2023/1786"⟩, ⟨373, "DU/2023/162"⟩, ⟨374, "DU/2023/1094"⟩, ⟨384, "DU/2023/979"⟩, ⟨385, "DU/2023/924"⟩, ⟨389, "DU/2021/1812"⟩, ⟨390, "DU/2023/1587"⟩, ⟨396, "DU/2023/589"⟩, ⟨417, "DU/2023/1680"⟩, ⟨421, "DU/2023/1478"⟩, ⟨444, "DU/2023/221"⟩, ⟨445, "DU/2021/1538"⟩, ⟨445, "DU/2018/1496"⟩, ⟨446, "DU/2023/1687"⟩, ⟨450, "DU/2023/1327"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_2029
