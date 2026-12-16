import PlLaw.Ext

/-! DU/2008/1570: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1570
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1384" => .uchylony
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/1473" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2020/1493" => .obowiazujacy
  | "DU/2020/1875" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/97" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1897" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2010/618"⟩, ⟨19, "DU/2001/1381"⟩, ⟨24, "DU/2016/542"⟩, ⟨28, "DU/1997/681"⟩, ⟨34, "DU/2004/2135"⟩, ⟨35, "DU/2004/2135"⟩, ⟨36, "DU/2004/2135"⟩, ⟨82, "DU/2009/417"⟩, ⟨98, "DU/2017/2217"⟩, ⟨98, "DU/1997/593"⟩, ⟨103, "DU/2016/542"⟩, ⟨203, "DU/1997/593"⟩, ⟨225, "DU/2009/417"⟩, ⟨256, "DU/2001/1381"⟩, ⟨293, "DU/2009/1240"⟩, ⟨305, "DU/2001/1381"⟩, ⟨324, "DU/2001/1381"⟩, ⟨330, "DU/1960/168"⟩, ⟨341, "DU/2001/1381"⟩, ⟨376, "DU/2011/657"⟩, ⟨409, "DU/2020/1875"⟩, ⟨437, "DU/2001/1381"⟩, ⟨448, "DU/2021/97"⟩, ⟨452, "DU/2001/1381"⟩, ⟨502, "DU/2009/417"⟩, ⟨504, "DU/2011/657"⟩, ⟨507, "DU/2009/417"⟩, ⟨522, "DU/2009/417"⟩, ⟨524, "DU/2011/657"⟩, ⟨527, "DU/2011/657"⟩, ⟨529, "DU/2011/657"⟩, ⟨530, "DU/2011/657"⟩, ⟨537, "DU/2011/657"⟩, ⟨539, "DU/2011/657"⟩, ⟨544, "DU/2011/657"⟩, ⟨545, "DU/2011/657"⟩, ⟨549, "DU/2011/657"⟩, ⟨612, "DU/2009/417"⟩, ⟨646, "DU/2009/417"⟩, ⟨675, "DU/2016/542"⟩, ⟨707, "DU/2011/657"⟩, ⟨708, "DU/2011/657"⟩, ⟨841, "DU/2004/2135"⟩, ⟨863, "DU/2006/1410"⟩, ⟨864, "DU/2018/1668"⟩, ⟨932, "DU/1971/114"⟩, ⟨936, "DU/2004/2135"⟩, ⟨937, "DU/2009/1240"⟩, ⟨938, "DU/2020/374"⟩, ⟨938, "DU/1994/414"⟩, ⟨938, "DU/2003/717"⟩, ⟨938, "DU/2003/1568"⟩, ⟨938, "DU/2011/654"⟩, ⟨944, "DU/1994/414"⟩, ⟨958, "DU/2021/255"⟩, ⟨963, "DU/2001/1381"⟩, ⟨988, "DU/1981/101"⟩, ⟨990, "DU/1998/1118"⟩, ⟨1022, "DU/1990/179"⟩, ⟨1022, "DU/1990/462"⟩, ⟨1022, "DU/1991/400"⟩, ⟨1022, "DU/2010/523"⟩, ⟨1022, "DU/2018/138"⟩, ⟨1022, "DU/2022/655"⟩, ⟨1022, "DU/2006/710"⟩, ⟨1025, "DU/1974/141"⟩, ⟨1031, "DU/2006/1410"⟩, ⟨1036, "DU/2006/1410"⟩, ⟨1042, "DU/2011/654"⟩, ⟨1042, "DU/2017/1473"⟩, ⟨1044, "DU/2020/1493"⟩, ⟨1044, "DU/2020/374"⟩, ⟨1051, "DU/2011/654"⟩, ⟨1051, "DU/1960/168"⟩, ⟨1062, "DU/1974/141"⟩, ⟨1068, "DU/2006/1410"⟩, ⟨1090, "DU/1997/926"⟩, ⟨1101, "DU/2009/417"⟩, ⟨1104, "DU/2009/417"⟩, ⟨1111, "DU/2001/1148"⟩, ⟨1112, "DU/1971/114"⟩, ⟨1114, "DU/2016/542"⟩, ⟨1122, "DU/2008/1570"⟩, ⟨1184, "DU/2024/1897"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1121, "DU/2001/1384"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1570
