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
  | "DU/2018/1496" => .uchylony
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
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1906" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1717" => .obowiazujacy
  | "DU/2024/1881" => .obowiazujacy
  | "DU/2025/1077" => .obowiazujacy
  | "DU/2025/1080" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1920/178"⟩, ⟨13, "DU/1982/80"⟩, ⟨14, "DU/1991/444"⟩, ⟨15, "DU/1991/464"⟩, ⟨16, "DU/1994/627"⟩, ⟨19, "DU/2017/1566"⟩, ⟨20, "DU/2002/1112"⟩, ⟨21, "DU/2003/789"⟩, ⟨22, "DU/2003/721"⟩, ⟨23, "DU/2009/340"⟩, ⟨24, "DU/2010/963"⟩, ⟨25, "DU/2015/1322"⟩, ⟨26, "DU/2017/1529"⟩, ⟨56, "DU/2024/1221"⟩, ⟨57, "DU/2018/646"⟩, ⟨72, "DU/2015/478"⟩, ⟨74, "DU/2021/234"⟩, ⟨75, "DU/2023/1113"⟩, ⟨78, "DU/2018/1668"⟩, ⟨79, "DU/2012/1529"⟩, ⟨91, "DU/1960/168"⟩, ⟨107, "DU/2009/1240"⟩, ⟨113, "DU/2009/100"⟩, ⟨143, "DU/2011/981"⟩, ⟨157, "DU/2017/1566"⟩, ⟨261, "DU/1964/93"⟩, ⟨276, "DU/1964/93"⟩, ⟨281, "DU/1964/93"⟩, ⟨291, "DU/1960/168"⟩, ⟨315, "DU/1994/388"⟩, ⟨331, "DU/2009/100"⟩, ⟨333, "DU/2007/1219"⟩, ⟨334, "DU/2011/789"⟩, ⟨335, "DU/2009/700"⟩, ⟨336, "DU/2015/1265"⟩, ⟨337, "DU/2017/820"⟩, ⟨339, "DU/2018/1089"⟩, ⟨340, "DU/2019/2019"⟩, ⟨341, "DU/2019/1589"⟩, ⟨342, "DU/2019/1924"⟩, ⟨343, "DU/2023/1906"⟩, ⟨343, "DU/2025/1080"⟩, ⟨355, "DU/2014/40"⟩, ⟨454, "DU/1964/93"⟩, ⟨465, "DU/1991/464"⟩, ⟨475, "DU/1964/93"⟩, ⟨573, "DU/2014/40"⟩, ⟨582, "DU/2015/1777"⟩, ⟨603, "DU/2009/100"⟩, ⟨605, "DU/2009/100"⟩, ⟨606, "DU/1964/93"⟩, ⟨672, "DU/1998/1118"⟩, ⟨689, "DU/1960/168"⟩, ⟨695, "DU/1960/168"⟩, ⟨700, "DU/1960/168"⟩, ⟨788, "DU/2009/340"⟩, ⟨788, "DU/2018/1089"⟩, ⟨789, "DU/2010/963"⟩, ⟨790, "DU/2021/1551"⟩, ⟨791, "DU/2023/1906"⟩, ⟨814, "DU/1964/93"⟩, ⟨815, "DU/1994/388"⟩, ⟨826, "DU/1960/168"⟩, ⟨837, "DU/1997/926"⟩, ⟨838, "DU/2009/1240"⟩, ⟨899, "DU/1997/926"⟩, ⟨900, "DU/2009/1240"⟩, ⟨915, "DU/2015/1777"⟩, ⟨916, "DU/2015/1777"⟩, ⟨926, "DU/2009/100"⟩, ⟨927, "DU/2009/340"⟩, ⟨927, "DU/2018/1089"⟩, ⟨928, "DU/2010/963"⟩, ⟨1003, "DU/1960/168"⟩, ⟨1006, "DU/1960/168"⟩, ⟨1014, "DU/1960/168"⟩, ⟨1022, "DU/1960/168"⟩, ⟨1031, "DU/1960/168"⟩, ⟨1039, "DU/1960/168"⟩, ⟨1099, "DU/1964/93"⟩, ⟨1160, "DU/1964/93"⟩, ⟨1163, "DU/1960/168"⟩, ⟨1178, "DU/2015/1777"⟩, ⟨1185, "DU/1964/93"⟩, ⟨1188, "DU/2009/1240"⟩, ⟨1241, "DU/2009/1240"⟩, ⟨1249, "DU/1960/168"⟩, ⟨1351, "DU/2018/649"⟩, ⟨1353, "DU/1960/168"⟩, ⟨1362, "DU/1998/1118"⟩, ⟨1369, "DU/2005/565"⟩, ⟨1412, "DU/2018/723"⟩, ⟨1419, "DU/2018/649"⟩, ⟨1460, "DU/2018/649"⟩, ⟨1468, "DU/2018/1089"⟩, ⟨1480, "DU/1998/1118"⟩, ⟨1487, "DU/2016/65"⟩, ⟨1498, "DU/2023/1234"⟩, ⟨1498, "DU/2010/1131"⟩, ⟨1527, "DU/2018/649"⟩, ⟨1546, "DU/1960/168"⟩, ⟨1547, "DU/1960/168"⟩, ⟨1568, "DU/2018/649"⟩, ⟨1577, "DU/1998/1118"⟩, ⟨1585, "DU/1998/1118"⟩, ⟨1587, "DU/1998/1118"⟩, ⟨1589, "DU/2023/1463"⟩, ⟨1593, "DU/1997/44"⟩, ⟨1594, "DU/2014/40"⟩, ⟨1605, "DU/2023/1463"⟩, ⟨1608, "DU/2023/1463"⟩, ⟨1609, "DU/2023/1463"⟩, ⟨1616, "DU/2014/1863"⟩, ⟨1626, "DU/1989/11"⟩, ⟨1632, "DU/1964/93"⟩, ⟨1642, "DU/1996/561"⟩, ⟨1649, "DU/1991/493"⟩, ⟨1663, "DU/1990/36"⟩, ⟨1714, "DU/2001/733"⟩, ⟨1716, "DU/2004/880"⟩, ⟨1747, "DU/1946/17"⟩, ⟨1777, "DU/1990/191"⟩, ⟨1786, "DU/1989/163"⟩, ⟨1799, "DU/2024/1222"⟩, ⟨1800, "DU/2024/1881"⟩, ⟨1802, "DU/2024/1717"⟩, ⟨1804, "DU/2025/1080"⟩, ⟨1807, "DU/2023/1688"⟩, ⟨1811, "DU/2025/1077"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨656, "DU/2018/1496"⟩, ⟨679, "DU/1961/159"⟩, ⟨1629, "DU/1990/464"⟩, ⟨1646, "DU/1994/201"⟩, ⟨1738, "DU/1958/70"⟩, ⟨1738, "DU/1958/138"⟩, ⟨1738, "DU/1961/30"⟩, ⟨1738, "DU/1961/159"⟩, ⟨1738, "DU/1972/192"⟩, ⟨1740, "DU/1948/240"⟩, ⟨1742, "DU/1985/99"⟩, ⟨1745, "DU/1945/96"⟩, ⟨1746, "DU/1945/97"⟩, ⟨1750, "DU/1961/159"⟩, ⟨1796, "DU/1985/99"⟩, ⟨1797, "DU/1990/464"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_741
