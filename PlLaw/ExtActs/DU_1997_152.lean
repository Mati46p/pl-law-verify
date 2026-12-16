import PlLaw.Ext

/-! DU/1997/152: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_152
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/458" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/419" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2017/1473" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1942" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/605" => .obowiazujacy
  | "DU/2024/1897" => .obowiazujacy
  | "DU/2025/619" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2011/654"⟩, ⟨10, "DU/2004/2135"⟩, ⟨11, "DU/2004/2135"⟩, ⟨24, "DU/2006/1043"⟩, ⟨25, "DU/2013/1650"⟩, ⟨27, "DU/2013/1650"⟩, ⟨29, "DU/2013/1650"⟩, ⟨31, "DU/2013/1650"⟩, ⟨32, "DU/2013/1650"⟩, ⟨34, "DU/2011/657"⟩, ⟨61, "DU/2018/1668"⟩, ⟨62, "DU/2009/419"⟩, ⟨65, "DU/2022/655"⟩, ⟨68, "DU/2009/1708"⟩, ⟨179, "DU/1997/152"⟩, ⟨184, "DU/1974/141"⟩, ⟨201, "DU/2002/1679"⟩, ⟨220, "DU/1960/168"⟩, ⟨243, "DU/1960/168"⟩, ⟨269, "DU/1974/141"⟩, ⟨277, "DU/2001/1198"⟩, ⟨292, "DU/1960/168"⟩, ⟨302, "DU/1960/168"⟩, ⟨303, "DU/1983/173"⟩, ⟨358, "DU/2009/1708"⟩, ⟨359, "DU/1974/141"⟩, ⟨361, "DU/2009/1708"⟩, ⟨365, "DU/2008/1570"⟩, ⟨366, "DU/2022/583"⟩, ⟨371, "DU/2009/1708"⟩, ⟨391, "DU/2009/1708"⟩, ⟨395, "DU/2022/583"⟩, ⟨404, "DU/2009/1708"⟩, ⟨429, "DU/2010/1131"⟩, ⟨434, "DU/2019/53"⟩, ⟨438, "DU/2023/1234"⟩, ⟨439, "DU/2023/1234"⟩, ⟨440, "DU/2023/1234"⟩, ⟨442, "DU/2019/53"⟩, ⟨446, "DU/2009/1708"⟩, ⟨462, "DU/2018/1668"⟩, ⟨467, "DU/2013/1650"⟩, ⟨489, "DU/2011/654"⟩, ⟨490, "DU/2011/654"⟩, ⟨493, "DU/2009/1708"⟩, ⟨545, "DU/1960/168"⟩, ⟨560, "DU/1960/168"⟩, ⟨585, "DU/1974/141"⟩, ⟨609, "DU/1960/168"⟩, ⟨629, "DU/1960/168"⟩, ⟨630, "DU/1983/173"⟩, ⟨673, "DU/1999/636"⟩, ⟨674, "DU/1974/141"⟩, ⟨679, "DU/2022/655"⟩, ⟨680, "DU/1974/141"⟩, ⟨752, "DU/2018/1668"⟩, ⟨753, "DU/2011/654"⟩, ⟨761, "DU/2011/654"⟩, ⟨822, "DU/2017/1473"⟩, ⟨920, "DU/2008/1570"⟩, ⟨926, "DU/2008/1570"⟩, ⟨930, "DU/2011/654"⟩, ⟨946, "DU/2011/654"⟩, ⟨1040, "DU/1960/168"⟩, ⟨1041, "DU/1960/168"⟩, ⟨1087, "DU/2018/1668"⟩, ⟨1088, "DU/2018/1668"⟩, ⟨1089, "DU/2018/1668"⟩, ⟨1169, "DU/2011/654"⟩, ⟨1210, "DU/2002/1679"⟩, ⟨1212, "DU/2002/1679"⟩, ⟨1212, "DU/2022/655"⟩, ⟨1225, "DU/2011/654"⟩, ⟨1236, "DU/1974/141"⟩, ⟨1239, "DU/2011/654"⟩, ⟨1246, "DU/2011/654"⟩, ⟨1248, "DU/2011/654"⟩, ⟨1263, "DU/1974/141"⟩, ⟨1268, "DU/1974/141"⟩, ⟨1271, "DU/2011/657"⟩, ⟨1298, "DU/2018/1668"⟩, ⟨1324, "DU/2011/654"⟩, ⟨1330, "DU/2009/1240"⟩, ⟨1332, "DU/1960/168"⟩, ⟨1340, "DU/2017/1473"⟩, ⟨1341, "DU/2002/1679"⟩, ⟨1358, "DU/1999/636"⟩, ⟨1360, "DU/1974/141"⟩, ⟨1367, "DU/1974/141"⟩, ⟨1429, "DU/2008/1570"⟩, ⟨1502, "DU/1960/168"⟩, ⟨1528, "DU/1995/439"⟩, ⟨1561, "DU/2005/565"⟩, ⟨1578, "DU/1960/168"⟩, ⟨1589, "DU/1960/168"⟩, ⟨1592, "DU/1960/168"⟩, ⟨1617, "DU/1960/168"⟩, ⟨1618, "DU/1960/168"⟩, ⟨1620, "DU/1960/168"⟩, ⟨1668, "DU/1960/168"⟩, ⟨1678, "DU/1960/168"⟩, ⟨1695, "DU/1974/141"⟩, ⟨1699, "DU/1960/168"⟩, ⟨1706, "DU/1983/173"⟩, ⟨1745, "DU/2010/618"⟩, ⟨1749, "DU/2015/1916"⟩, ⟨1786, "DU/2010/618"⟩, ⟨1799, "DU/2009/1708"⟩, ⟨1803, "DU/2009/1708"⟩, ⟨1834, "DU/2018/646"⟩, ⟨1903, "DU/1960/168"⟩, ⟨1983, "DU/2011/654"⟩, ⟨1986, "DU/2011/654"⟩, ⟨2079, "DU/1974/141"⟩, ⟨2155, "DU/1964/59"⟩, ⟨2156, "DU/1964/59"⟩, ⟨2216, "DU/1974/141"⟩, ⟨2217, "DU/1983/173"⟩, ⟨2246, "DU/2023/605"⟩, ⟨2254, "DU/2009/417"⟩, ⟨2256, "DU/2009/417"⟩, ⟨2288, "DU/2009/417"⟩, ⟨2306, "DU/2009/417"⟩, ⟨2307, "DU/2009/417"⟩, ⟨2308, "DU/2009/417"⟩, ⟨2308, "DU/1964/296"⟩, ⟨2309, "DU/1964/296"⟩, ⟨2320, "DU/2009/417"⟩, ⟨2329, "DU/2011/657"⟩, ⟨2329, "DU/2004/2135"⟩, ⟨2330, "DU/2011/654"⟩, ⟨2331, "DU/2009/417"⟩, ⟨2332, "DU/2011/657"⟩, ⟨2332, "DU/2004/2135"⟩, ⟨2333, "DU/2011/657"⟩, ⟨2333, "DU/2004/2135"⟩, ⟨2334, "DU/2011/657"⟩, ⟨2334, "DU/2004/2135"⟩, ⟨2335, "DU/2011/657"⟩, ⟨2339, "DU/2001/1381"⟩, ⟨2367, "DU/2001/1381"⟩, ⟨2368, "DU/2004/2135"⟩, ⟨2368, "DU/2001/1381"⟩, ⟨2369, "DU/2011/696"⟩, ⟨2369, "DU/2001/1381"⟩, ⟨2370, "DU/2011/657"⟩, ⟨2371, "DU/2011/657"⟩, ⟨2372, "DU/2011/696"⟩, ⟨2374, "DU/2011/696"⟩, ⟨2432, "DU/1960/168"⟩, ⟨2447, "DU/2001/1148"⟩, ⟨2463, "DU/2025/619"⟩, ⟨2464, "DU/2025/619"⟩, ⟨2466, "DU/2024/1897"⟩, ⟨2479, "DU/2018/1942"⟩, ⟨2481, "DU/2025/769"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2460, "DU/1950/458"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_152
