import PlLaw.Ext

/-! DU/2011/151: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_151
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/763" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2011/1243" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2015/541" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/957" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/1002" => .obowiazujacy
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2024/1544" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1997/602"⟩, ⟨19, "DU/2001/1371"⟩, ⟨61, "DU/1997/557"⟩, ⟨118, "DU/1997/602"⟩, ⟨156, "DU/2001/1371"⟩, ⟨159, "DU/2001/1371"⟩, ⟨169, "DU/2023/1234"⟩, ⟨170, "DU/2023/1234"⟩, ⟨196, "DU/2023/1234"⟩, ⟨252, "DU/2001/1371"⟩, ⟨266, "DU/1997/602"⟩, ⟨289, "DU/2001/1371"⟩, ⟨291, "DU/2001/1371"⟩, ⟨298, "DU/2001/1371"⟩, ⟨299, "DU/2001/1371"⟩, ⟨302, "DU/2001/1371"⟩, ⟨304, "DU/2001/1371"⟩, ⟨307, "DU/2001/1371"⟩, ⟨311, "DU/2001/1371"⟩, ⟨312, "DU/2001/1371"⟩, ⟨348, "DU/2023/1234"⟩, ⟨353, "DU/1997/553"⟩, ⟨392, "DU/2017/59"⟩, ⟨393, "DU/2017/59"⟩, ⟨394, "DU/2017/59"⟩, ⟨398, "DU/2017/59"⟩, ⟨399, "DU/2017/59"⟩, ⟨445, "DU/1997/602"⟩, ⟨446, "DU/1997/602"⟩, ⟨459, "DU/2021/2490"⟩, ⟨461, "DU/2017/59"⟩, ⟨465, "DU/2017/59"⟩, ⟨466, "DU/2006/1410"⟩, ⟨513, "DU/2018/646"⟩, ⟨599, "DU/1982/19"⟩, ⟨599, "DU/2017/59"⟩, ⟨693, "DU/1974/141"⟩, ⟨694, "DU/1974/141"⟩, ⟨804, "DU/2001/1198"⟩, ⟨831, "DU/2017/59"⟩, ⟨832, "DU/1982/19"⟩, ⟨862, "DU/1960/168"⟩, ⟨932, "DU/2017/59"⟩, ⟨942, "DU/2017/59"⟩, ⟨1007, "DU/2005/565"⟩, ⟨1008, "DU/2001/1198"⟩, ⟨1065, "DU/2011/1243"⟩, ⟨1075, "DU/1960/168"⟩, ⟨1081, "DU/2001/1371"⟩, ⟨1096, "DU/2019/2019"⟩, ⟨1101, "DU/1997/926"⟩, ⟨1102, "DU/1966/151"⟩, ⟨1198, "DU/1997/679"⟩, ⟨1220, "DU/2001/1198"⟩, ⟨1274, "DU/2001/1371"⟩, ⟨1343, "DU/2017/59"⟩, ⟨1344, "DU/2017/59"⟩, ⟨1348, "DU/1997/593"⟩, ⟨1349, "DU/2001/1371"⟩, ⟨1361, "DU/1974/141"⟩, ⟨1375, "DU/1997/602"⟩, ⟨1389, "DU/1974/141"⟩, ⟨1390, "DU/1974/141"⟩, ⟨1392, "DU/2017/59"⟩, ⟨1394, "DU/1997/602"⟩, ⟨1399, "DU/1974/141"⟩, ⟨1462, "DU/2017/59"⟩, ⟨1463, "DU/2017/59"⟩, ⟨1475, "DU/2001/1371"⟩, ⟨1482, "DU/1974/141"⟩, ⟨1486, "DU/2017/59"⟩, ⟨1490, "DU/1997/602"⟩, ⟨1492, "DU/1974/141"⟩, ⟨1501, "DU/2018/646"⟩, ⟨1552, "DU/1997/602"⟩, ⟨1559, "DU/2001/763"⟩, ⟨1606, "DU/2001/763"⟩, ⟨1654, "DU/2001/1371"⟩, ⟨1669, "DU/1971/114"⟩, ⟨1670, "DU/1971/114"⟩, ⟨1671, "DU/1997/602"⟩, ⟨1672, "DU/1997/602"⟩, ⟨1673, "DU/1997/602"⟩, ⟨1723, "DU/2001/1148"⟩, ⟨1790, "DU/2011/13"⟩, ⟨1803, "DU/1997/602"⟩, ⟨1804, "DU/1997/602"⟩, ⟨1805, "DU/1960/168"⟩, ⟨1810, "DU/1997/602"⟩, ⟨1811, "DU/1997/602"⟩, ⟨1813, "DU/1997/602"⟩, ⟨1814, "DU/1997/602"⟩, ⟨1837, "DU/1997/602"⟩, ⟨1838, "DU/2015/541"⟩, ⟨1838, "DU/2007/1378"⟩, ⟨1929, "DU/1997/740"⟩, ⟨1951, "DU/2001/1371"⟩, ⟨1959, "DU/2018/646"⟩, ⟨2110, "DU/2001/1198"⟩, ⟨2158, "DU/1997/602"⟩, ⟨2159, "DU/1997/602"⟩, ⟨2160, "DU/1997/602"⟩, ⟨2170, "DU/1997/602"⟩, ⟨2172, "DU/1997/602"⟩, ⟨2177, "DU/1997/602"⟩, ⟨2179, "DU/1997/602"⟩, ⟨2183, "DU/1997/602"⟩, ⟨2184, "DU/1997/602"⟩, ⟨2188, "DU/1997/602"⟩, ⟨2192, "DU/1997/602"⟩, ⟨2194, "DU/1997/602"⟩, ⟨2196, "DU/1997/602"⟩, ⟨2197, "DU/1997/602"⟩, ⟨2198, "DU/1997/602"⟩, ⟨2201, "DU/1997/602"⟩, ⟨2202, "DU/1997/602"⟩, ⟨2204, "DU/1997/602"⟩, ⟨2208, "DU/1997/602"⟩, ⟨2209, "DU/1997/602"⟩, ⟨2212, "DU/2017/59"⟩, ⟨2215, "DU/1997/602"⟩, ⟨2216, "DU/1997/602"⟩, ⟨2230, "DU/1997/602"⟩, ⟨2231, "DU/1997/602"⟩, ⟨2234, "DU/2018/957"⟩, ⟨2234, "DU/2021/2328"⟩, ⟨2235, "DU/2018/957"⟩, ⟨2235, "DU/2021/2328"⟩, ⟨2236, "DU/2018/957"⟩, ⟨2237, "DU/2018/957"⟩, ⟨2237, "DU/2021/2328"⟩, ⟨2239, "DU/1997/602"⟩, ⟨2249, "DU/2001/1371"⟩, ⟨2255, "DU/1997/602"⟩, ⟨2255, "DU/2018/957"⟩, ⟨2257, "DU/2022/1002"⟩, ⟨2257, "DU/2011/151"⟩, ⟨2259, "DU/2011/151"⟩, ⟨2260, "DU/2023/1234"⟩, ⟨2263, "DU/2023/1123"⟩, ⟨2263, "DU/2001/1371"⟩, ⟨2267, "DU/2025/769"⟩, ⟨2271, "DU/2011/151"⟩, ⟨2287, "DU/2018/957"⟩, ⟨2300, "DU/2024/1544"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_151
