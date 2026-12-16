import PlLaw.Ext

/-! DU/1982/19: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_19
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1972/114" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
  | "DU/1997/1080" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2024/1871" => .obowiazujacy
  | "DU/2025/1160" => .obowiazujacy
  | "DU/2025/1661" => .obowiazujacy
  | "DU/2025/1792" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2026/187" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2017/59"⟩, ⟨3, "DU/2022/1700"⟩, ⟨14, "DU/2017/59"⟩, ⟨15, "DU/2017/59"⟩, ⟨22, "DU/1991/234"⟩, ⟨39, "DU/2018/1668"⟩, ⟨40, "DU/2017/59"⟩, ⟨72, "DU/1991/234"⟩, ⟨115, "DU/1960/168"⟩, ⟨242, "DU/1960/168"⟩, ⟨269, "DU/1991/234"⟩, ⟨300, "DU/2026/187"⟩, ⟨492, "DU/2005/565"⟩, ⟨677, "DU/1960/168"⟩, ⟨714, "DU/2026/187"⟩, ⟨715, "DU/2026/187"⟩, ⟨716, "DU/2026/187"⟩, ⟨717, "DU/2026/187"⟩, ⟨718, "DU/2026/187"⟩, ⟨722, "DU/1998/1118"⟩, ⟨726, "DU/1998/1118"⟩, ⟨739, "DU/1974/141"⟩, ⟨744, "DU/1974/141"⟩, ⟨746, "DU/1998/1118"⟩, ⟨753, "DU/2023/1234"⟩, ⟨759, "DU/2011/814"⟩, ⟨761, "DU/2011/814"⟩, ⟨875, "DU/2026/187"⟩, ⟨901, "DU/2026/187"⟩, ⟨953, "DU/1992/428"⟩, ⟨958, "DU/2008/1505"⟩, ⟨985, "DU/2025/1661"⟩, ⟨995, "DU/2026/187"⟩, ⟨1041, "DU/1997/776"⟩, ⟨1047, "DU/1974/141"⟩, ⟨1059, "DU/2017/59"⟩, ⟨1088, "DU/1997/1080"⟩, ⟨1135, "DU/1997/553"⟩, ⟨1188, "DU/1974/141"⟩, ⟨1195, "DU/1974/141"⟩, ⟨1218, "DU/1974/141"⟩, ⟨1228, "DU/2015/1240"⟩, ⟨1246, "DU/2017/59"⟩, ⟨1252, "DU/2006/1658"⟩, ⟨1257, "DU/1974/141"⟩, ⟨1261, "DU/2025/620"⟩, ⟨1290, "DU/1997/593"⟩, ⟨1290, "DU/1974/141"⟩, ⟨1303, "DU/2004/2135"⟩, ⟨1312, "DU/1974/141"⟩, ⟨1338, "DU/2009/206"⟩, ⟨1353, "DU/2015/1240"⟩, ⟨1356, "DU/2015/1240"⟩, ⟨1412, "DU/1974/141"⟩, ⟨1432, "DU/1974/141"⟩, ⟨1478, "DU/1960/168"⟩, ⟨1490, "DU/1974/141"⟩, ⟨1514, "DU/1964/296"⟩, ⟨1605, "DU/2016/65"⟩, ⟨1618, "DU/2005/565"⟩, ⟨1642, "DU/2005/565"⟩, ⟨1654, "DU/2017/60"⟩, ⟨1658, "DU/1998/1118"⟩, ⟨1661, "DU/1998/1118"⟩, ⟨1663, "DU/1998/1118"⟩, ⟨1665, "DU/1998/1118"⟩, ⟨1669, "DU/1991/425"⟩, ⟨1669, "DU/1998/1118"⟩, ⟨1669, "DU/1998/887"⟩, ⟨1670, "DU/1998/1118"⟩, ⟨1671, "DU/1998/1118"⟩, ⟨1673, "DU/1998/1118"⟩, ⟨1674, "DU/1998/1118"⟩, ⟨1676, "DU/1998/1118"⟩, ⟨1705, "DU/1974/141"⟩, ⟨1717, "DU/2011/814"⟩, ⟨1721, "DU/2017/59"⟩, ⟨1722, "DU/2011/814"⟩, ⟨1722, "DU/2017/59"⟩, ⟨1723, "DU/2017/59"⟩, ⟨1725, "DU/2017/2203"⟩, ⟨1727, "DU/2017/2203"⟩, ⟨1729, "DU/2017/2203"⟩, ⟨1734, "DU/2011/814"⟩, ⟨1735, "DU/2017/2203"⟩, ⟨1737, "DU/2011/814"⟩, ⟨1739, "DU/2017/2203"⟩, ⟨1747, "DU/2017/2203"⟩, ⟨1748, "DU/2011/814"⟩, ⟨1750, "DU/2017/2203"⟩, ⟨1751, "DU/2017/2203"⟩, ⟨1752, "DU/2017/59"⟩, ⟨1786, "DU/2025/1160"⟩, ⟨1800, "DU/2026/187"⟩, ⟨1811, "DU/2023/1234"⟩, ⟨1822, "DU/2025/1849"⟩, ⟨1825, "DU/2025/1661"⟩, ⟨1830, "DU/2025/1189"⟩, ⟨1848, "DU/2024/1871"⟩, ⟨1852, "DU/2025/620"⟩, ⟨1868, "DU/2018/2245"⟩, ⟨1869, "DU/2025/1792"⟩, ⟨1870, "DU/2025/1188"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1723, "DU/2003/1966"⟩, ⟨1781, "DU/1972/114"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_19
