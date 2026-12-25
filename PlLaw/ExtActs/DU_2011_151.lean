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
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/763" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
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
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2026/187" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1997/602"⟩, ⟨19, "DU/2001/1371"⟩, ⟨61, "DU/1997/557"⟩, ⟨118, "DU/1997/602"⟩, ⟨168, "DU/2001/1371"⟩, ⟨170, "DU/2001/1371"⟩, ⟨171, "DU/2001/1371"⟩, ⟨172, "DU/2001/1371"⟩, ⟨174, "DU/2001/1371"⟩, ⟨184, "DU/2023/1234"⟩, ⟨185, "DU/2023/1234"⟩, ⟨211, "DU/2023/1234"⟩, ⟨235, "DU/2011/151"⟩, ⟨274, "DU/2001/1371"⟩, ⟨288, "DU/1997/602"⟩, ⟨312, "DU/2001/1371"⟩, ⟨314, "DU/2001/1371"⟩, ⟨320, "DU/2001/1371"⟩, ⟨321, "DU/2001/1371"⟩, ⟨324, "DU/2001/1371"⟩, ⟨326, "DU/2001/1371"⟩, ⟨328, "DU/2001/1371"⟩, ⟨332, "DU/2001/1371"⟩, ⟨333, "DU/2001/1371"⟩, ⟨374, "DU/1997/553"⟩, ⟨414, "DU/2017/59"⟩, ⟨415, "DU/2017/59"⟩, ⟨416, "DU/2017/59"⟩, ⟨419, "DU/2017/59"⟩, ⟨420, "DU/2017/59"⟩, ⟨466, "DU/1997/602"⟩, ⟨467, "DU/1997/602"⟩, ⟨479, "DU/2017/59"⟩, ⟨481, "DU/2021/2490"⟩, ⟨483, "DU/2017/59"⟩, ⟨487, "DU/2017/59"⟩, ⟨488, "DU/2006/1410"⟩, ⟨536, "DU/2018/646"⟩, ⟨624, "DU/1982/19"⟩, ⟨720, "DU/1974/141"⟩, ⟨721, "DU/1974/141"⟩, ⟨831, "DU/2001/1198"⟩, ⟨858, "DU/2017/59"⟩, ⟨859, "DU/1982/19"⟩, ⟨890, "DU/1960/168"⟩, ⟨961, "DU/2017/59"⟩, ⟨971, "DU/2017/59"⟩, ⟨1038, "DU/2005/565"⟩, ⟨1040, "DU/2001/1198"⟩, ⟨1098, "DU/2011/1243"⟩, ⟨1108, "DU/1960/168"⟩, ⟨1114, "DU/2001/1371"⟩, ⟨1129, "DU/2019/2019"⟩, ⟨1134, "DU/1997/926"⟩, ⟨1135, "DU/1966/151"⟩, ⟨1253, "DU/2001/1198"⟩, ⟨1307, "DU/2001/1371"⟩, ⟨1382, "DU/2017/59"⟩, ⟨1383, "DU/2017/59"⟩, ⟨1387, "DU/1997/593"⟩, ⟨1388, "DU/2001/1371"⟩, ⟨1400, "DU/1974/141"⟩, ⟨1428, "DU/1974/141"⟩, ⟨1429, "DU/1974/141"⟩, ⟨1432, "DU/2017/59"⟩, ⟨1441, "DU/1974/141"⟩, ⟨1505, "DU/2017/59"⟩, ⟨1506, "DU/2017/59"⟩, ⟨1518, "DU/2001/1371"⟩, ⟨1525, "DU/1974/141"⟩, ⟨1529, "DU/2017/59"⟩, ⟨1535, "DU/1974/141"⟩, ⟨1544, "DU/2018/646"⟩, ⟨1602, "DU/2001/763"⟩, ⟨1602, "DU/2026/187"⟩, ⟨1649, "DU/2001/763"⟩, ⟨1699, "DU/2001/1371"⟩, ⟨1703, "DU/2023/1234"⟩, ⟨1714, "DU/2023/1234"⟩, ⟨1716, "DU/1971/114"⟩, ⟨1717, "DU/1971/114"⟩, ⟨1732, "DU/1997/602"⟩, ⟨1777, "DU/2001/1148"⟩, ⟨1854, "DU/2011/13"⟩, ⟨1874, "DU/1997/602"⟩, ⟨1875, "DU/1960/168"⟩, ⟨1882, "DU/1997/602"⟩, ⟨1883, "DU/1997/602"⟩, ⟨1896, "DU/1971/114"⟩, ⟨1897, "DU/1971/114"⟩, ⟨1900, "DU/1997/602"⟩, ⟨1902, "DU/1960/168"⟩, ⟨1902, "DU/1997/602"⟩, ⟨1918, "DU/1997/602"⟩, ⟨1919, "DU/2015/541"⟩, ⟨1919, "DU/2007/1378"⟩, ⟨1937, "DU/2002/1679"⟩, ⟨2017, "DU/1997/740"⟩, ⟨2040, "DU/2001/1371"⟩, ⟨2048, "DU/2018/646"⟩, ⟨2199, "DU/2001/1198"⟩, ⟨2248, "DU/1997/602"⟩, ⟨2249, "DU/1997/602"⟩, ⟨2251, "DU/1997/602"⟩, ⟨2252, "DU/1997/602"⟩, ⟨2265, "DU/1997/602"⟩, ⟨2267, "DU/1997/602"⟩, ⟨2272, "DU/1997/602"⟩, ⟨2274, "DU/1997/602"⟩, ⟨2278, "DU/1997/602"⟩, ⟨2279, "DU/1997/602"⟩, ⟨2283, "DU/1997/602"⟩, ⟨2287, "DU/1997/602"⟩, ⟨2289, "DU/1997/602"⟩, ⟨2291, "DU/1997/602"⟩, ⟨2292, "DU/1997/602"⟩, ⟨2293, "DU/1997/602"⟩, ⟨2296, "DU/1997/602"⟩, ⟨2297, "DU/1997/602"⟩, ⟨2299, "DU/1997/602"⟩, ⟨2303, "DU/1997/602"⟩, ⟨2304, "DU/1997/602"⟩, ⟨2309, "DU/1997/602"⟩, ⟨2310, "DU/1997/602"⟩, ⟨2324, "DU/1997/602"⟩, ⟨2325, "DU/1997/602"⟩, ⟨2327, "DU/2018/957"⟩, ⟨2327, "DU/2021/2328"⟩, ⟨2328, "DU/2018/957"⟩, ⟨2328, "DU/2021/2328"⟩, ⟨2329, "DU/2018/957"⟩, ⟨2330, "DU/2018/957"⟩, ⟨2330, "DU/2021/2328"⟩, ⟨2332, "DU/1997/602"⟩, ⟨2338, "DU/1997/602"⟩, ⟨2342, "DU/2001/1371"⟩, ⟨2348, "DU/1997/602"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_151
