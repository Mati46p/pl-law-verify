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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2011/1092"⟩, ⟨3, "DU/1997/557"⟩, ⟨35, "DU/2020/2320"⟩, ⟨53, "DU/2018/1668"⟩, ⟨61, "DU/2009/1240"⟩, ⟨289, "DU/2013/628"⟩, ⟨290, "DU/2013/628"⟩, ⟨291, "DU/2013/628"⟩, ⟨292, "DU/2013/628"⟩, ⟨295, "DU/2013/628"⟩, ⟨296, "DU/2013/628"⟩, ⟨297, "DU/2013/628"⟩, ⟨298, "DU/2013/628"⟩, ⟨299, "DU/2013/628"⟩, ⟨302, "DU/2013/628"⟩, ⟨336, "DU/2019/125"⟩, ⟨337, "DU/2019/125"⟩, ⟨363, "DU/1966/151"⟩, ⟨371, "DU/2002/1270"⟩, ⟨414, "DU/1983/173"⟩, ⟨471, "DU/2011/1371"⟩, ⟨473, "DU/2000/580"⟩, ⟨493, "DU/2010/1228"⟩, ⟨497, "DU/1997/553"⟩, ⟨498, "DU/1982/124"⟩, ⟨503, "DU/1982/214"⟩, ⟨514, "DU/1991/234"⟩, ⟨515, "DU/1991/234"⟩, ⟨517, "DU/1991/234"⟩, ⟨520, "DU/1991/234"⟩, ⟨521, "DU/1991/234"⟩, ⟨522, "DU/2022/655"⟩, ⟨626, "DU/2014/1822"⟩, ⟨641, "DU/1991/425"⟩, ⟨1115, "DU/1994/214"⟩, ⟨1119, "DU/1999/636"⟩, ⟨1120, "DU/1999/636"⟩, ⟨1135, "DU/1974/141"⟩, ⟨1136, "DU/1974/141"⟩, ⟨1137, "DU/1974/141"⟩, ⟨1138, "DU/1974/141"⟩, ⟨1139, "DU/1974/141"⟩, ⟨1140, "DU/1974/141"⟩, ⟨1144, "DU/2003/2255"⟩, ⟨1145, "DU/1999/636"⟩, ⟨1145, "DU/1974/141"⟩, ⟨1150, "DU/1999/636"⟩, ⟨1155, "DU/2011/235"⟩, ⟨1174, "DU/1999/636"⟩, ⟨1175, "DU/1999/636"⟩, ⟨1179, "DU/1999/636"⟩, ⟨1180, "DU/1999/636"⟩, ⟨1182, "DU/1999/636"⟩, ⟨1219, "DU/1974/141"⟩, ⟨1339, "DU/2018/1668"⟩, ⟨1496, "DU/1991/234"⟩, ⟨1581, "DU/1997/555"⟩, ⟨1629, "DU/1994/214"⟩, ⟨1657, "DU/1974/141"⟩, ⟨1683, "DU/1974/141"⟩, ⟨1709, "DU/1997/593"⟩, ⟨1721, "DU/1974/141"⟩, ⟨1722, "DU/1974/141"⟩, ⟨1723, "DU/1974/141"⟩, ⟨1799, "DU/1974/141"⟩, ⟨1800, "DU/1974/141"⟩, ⟨1801, "DU/1974/141"⟩, ⟨1807, "DU/1974/141"⟩, ⟨1944, "DU/1974/141"⟩, ⟨1971, "DU/2018/1668"⟩, ⟨2035, "DU/2021/464"⟩, ⟨2036, "DU/1991/234"⟩, ⟨2059, "DU/1974/141"⟩, ⟨2062, "DU/1974/141"⟩, ⟨2099, "DU/1974/141"⟩, ⟨2102, "DU/1982/230"⟩, ⟨2154, "DU/1997/553"⟩, ⟨2168, "DU/1997/679"⟩, ⟨2172, "DU/2019/2019"⟩, ⟨2180, "DU/1997/553"⟩, ⟨2185, "DU/1997/553"⟩, ⟨2194, "DU/1974/141"⟩, ⟨2198, "DU/1974/141"⟩, ⟨2210, "DU/1998/887"⟩, ⟨2215, "DU/1998/1118"⟩, ⟨2342, "DU/1997/553"⟩, ⟨2356, "DU/1966/151"⟩, ⟨2408, "DU/1974/141"⟩, ⟨2409, "DU/1974/141"⟩, ⟨2410, "DU/1999/636"⟩, ⟨2503, "DU/1994/214"⟩, ⟨2544, "DU/1998/1118"⟩, ⟨2599, "DU/1960/168"⟩, ⟨2600, "DU/2002/1270"⟩, ⟨2829, "DU/1997/555"⟩, ⟨3003, "DU/1997/555"⟩, ⟨3030, "DU/1997/555"⟩, ⟨3071, "DU/1994/214"⟩, ⟨3090, "DU/1997/724"⟩, ⟨3112, "DU/1997/724"⟩, ⟨3114, "DU/1964/93"⟩, ⟨3124, "DU/1997/724"⟩, ⟨3142, "DU/2002/1679"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3186, "DU/1996/283"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_523
