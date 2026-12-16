import PlLaw.Ext

/-! DU/2022/1700: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1700
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1951/28" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1980/18" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1985/49" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1243" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2024/1228" => .obowiazujacy
  | "DU/2025/1872" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/2001/1148"⟩, ⟨50, "DU/1997/553"⟩, ⟨61, "DU/1997/555"⟩, ⟨77, "DU/1964/296"⟩, ⟨80, "DU/1964/296"⟩, ⟨82, "DU/1999/930"⟩, ⟨82, "DU/1971/114"⟩, ⟨95, "DU/1964/296"⟩, ⟨110, "DU/1964/296"⟩, ⟨129, "DU/2011/1243"⟩, ⟨133, "DU/1982/124"⟩, ⟨133, "DU/1982/145"⟩, ⟨157, "DU/1964/296"⟩, ⟨173, "DU/1964/296"⟩, ⟨255, "DU/1964/296"⟩, ⟨316, "DU/1999/930"⟩, ⟨337, "DU/1964/296"⟩, ⟨338, "DU/1964/296"⟩, ⟨356, "DU/2005/1398"⟩, ⟨362, "DU/1964/296"⟩, ⟨366, "DU/1999/930"⟩, ⟨410, "DU/2011/654"⟩, ⟨447, "DU/1999/930"⟩, ⟨448, "DU/1997/557"⟩, ⟨462, "DU/1999/930"⟩, ⟨585, "DU/2017/2217"⟩, ⟨585, "DU/2004/2135"⟩, ⟨594, "DU/1991/425"⟩, ⟨608, "DU/1964/296"⟩, ⟨620, "DU/1964/296"⟩, ⟨627, "DU/1964/296"⟩, ⟨669, "DU/1994/535"⟩, ⟨672, "DU/2013/628"⟩, ⟨674, "DU/2013/628"⟩, ⟨675, "DU/2013/628"⟩, ⟨677, "DU/2013/628"⟩, ⟨678, "DU/2013/628"⟩, ⟨679, "DU/2013/628"⟩, ⟨684, "DU/2013/628"⟩, ⟨685, "DU/2013/628"⟩, ⟨687, "DU/1994/535"⟩, ⟨751, "DU/1964/296"⟩, ⟨753, "DU/1964/296"⟩, ⟨758, "DU/2004/593"⟩, ⟨758, "DU/2011/887"⟩, ⟨774, "DU/2004/593"⟩, ⟨811, "DU/1951/28"⟩, ⟨824, "DU/2019/2019"⟩, ⟨863, "DU/1964/59"⟩, ⟨951, "DU/2011/887"⟩, ⟨953, "DU/2017/59"⟩, ⟨954, "DU/2005/565"⟩, ⟨996, "DU/2011/887"⟩, ⟨1002, "DU/2017/59"⟩, ⟨1004, "DU/2017/59"⟩, ⟨1044, "DU/2011/887"⟩, ⟨1122, "DU/1974/141"⟩, ⟨1161, "DU/2005/1398"⟩, ⟨1214, "DU/1994/535"⟩, ⟨1214, "DU/2004/2135"⟩, ⟨1215, "DU/2017/59"⟩, ⟨1316, "DU/2011/887"⟩, ⟨1412, "DU/1974/141"⟩, ⟨1480, "DU/2009/1240"⟩, ⟨1482, "DU/2009/1240"⟩, ⟨1535, "DU/2011/887"⟩, ⟨1616, "DU/1974/141"⟩, ⟨1640, "DU/1982/19"⟩, ⟨1640, "DU/2018/1668"⟩, ⟨1643, "DU/2017/59"⟩, ⟨1643, "DU/1974/141"⟩, ⟨1659, "DU/1974/141"⟩, ⟨1669, "DU/1982/19"⟩, ⟨1672, "DU/1982/19"⟩, ⟨1675, "DU/2011/1092"⟩, ⟨1675, "DU/2017/59"⟩, ⟨1676, "DU/1982/19"⟩, ⟨1685, "DU/1982/19"⟩, ⟨1688, "DU/1982/19"⟩, ⟨1702, "DU/2017/59"⟩, ⟨1722, "DU/1980/18"⟩, ⟨1723, "DU/1991/425"⟩, ⟨1732, "DU/2011/1092"⟩, ⟨1736, "DU/2017/59"⟩, ⟨1807, "DU/1964/296"⟩, ⟨1832, "DU/2019/125"⟩, ⟨1848, "DU/2019/125"⟩, ⟨1916, "DU/2025/1872"⟩, ⟨1917, "DU/2024/1228"⟩, ⟨1923, "DU/2009/504"⟩, ⟨1924, "DU/2011/887"⟩, ⟨1925, "DU/1974/141"⟩, ⟨1926, "DU/1985/49"⟩, ⟨1927, "DU/2005/1485"⟩, ⟨1928, "DU/2017/59"⟩, ⟨1929, "DU/1997/539"⟩, ⟨1930, "DU/2000/580"⟩, ⟨1931, "DU/1982/19"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1914, "DU/1982/228"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1700
