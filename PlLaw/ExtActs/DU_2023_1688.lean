import PlLaw.Ext

/-! DU/2023/1688: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1688
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/363" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/2001/1051" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2016/585" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/820" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1162" => .obowiazujacy
  | "DU/2018/1235" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2019/1589" => .obowiazujacy
  | "DU/2019/1924" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | "DU/2020/764" => .uchylony
  | "DU/2021/1048" => .uchylony
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1280" => .uchylony
  | "DU/2021/1484" => .uchylony
  | "DU/2021/1538" => .uchylony
  | "DU/2021/1551" => .obowiazujacy
  | "DU/2021/1644" => .uchylony
  | "DU/2021/1990" => .uchylony
  | "DU/2021/485" => .uchylony
  | "DU/2021/724" => .uchylony
  | "DU/2022/1235" => .uchylony
  | "DU/2022/1343" => .uchylony
  | "DU/2022/1385" => .uchylony
  | "DU/2022/1599" => .uchylony
  | "DU/2022/1635" => .uchylony
  | "DU/2022/1715" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/2094" => .uchylony
  | "DU/2022/2142" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2236" => .obowiazujacy
  | "DU/2022/2329" => .uchylony
  | "DU/2022/2409" => .uchylony
  | "DU/2022/2483" => .uchylony
  | "DU/2022/2556" => .uchylony
  | "DU/2022/2569" => .uchylony
  | "DU/2022/2642" => .obowiazujacy
  | "DU/2022/2666" => .uchylony
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/507" => .uchylony
  | "DU/2022/840" => .uchylony
  | "DU/2023/1003" => .obowiazujacy
  | "DU/2023/1054" => .uchylony
  | "DU/2023/1094" => .uchylony
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1114" => .obowiazujacy
  | "DU/2023/1193" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1259" => .uchylony
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/1336" => .uchylony
  | "DU/2023/1356" => .uchylony
  | "DU/2023/1463" => .obowiazujacy
  | "DU/2023/1478" => .uchylony
  | "DU/2023/1489" => .obowiazujacy
  | "DU/2023/1501" => .obowiazujacy
  | "DU/2023/1506" => .obowiazujacy
  | "DU/2023/151" => .uchylony
  | "DU/2023/1587" => .uchylony
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1617" => .obowiazujacy
  | "DU/2023/1680" => .uchylony
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/1687" => .uchylony
  | "DU/2023/272" => .uchylony
  | "DU/2023/28" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/338" => .uchylony
  | "DU/2023/344" => .uchylony
  | "DU/2023/40" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/537" => .uchylony
  | "DU/2023/553" => .obowiazujacy
  | "DU/2023/572" => .obowiazujacy
  | "DU/2023/595" => .obowiazujacy
  | "DU/2023/633" => .uchylony
  | "DU/2023/645" => .uchylony
  | "DU/2023/682" => .uchylony
  | "DU/2023/733" => .uchylony
  | "DU/2023/74" => .uchylony
  | "DU/2023/760" => .obowiazujacy
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/877" => .obowiazujacy
  | "DU/2023/887" => .uchylony
  | "DU/2023/892" => .uchylony
  | "DU/2023/919" => .obowiazujacy
  | "DU/2023/924" => .uchylony
  | "DU/2023/951" => .obowiazujacy
  | "DU/2023/960" => .uchylony
  | "DU/2023/967" => .obowiazujacy
  | "DU/2023/977" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/1506"⟩, ⟨0, "DU/2023/1597"⟩, ⟨0, "DU/2003/717"⟩, ⟨162, "DU/1959/62"⟩, ⟨163, "DU/1985/49"⟩, ⟨164, "DU/2023/760"⟩, ⟨164, "DU/2023/1193"⟩, ⟨164, "DU/1985/60"⟩, ⟨165, "DU/2022/1846"⟩, ⟨165, "DU/2022/2185"⟩, ⟨165, "DU/2023/803"⟩, ⟨165, "DU/2023/1615"⟩, ⟨165, "DU/1989/163"⟩, ⟨169, "DU/2023/572"⟩, ⟨169, "DU/2023/1463"⟩, ⟨169, "DU/1990/95"⟩, ⟨177, "DU/1991/131"⟩, ⟨181, "DU/1991/444"⟩, ⟨182, "DU/2023/967"⟩, ⟨182, "DU/2023/1463"⟩, ⟨182, "DU/1991/464"⟩, ⟨192, "DU/1994/363"⟩, ⟨197, "DU/1994/388"⟩, ⟨198, "DU/2023/553"⟩, ⟨198, "DU/2023/967"⟩, ⟨198, "DU/2023/1506"⟩, ⟨198, "DU/2023/1597"⟩, ⟨198, "DU/2023/1681"⟩, ⟨198, "DU/1994/414"⟩, ⟨203, "DU/2022/2707"⟩, ⟨203, "DU/2023/760"⟩, ⟨203, "DU/2023/1193"⟩, ⟨203, "DU/1994/627"⟩, ⟨204, "DU/2023/1597"⟩, ⟨204, "DU/1995/78"⟩, ⟨213, "DU/1997/348"⟩, ⟨214, "DU/2023/1113"⟩, ⟨214, "DU/2023/1463"⟩, ⟨214, "DU/2023/1506"⟩, ⟨214, "DU/1997/741"⟩, ⟨223, "DU/2023/572"⟩, ⟨223, "DU/1998/576"⟩, ⟨226, "DU/2022/2687"⟩, ⟨226, "DU/2023/877"⟩, ⟨226, "DU/2023/1506"⟩, ⟨226, "DU/2001/627"⟩, ⟨238, "DU/2001/747"⟩, ⟨242, "DU/2001/906"⟩, ⟨247, "DU/2022/1715"⟩, ⟨247, "DU/2022/1846"⟩, ⟨247, "DU/2022/2185"⟩, ⟨247, "DU/2022/2642"⟩, ⟨247, "DU/2023/1489"⟩, ⟨247, "DU/2002/1112"⟩, ⟨255, "DU/2023/326"⟩, ⟨255, "DU/2023/412"⟩, ⟨255, "DU/2023/595"⟩, ⟨255, "DU/2003/592"⟩, ⟨259, "DU/2023/951"⟩, ⟨259, "DU/2003/1568"⟩, ⟨267, "DU/2004/880"⟩, ⟨277, "DU/2005/1399"⟩, ⟨278, "DU/2022/2236"⟩, ⟨278, "DU/2023/412"⟩, ⟨278, "DU/2023/919"⟩, ⟨278, "DU/2023/1273"⟩, ⟨278, "DU/2006/1635"⟩, ⟨279, "DU/2023/1113"⟩, ⟨279, "DU/2023/1501"⟩, ⟨279, "DU/2023/1506"⟩, ⟨279, "DU/2008/1227"⟩, ⟨289, "DU/2023/1489"⟩, ⟨289, "DU/2009/700"⟩, ⟨290, "DU/2010/675"⟩, ⟨291, "DU/2022/2185"⟩, ⟨291, "DU/2023/1617"⟩, ⟨291, "DU/2010/857"⟩, ⟨292, "DU/2023/1003"⟩, ⟨292, "DU/2023/1234"⟩, ⟨292, "DU/2011/13"⟩, ⟨293, "DU/2011/981"⟩, ⟨310, "DU/2023/595"⟩, ⟨310, "DU/2011/789"⟩, ⟨311, "DU/2011/1385"⟩, ⟨312, "DU/2023/1597"⟩, ⟨312, "DU/2013/21"⟩, ⟨313, "DU/2015/1265"⟩, ⟨314, "DU/2023/28"⟩, ⟨314, "DU/2015/1777"⟩, ⟨343, "DU/2016/585"⟩, ⟨344, "DU/2023/553"⟩, ⟨344, "DU/2016/961"⟩, ⟨356, "DU/2017/820"⟩, ⟨357, "DU/2017/1529"⟩, ⟨360, "DU/2017/1566"⟩, ⟨365, "DU/2023/1113"⟩, ⟨365, "DU/2018/1089"⟩, ⟨391, "DU/2018/1162"⟩, ⟨392, "DU/2023/553"⟩, ⟨392, "DU/2023/803"⟩, ⟨411, "DU/2019/630"⟩, ⟨414, "DU/2019/1589"⟩, ⟨415, "DU/2019/1924"⟩, ⟨416, "DU/2021/1177"⟩, ⟨416, "DU/2023/1114"⟩, ⟨417, "DU/2021/1551"⟩, ⟨425, "DU/2023/1273"⟩, ⟨425, "DU/2006/1658"⟩, ⟨438, "DU/2006/1658"⟩, ⟨478, "DU/2018/1235"⟩, ⟨478, "DU/2001/1051"⟩, ⟨478, "DU/2011/981"⟩, ⟨495, "DU/2001/1051"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/977"⟩, ⟨162, "DU/2023/887"⟩, ⟨163, "DU/2023/338"⟩, ⟨164, "DU/2023/645"⟩, ⟨165, "DU/2021/1990"⟩, ⟨169, "DU/2023/40"⟩, ⟨177, "DU/2023/960"⟩, ⟨181, "DU/2023/1356"⟩, ⟨182, "DU/2022/2329"⟩, ⟨197, "DU/2021/1048"⟩, ⟨198, "DU/2023/682"⟩, ⟨203, "DU/2022/2483"⟩, ⟨204, "DU/2022/2409"⟩, ⟨213, "DU/2022/1385"⟩, ⟨214, "DU/2023/344"⟩, ⟨223, "DU/2022/2094"⟩, ⟨226, "DU/2022/2556"⟩, ⟨238, "DU/2023/537"⟩, ⟨242, "DU/2020/764"⟩, ⟨247, "DU/2022/1235"⟩, ⟨255, "DU/2022/2569"⟩, ⟨259, "DU/2022/840"⟩, ⟨267, "DU/2023/1336"⟩, ⟨277, "DU/2023/151"⟩, ⟨278, "DU/2022/2142"⟩, ⟨279, "DU/2023/1094"⟩, ⟨284, "DU/2018/1496"⟩, ⟨286, "DU/2018/1496"⟩, ⟨287, "DU/2018/1496"⟩, ⟨288, "DU/2018/1496"⟩, ⟨289, "DU/2023/924"⟩, ⟨290, "DU/2023/733"⟩, ⟨291, "DU/2022/1599"⟩, ⟨292, "DU/2022/1343"⟩, ⟨292, "DU/2022/2666"⟩, ⟨293, "DU/2023/633"⟩, ⟨310, "DU/2021/1484"⟩, ⟨311, "DU/2023/272"⟩, ⟨312, "DU/2023/1587"⟩, ⟨313, "DU/2023/1680"⟩, ⟨314, "DU/2021/485"⟩, ⟨343, "DU/2022/507"⟩, ⟨344, "DU/2021/724"⟩, ⟨356, "DU/2021/1644"⟩, ⟨357, "DU/2023/1054"⟩, ⟨360, "DU/2023/1478"⟩, ⟨365, "DU/2023/892"⟩, ⟨391, "DU/2023/74"⟩, ⟨392, "DU/2021/1538"⟩, ⟨392, "DU/2018/1496"⟩, ⟨411, "DU/2023/1687"⟩, ⟨414, "DU/2021/1280"⟩, ⟨415, "DU/2022/1635"⟩, ⟨425, "DU/2023/1259"⟩, ⟨478, "DU/2023/633"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1688
