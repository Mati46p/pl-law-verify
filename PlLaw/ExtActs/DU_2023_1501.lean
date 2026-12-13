import PlLaw.Ext

/-! DU/2023/1501: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1501
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/404" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | "DU/2020/2173" => .uchylony
  | "DU/2021/1805" => .uchylony
  | "DU/2021/1990" => .uchylony
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/485" => .uchylony
  | "DU/2022/1233" => .uchylony
  | "DU/2022/1235" => .uchylony
  | "DU/2022/1360" => .uchylony
  | "DU/2022/1385" => .uchylony
  | "DU/2022/1467" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1624" => .uchylony
  | "DU/2022/1648" => .uchylony
  | "DU/2022/1710" => .uchylony
  | "DU/2022/1715" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2329" => .uchylony
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2409" => .uchylony
  | "DU/2022/2436" => .obowiazujacy
  | "DU/2022/2554" => .uchylony
  | "DU/2022/2569" => .uchylony
  | "DU/2022/2581" => .obowiazujacy
  | "DU/2022/2642" => .obowiazujacy
  | "DU/2022/295" => .uchylony
  | "DU/2022/840" => .uchylony
  | "DU/2022/896" => .uchylony
  | "DU/2022/902" => .obowiazujacy
  | "DU/2023/1003" => .obowiazujacy
  | "DU/2023/1030" => .obowiazujacy
  | "DU/2023/1094" => .uchylony
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1114" => .obowiazujacy
  | "DU/2023/1193" => .obowiazujacy
  | "DU/2023/120" => .uchylony
  | "DU/2023/122" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/1336" => .uchylony
  | "DU/2023/1356" => .uchylony
  | "DU/2023/1385" => .uchylony
  | "DU/2023/1394" => .obowiazujacy
  | "DU/2023/1407" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1463" => .obowiazujacy
  | "DU/2023/1478" => .uchylony
  | "DU/2023/1489" => .obowiazujacy
  | "DU/2023/151" => .uchylony
  | "DU/2023/162" => .uchylony
  | "DU/2023/259" => .uchylony
  | "DU/2023/261" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/344" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/553" => .obowiazujacy
  | "DU/2023/595" => .obowiazujacy
  | "DU/2023/602" => .uchylony
  | "DU/2023/633" => .uchylony
  | "DU/2023/645" => .uchylony
  | "DU/2023/646" => .uchylony
  | "DU/2023/682" => .uchylony
  | "DU/2023/739" => .obowiazujacy
  | "DU/2023/756" => .uchylony
  | "DU/2023/760" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | "DU/2023/892" => .uchylony
  | "DU/2023/951" => .obowiazujacy
  | "DU/2023/960" => .uchylony
  | "DU/2023/967" => .obowiazujacy
  | "DU/2023/979" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2022/1846"⟩, ⟨3, "DU/2022/2185"⟩, ⟨3, "DU/2023/803"⟩, ⟨3, "DU/1989/163"⟩, ⟨12, "DU/2022/1812"⟩, ⟨12, "DU/2022/1933"⟩, ⟨12, "DU/2022/2185"⟩, ⟨12, "DU/2023/412"⟩, ⟨12, "DU/2023/825"⟩, ⟨12, "DU/2019/2019"⟩, ⟨13, "DU/2023/1113"⟩, ⟨13, "DU/2023/1463"⟩, ⟨13, "DU/1997/741"⟩, ⟨14, "DU/2019/2019"⟩, ⟨15, "DU/1997/741"⟩, ⟨28, "DU/2023/1030"⟩, ⟨28, "DU/2010/1228"⟩, ⟨30, "DU/2019/2019"⟩, ⟨37, "DU/2010/1228"⟩, ⟨38, "DU/2019/2019"⟩, ⟨41, "DU/2019/2019"⟩, ⟨43, "DU/2010/1228"⟩, ⟨45, "DU/2010/1228"⟩, ⟨46, "DU/2019/2019"⟩, ⟨53, "DU/2019/2019"⟩, ⟨67, "DU/2022/902"⟩, ⟨67, "DU/2001/1198"⟩, ⟨68, "DU/2019/2019"⟩, ⟨81, "DU/2023/803"⟩, ⟨81, "DU/1960/168"⟩, ⟨82, "DU/1960/168"⟩, ⟨83, "DU/1960/168"⟩, ⟨99, "DU/1997/741"⟩, ⟨110, "DU/2023/1113"⟩, ⟨110, "DU/2008/1227"⟩, ⟨114, "DU/2005/1399"⟩, ⟨115, "DU/2011/981"⟩, ⟨116, "DU/2023/967"⟩, ⟨116, "DU/2023/1463"⟩, ⟨116, "DU/1991/444"⟩, ⟨116, "DU/1991/464"⟩, ⟨118, "DU/2023/951"⟩, ⟨118, "DU/2003/1568"⟩, ⟨120, "DU/2022/1715"⟩, ⟨120, "DU/2022/1846"⟩, ⟨120, "DU/2022/2185"⟩, ⟨120, "DU/2022/2642"⟩, ⟨120, "DU/2023/1489"⟩, ⟨120, "DU/2002/1112"⟩, ⟨121, "DU/2002/1112"⟩, ⟨122, "DU/2023/967"⟩, ⟨122, "DU/2023/1003"⟩, ⟨122, "DU/2003/789"⟩, ⟨123, "DU/2023/760"⟩, ⟨123, "DU/2023/1193"⟩, ⟨123, "DU/1985/60"⟩, ⟨125, "DU/2004/880"⟩, ⟨126, "DU/2017/1566"⟩, ⟨127, "DU/1995/78"⟩, ⟨127, "DU/2017/1566"⟩, ⟨129, "DU/1989/163"⟩, ⟨130, "DU/1989/163"⟩, ⟨131, "DU/1991/131"⟩, ⟨132, "DU/2023/1114"⟩, ⟨132, "DU/2023/1489"⟩, ⟨132, "DU/1990/461"⟩, ⟨133, "DU/2023/261"⟩, ⟨133, "DU/1997/44"⟩, ⟨134, "DU/1991/131"⟩, ⟨135, "DU/1991/131"⟩, ⟨135, "DU/2021/234"⟩, ⟨136, "DU/1991/131"⟩, ⟨138, "DU/2023/1113"⟩, ⟨138, "DU/2018/1089"⟩, ⟨139, "DU/2004/880"⟩, ⟨140, "DU/1985/60"⟩, ⟨162, "DU/1997/741"⟩, ⟨164, "DU/2003/717"⟩, ⟨197, "DU/2003/717"⟩, ⟨212, "DU/2008/1227"⟩, ⟨219, "DU/2018/1089"⟩, ⟨220, "DU/2018/1089"⟩, ⟨221, "DU/2009/340"⟩, ⟨222, "DU/2003/721"⟩, ⟨229, "DU/2023/553"⟩, ⟨229, "DU/2023/967"⟩, ⟨229, "DU/1994/414"⟩, ⟨236, "DU/2018/1089"⟩, ⟨237, "DU/1997/348"⟩, ⟨238, "DU/2023/295"⟩, ⟨238, "DU/1994/591"⟩, ⟨238, "DU/2007/590"⟩, ⟨238, "DU/2010/404"⟩, ⟨240, "DU/2023/326"⟩, ⟨240, "DU/2023/412"⟩, ⟨240, "DU/2023/595"⟩, ⟨240, "DU/2003/592"⟩, ⟨245, "DU/1997/741"⟩, ⟨246, "DU/2022/1933"⟩, ⟨246, "DU/2022/2042"⟩, ⟨246, "DU/2012/1529"⟩, ⟨248, "DU/2022/2337"⟩, ⟨248, "DU/2022/2339"⟩, ⟨248, "DU/2023/326"⟩, ⟨248, "DU/2023/1285"⟩, ⟨248, "DU/1964/93"⟩, ⟨252, "DU/2022/1488"⟩, ⟨252, "DU/2022/2280"⟩, ⟨252, "DU/2022/2436"⟩, ⟨252, "DU/2023/739"⟩, ⟨252, "DU/2023/825"⟩, ⟨252, "DU/2000/1037"⟩, ⟨254, "DU/2023/825"⟩, ⟨254, "DU/2005/1538"⟩, ⟨258, "DU/1994/591"⟩, ⟨258, "DU/2007/590"⟩, ⟨259, "DU/2003/592"⟩, ⟨260, "DU/2018/1089"⟩, ⟨261, "DU/1993/211"⟩, ⟨263, "DU/1964/93"⟩, ⟨272, "DU/2000/1037"⟩, ⟨273, "DU/1997/741"⟩, ⟨276, "DU/1997/741"⟩, ⟨277, "DU/1964/93"⟩, ⟨281, "DU/2003/592"⟩, ⟨283, "DU/2023/825"⟩, ⟨283, "DU/2005/1539"⟩, ⟨283, "DU/1997/741"⟩, ⟨286, "DU/1997/741"⟩, ⟨287, "DU/1964/93"⟩, ⟨293, "DU/1997/741"⟩, ⟨299, "DU/1997/741"⟩, ⟨311, "DU/1997/741"⟩, ⟨313, "DU/1997/741"⟩, ⟨315, "DU/1997/741"⟩, ⟨318, "DU/2003/717"⟩, ⟨319, "DU/2023/28"⟩, ⟨319, "DU/2015/1777"⟩, ⟨326, "DU/2003/1568"⟩, ⟨327, "DU/2004/880"⟩, ⟨328, "DU/2004/880"⟩, ⟨330, "DU/1995/78"⟩, ⟨332, "DU/1994/414"⟩, ⟨337, "DU/1994/414"⟩, ⟨338, "DU/1994/414"⟩, ⟨341, "DU/1994/414"⟩, ⟨347, "DU/2004/880"⟩, ⟨348, "DU/2004/880"⟩, ⟨352, "DU/1997/741"⟩, ⟨362, "DU/1997/741"⟩, ⟨364, "DU/1991/444"⟩, ⟨365, "DU/1991/444"⟩, ⟨369, "DU/1991/444"⟩, ⟨371, "DU/2017/1566"⟩, ⟨373, "DU/2017/1566"⟩, ⟨381, "DU/2017/1566"⟩, ⟨383, "DU/2017/1566"⟩, ⟨385, "DU/1994/414"⟩, ⟨391, "DU/2017/1566"⟩, ⟨394, "DU/2017/1566"⟩, ⟨395, "DU/2017/1566"⟩, ⟨400, "DU/2008/1227"⟩, ⟨407, "DU/2008/1227"⟩, ⟨413, "DU/1989/163"⟩, ⟨432, "DU/2008/1227"⟩, ⟨436, "DU/2011/981"⟩, ⟨441, "DU/1997/741"⟩, ⟨444, "DU/1997/348"⟩, ⟨446, "DU/1997/348"⟩, ⟨447, "DU/1997/348"⟩, ⟨470, "DU/1966/151"⟩, ⟨473, "DU/1997/741"⟩, ⟨474, "DU/2022/1933"⟩, ⟨474, "DU/2022/2581"⟩, ⟨474, "DU/2023/1394"⟩, ⟨480, "DU/1960/168"⟩, ⟨484, "DU/1960/168"⟩, ⟨489, "DU/1964/296"⟩, ⟨491, "DU/1960/168"⟩, ⟨496, "DU/1994/414"⟩, ⟨500, "DU/2023/803"⟩, ⟨500, "DU/2002/1270"⟩, ⟨505, "DU/2008/1227"⟩, ⟨506, "DU/2008/1227"⟩, ⟨507, "DU/2008/1227"⟩, ⟨510, "DU/1960/168"⟩, ⟨511, "DU/1960/168"⟩, ⟨513, "DU/1960/168"⟩, ⟨514, "DU/1960/168"⟩, ⟨517, "DU/2008/1227"⟩, ⟨535, "DU/2023/1113"⟩, ⟨535, "DU/2008/1227"⟩, ⟨537, "DU/2019/630"⟩, ⟨550, "DU/2023/1273"⟩, ⟨550, "DU/2023/1407"⟩, ⟨550, "DU/2023/1429"⟩, ⟨550, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2021/1990"⟩, ⟨12, "DU/2022/1710"⟩, ⟨13, "DU/2023/344"⟩, ⟨28, "DU/2023/756"⟩, ⟨81, "DU/2023/775"⟩, ⟨110, "DU/2023/1094"⟩, ⟨114, "DU/2023/151"⟩, ⟨115, "DU/2023/633"⟩, ⟨116, "DU/2023/1356"⟩, ⟨116, "DU/2022/2329"⟩, ⟨118, "DU/2022/840"⟩, ⟨120, "DU/2022/1235"⟩, ⟨122, "DU/2023/602"⟩, ⟨123, "DU/2023/645"⟩, ⟨125, "DU/2023/1336"⟩, ⟨126, "DU/2023/1478"⟩, ⟨127, "DU/2022/2409"⟩, ⟨131, "DU/2023/960"⟩, ⟨132, "DU/2022/295"⟩, ⟨133, "DU/2022/1624"⟩, ⟨134, "DU/2023/1385"⟩, ⟨138, "DU/2023/892"⟩, ⟨221, "DU/2023/979"⟩, ⟨222, "DU/2023/162"⟩, ⟨229, "DU/2023/682"⟩, ⟨237, "DU/2022/1385"⟩, ⟨238, "DU/2023/120"⟩, ⟨238, "DU/2023/122"⟩, ⟨238, "DU/2020/2173"⟩, ⟨240, "DU/2022/2569"⟩, ⟨246, "DU/2022/896"⟩, ⟨248, "DU/2022/1360"⟩, ⟨252, "DU/2022/1467"⟩, ⟨254, "DU/2023/646"⟩, ⟨261, "DU/2022/1233"⟩, ⟨283, "DU/2022/2554"⟩, ⟨319, "DU/2021/485"⟩, ⟨474, "DU/2022/1648"⟩, ⟨474, "DU/2004/1800"⟩, ⟨489, "DU/2021/1805"⟩, ⟨500, "DU/2023/259"⟩, ⟨535, "DU/2023/1094"⟩, ⟨550, "DU/2023/1270"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1501
