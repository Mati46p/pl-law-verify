import PlLaw.Ext

/-! DU/1997/741: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_741
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1945/96" => .uchylony
  | "DU/1945/97" => .uchylony
  | "DU/1946/17" => .obowiazujacy
  | "DU/1948/240" => .uchylony
  | "DU/1958/138" => .uchylony
  | "DU/1958/70" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1961/159" => .uchylony
  | "DU/1961/30" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1972/192" => .uchylony
  | "DU/1982/80" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/1990/36" => .obowiazujacy
  | "DU/1990/464" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1994/201" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/1219" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2011/789" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2015/1265" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/820" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1589" => .obowiazujacy
  | "DU/2019/1924" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/1551" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1463" => .obowiazujacy
  | "DU/2023/1906" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2025/1080" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1920/178"⟩, ⟨13, "DU/1982/80"⟩, ⟨14, "DU/1991/444"⟩, ⟨15, "DU/1991/464"⟩, ⟨16, "DU/1994/627"⟩, ⟨19, "DU/2017/1566"⟩, ⟨20, "DU/2002/1112"⟩, ⟨21, "DU/2003/789"⟩, ⟨22, "DU/2003/721"⟩, ⟨23, "DU/2009/340"⟩, ⟨24, "DU/2010/963"⟩, ⟨25, "DU/2015/1322"⟩, ⟨26, "DU/2017/1529"⟩, ⟨57, "DU/2024/1221"⟩, ⟨58, "DU/2018/646"⟩, ⟨74, "DU/2015/478"⟩, ⟨76, "DU/2021/234"⟩, ⟨77, "DU/2023/1113"⟩, ⟨80, "DU/2018/1668"⟩, ⟨81, "DU/2012/1529"⟩, ⟨93, "DU/1960/168"⟩, ⟨110, "DU/2009/1240"⟩, ⟨116, "DU/2009/100"⟩, ⟨146, "DU/2011/981"⟩, ⟨160, "DU/2017/1566"⟩, ⟨263, "DU/1964/93"⟩, ⟨278, "DU/1964/93"⟩, ⟨283, "DU/1964/93"⟩, ⟨293, "DU/1960/168"⟩, ⟨317, "DU/1994/388"⟩, ⟨333, "DU/2009/100"⟩, ⟨335, "DU/2007/1219"⟩, ⟨336, "DU/2011/789"⟩, ⟨337, "DU/2009/700"⟩, ⟨338, "DU/2015/1265"⟩, ⟨339, "DU/2017/820"⟩, ⟨341, "DU/2018/1089"⟩, ⟨342, "DU/2019/2019"⟩, ⟨343, "DU/2019/1589"⟩, ⟨344, "DU/2019/1924"⟩, ⟨345, "DU/2023/1906"⟩, ⟨346, "DU/2025/1080"⟩, ⟨358, "DU/2014/40"⟩, ⟨457, "DU/1964/93"⟩, ⟨468, "DU/1991/464"⟩, ⟨478, "DU/1964/93"⟩, ⟨574, "DU/2014/40"⟩, ⟨583, "DU/2015/1777"⟩, ⟨604, "DU/2009/100"⟩, ⟨606, "DU/2009/100"⟩, ⟨607, "DU/1964/93"⟩, ⟨674, "DU/1998/1118"⟩, ⟨691, "DU/1960/168"⟩, ⟨697, "DU/1960/168"⟩, ⟨702, "DU/1960/168"⟩, ⟨789, "DU/2009/340"⟩, ⟨789, "DU/2018/1089"⟩, ⟨790, "DU/2010/963"⟩, ⟨791, "DU/2021/1551"⟩, ⟨792, "DU/2023/1906"⟩, ⟨815, "DU/1964/93"⟩, ⟨816, "DU/1994/388"⟩, ⟨827, "DU/1960/168"⟩, ⟨838, "DU/1997/926"⟩, ⟨839, "DU/2009/1240"⟩, ⟨900, "DU/1997/926"⟩, ⟨901, "DU/2009/1240"⟩, ⟨916, "DU/2015/1777"⟩, ⟨917, "DU/2015/1777"⟩, ⟨927, "DU/2009/100"⟩, ⟨928, "DU/2009/340"⟩, ⟨928, "DU/2018/1089"⟩, ⟨929, "DU/2010/963"⟩, ⟨930, "DU/2017/1529"⟩, ⟨1004, "DU/1960/168"⟩, ⟨1007, "DU/1960/168"⟩, ⟨1015, "DU/1960/168"⟩, ⟨1023, "DU/1960/168"⟩, ⟨1032, "DU/1960/168"⟩, ⟨1040, "DU/1960/168"⟩, ⟨1099, "DU/1964/93"⟩, ⟨1161, "DU/1964/93"⟩, ⟨1164, "DU/1960/168"⟩, ⟨1179, "DU/2015/1777"⟩, ⟨1186, "DU/1964/93"⟩, ⟨1189, "DU/2009/1240"⟩, ⟨1242, "DU/2009/1240"⟩, ⟨1250, "DU/1960/168"⟩, ⟨1352, "DU/2018/649"⟩, ⟨1354, "DU/1960/168"⟩, ⟨1363, "DU/1998/1118"⟩, ⟨1370, "DU/2005/565"⟩, ⟨1413, "DU/2018/723"⟩, ⟨1420, "DU/2018/649"⟩, ⟨1460, "DU/2018/649"⟩, ⟨1468, "DU/2018/1089"⟩, ⟨1480, "DU/1998/1118"⟩, ⟨1487, "DU/2016/65"⟩, ⟨1500, "DU/2023/1234"⟩, ⟨1502, "DU/2010/1131"⟩, ⟨1531, "DU/2018/649"⟩, ⟨1550, "DU/1960/168"⟩, ⟨1551, "DU/1960/168"⟩, ⟨1575, "DU/2018/649"⟩, ⟨1583, "DU/1998/1118"⟩, ⟨1591, "DU/1998/1118"⟩, ⟨1592, "DU/1998/1118"⟩, ⟨1593, "DU/1998/1118"⟩, ⟨1595, "DU/2023/1463"⟩, ⟨1599, "DU/1997/44"⟩, ⟨1600, "DU/2014/40"⟩, ⟨1611, "DU/2023/1463"⟩, ⟨1614, "DU/2023/1463"⟩, ⟨1615, "DU/2023/1463"⟩, ⟨1622, "DU/2014/1863"⟩, ⟨1632, "DU/1989/11"⟩, ⟨1638, "DU/1964/93"⟩, ⟨1648, "DU/1996/561"⟩, ⟨1655, "DU/1991/493"⟩, ⟨1670, "DU/1990/36"⟩, ⟨1721, "DU/2001/733"⟩, ⟨1723, "DU/2004/880"⟩, ⟨1755, "DU/1946/17"⟩, ⟨1785, "DU/1990/191"⟩, ⟨1794, "DU/1989/163"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨681, "DU/1961/159"⟩, ⟨1635, "DU/1990/464"⟩, ⟨1652, "DU/1994/201"⟩, ⟨1746, "DU/1958/70"⟩, ⟨1746, "DU/1958/138"⟩, ⟨1746, "DU/1961/30"⟩, ⟨1746, "DU/1961/159"⟩, ⟨1746, "DU/1972/192"⟩, ⟨1748, "DU/1948/240"⟩, ⟨1750, "DU/1985/99"⟩, ⟨1753, "DU/1945/96"⟩, ⟨1754, "DU/1945/97"⟩, ⟨1758, "DU/1961/159"⟩, ⟨1810, "DU/1985/99"⟩, ⟨1811, "DU/1990/464"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_741
