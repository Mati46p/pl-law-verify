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
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/2001/1148"⟩, ⟨52, "DU/1997/553"⟩, ⟨64, "DU/1997/555"⟩, ⟨80, "DU/1964/296"⟩, ⟨83, "DU/1964/296"⟩, ⟨85, "DU/1999/930"⟩, ⟨85, "DU/1971/114"⟩, ⟨98, "DU/1964/296"⟩, ⟨113, "DU/1964/296"⟩, ⟨132, "DU/2011/1243"⟩, ⟨136, "DU/1982/124"⟩, ⟨136, "DU/1982/145"⟩, ⟨160, "DU/1964/296"⟩, ⟨176, "DU/1964/296"⟩, ⟨260, "DU/1964/296"⟩, ⟨323, "DU/1999/930"⟩, ⟨344, "DU/1964/296"⟩, ⟨345, "DU/1964/296"⟩, ⟨363, "DU/2005/1398"⟩, ⟨369, "DU/1964/296"⟩, ⟨373, "DU/1999/930"⟩, ⟨417, "DU/2011/654"⟩, ⟨454, "DU/1999/930"⟩, ⟨455, "DU/1997/557"⟩, ⟨469, "DU/1999/930"⟩, ⟨591, "DU/2017/2217"⟩, ⟨591, "DU/2004/2135"⟩, ⟨600, "DU/1991/425"⟩, ⟨614, "DU/1964/296"⟩, ⟨626, "DU/1964/296"⟩, ⟨633, "DU/1964/296"⟩, ⟨675, "DU/1994/535"⟩, ⟨678, "DU/2013/628"⟩, ⟨680, "DU/2013/628"⟩, ⟨681, "DU/2013/628"⟩, ⟨683, "DU/2013/628"⟩, ⟨684, "DU/2013/628"⟩, ⟨685, "DU/2013/628"⟩, ⟨689, "DU/2013/628"⟩, ⟨690, "DU/2013/628"⟩, ⟨692, "DU/1994/535"⟩, ⟨756, "DU/1964/296"⟩, ⟨758, "DU/1964/296"⟩, ⟨763, "DU/2004/593"⟩, ⟨763, "DU/2011/887"⟩, ⟨779, "DU/2004/593"⟩, ⟨816, "DU/1951/28"⟩, ⟨829, "DU/2019/2019"⟩, ⟨868, "DU/1964/59"⟩, ⟨956, "DU/2011/887"⟩, ⟨958, "DU/2017/59"⟩, ⟨959, "DU/2005/565"⟩, ⟨1001, "DU/2011/887"⟩, ⟨1007, "DU/2017/59"⟩, ⟨1009, "DU/2017/59"⟩, ⟨1049, "DU/2011/887"⟩, ⟨1127, "DU/1974/141"⟩, ⟨1166, "DU/2005/1398"⟩, ⟨1219, "DU/1994/535"⟩, ⟨1219, "DU/2004/2135"⟩, ⟨1220, "DU/2017/59"⟩, ⟨1326, "DU/2011/887"⟩, ⟨1422, "DU/1974/141"⟩, ⟨1489, "DU/2009/1240"⟩, ⟨1491, "DU/2009/1240"⟩, ⟨1544, "DU/2011/887"⟩, ⟨1625, "DU/1974/141"⟩, ⟨1649, "DU/1982/19"⟩, ⟨1649, "DU/2018/1668"⟩, ⟨1652, "DU/2017/59"⟩, ⟨1652, "DU/1974/141"⟩, ⟨1653, "DU/1991/234"⟩, ⟨1668, "DU/1974/141"⟩, ⟨1678, "DU/1982/19"⟩, ⟨1681, "DU/1982/19"⟩, ⟨1684, "DU/2011/1092"⟩, ⟨1684, "DU/2017/59"⟩, ⟨1685, "DU/1982/19"⟩, ⟨1693, "DU/1982/19"⟩, ⟨1695, "DU/1982/19"⟩, ⟨1709, "DU/2017/59"⟩, ⟨1729, "DU/1980/18"⟩, ⟨1730, "DU/1991/425"⟩, ⟨1739, "DU/2011/1092"⟩, ⟨1743, "DU/2017/59"⟩, ⟨1814, "DU/1964/296"⟩, ⟨1838, "DU/2019/125"⟩, ⟨1854, "DU/2019/125"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1953, "DU/1982/228"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1700
