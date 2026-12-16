import PlLaw.Ext

/-! DU/2010/523: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_523
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/1822" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1871" => .obowiazujacy
  | "DU/2025/179" => .obowiazujacy
  | "DU/2025/718" => .obowiazujacy
  | "DU/2025/820" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2011/1092"⟩, ⟨3, "DU/1997/557"⟩, ⟨35, "DU/2020/2320"⟩, ⟨53, "DU/2018/1668"⟩, ⟨61, "DU/2009/1240"⟩, ⟨286, "DU/2013/628"⟩, ⟨287, "DU/2013/628"⟩, ⟨288, "DU/2013/628"⟩, ⟨289, "DU/2013/628"⟩, ⟨292, "DU/2013/628"⟩, ⟨293, "DU/2013/628"⟩, ⟨294, "DU/2013/628"⟩, ⟨295, "DU/2013/628"⟩, ⟨296, "DU/2013/628"⟩, ⟨299, "DU/2013/628"⟩, ⟨333, "DU/2019/125"⟩, ⟨335, "DU/2019/125"⟩, ⟨361, "DU/1966/151"⟩, ⟨369, "DU/2002/1270"⟩, ⟨422, "DU/1983/173"⟩, ⟨479, "DU/2011/1371"⟩, ⟨481, "DU/2000/580"⟩, ⟨502, "DU/2010/1228"⟩, ⟨506, "DU/1997/553"⟩, ⟨507, "DU/1982/124"⟩, ⟨512, "DU/1982/214"⟩, ⟨523, "DU/1991/234"⟩, ⟨524, "DU/1991/234"⟩, ⟨526, "DU/1991/234"⟩, ⟨529, "DU/1991/234"⟩, ⟨530, "DU/1991/234"⟩, ⟨531, "DU/2022/655"⟩, ⟨630, "DU/2014/1822"⟩, ⟨645, "DU/1991/425"⟩, ⟨1119, "DU/1994/214"⟩, ⟨1123, "DU/1999/636"⟩, ⟨1124, "DU/1999/636"⟩, ⟨1139, "DU/1974/141"⟩, ⟨1140, "DU/1974/141"⟩, ⟨1141, "DU/1974/141"⟩, ⟨1142, "DU/1974/141"⟩, ⟨1143, "DU/1974/141"⟩, ⟨1144, "DU/1974/141"⟩, ⟨1148, "DU/2003/2255"⟩, ⟨1148, "DU/1999/636"⟩, ⟨1148, "DU/1974/141"⟩, ⟨1154, "DU/1999/636"⟩, ⟨1159, "DU/2011/235"⟩, ⟨1179, "DU/1999/636"⟩, ⟨1180, "DU/1999/636"⟩, ⟨1184, "DU/1999/636"⟩, ⟨1185, "DU/1999/636"⟩, ⟨1187, "DU/1999/636"⟩, ⟨1224, "DU/1974/141"⟩, ⟨1341, "DU/2018/1668"⟩, ⟨1498, "DU/1991/234"⟩, ⟨1580, "DU/1997/555"⟩, ⟨1628, "DU/1994/214"⟩, ⟨1655, "DU/1974/141"⟩, ⟨1680, "DU/1974/141"⟩, ⟨1707, "DU/1997/593"⟩, ⟨1718, "DU/1974/141"⟩, ⟨1719, "DU/1974/141"⟩, ⟨1720, "DU/1974/141"⟩, ⟨1797, "DU/1974/141"⟩, ⟨1798, "DU/1974/141"⟩, ⟨1799, "DU/1974/141"⟩, ⟨1805, "DU/1974/141"⟩, ⟨1943, "DU/1974/141"⟩, ⟨1971, "DU/2018/1668"⟩, ⟨2035, "DU/2021/464"⟩, ⟨2036, "DU/1991/234"⟩, ⟨2059, "DU/1974/141"⟩, ⟨2062, "DU/1974/141"⟩, ⟨2100, "DU/1974/141"⟩, ⟨2103, "DU/1982/230"⟩, ⟨2157, "DU/1997/553"⟩, ⟨2171, "DU/1997/679"⟩, ⟨2175, "DU/2019/2019"⟩, ⟨2183, "DU/1997/553"⟩, ⟨2188, "DU/1997/553"⟩, ⟨2197, "DU/1974/141"⟩, ⟨2199, "DU/1974/141"⟩, ⟨2211, "DU/1998/887"⟩, ⟨2216, "DU/1998/1118"⟩, ⟨2329, "DU/1997/553"⟩, ⟨2342, "DU/1966/151"⟩, ⟨2392, "DU/1974/141"⟩, ⟨2393, "DU/1974/141"⟩, ⟨2394, "DU/1999/636"⟩, ⟨2491, "DU/1994/214"⟩, ⟨2533, "DU/1998/1118"⟩, ⟨2589, "DU/1960/168"⟩, ⟨2590, "DU/2002/1270"⟩, ⟨2819, "DU/1997/555"⟩, ⟨2992, "DU/1997/555"⟩, ⟨3019, "DU/1997/555"⟩, ⟨3060, "DU/1994/214"⟩, ⟨3079, "DU/1997/724"⟩, ⟨3101, "DU/1997/724"⟩, ⟨3103, "DU/1964/93"⟩, ⟨3113, "DU/1997/724"⟩, ⟨3132, "DU/2002/1679"⟩, ⟨3179, "DU/2025/820"⟩, ⟨3184, "DU/2025/240"⟩, ⟨3187, "DU/2025/179"⟩, ⟨3199, "DU/2024/1871"⟩, ⟨3244, "DU/2025/718"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3176, "DU/1996/283"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_523
