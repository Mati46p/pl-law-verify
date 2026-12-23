import PlLaw.Ext

/-! DU/2011/654: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_654
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1406" => .uchylony
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/684" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/419" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | "DU/2023/1972" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2009/417"⟩, ⟨9, "DU/1998/1117"⟩, ⟨11, "DU/2009/417"⟩, ⟨29, "DU/1995/439"⟩, ⟨40, "DU/2018/646"⟩, ⟨42, "DU/2017/2217"⟩, ⟨43, "DU/2010/618"⟩, ⟨49, "DU/2010/618"⟩, ⟨73, "DU/1997/152"⟩, ⟨74, "DU/2011/1039"⟩, ⟨75, "DU/2025/620"⟩, ⟨79, "DU/2016/2259"⟩, ⟨95, "DU/2005/1399"⟩, ⟨95, "DU/2007/331"⟩, ⟨117, "DU/2023/1972"⟩, ⟨138, "DU/2004/2135"⟩, ⟨141, "DU/1997/553"⟩, ⟨143, "DU/2018/646"⟩, ⟨144, "DU/2018/646"⟩, ⟨148, "DU/2003/873"⟩, ⟨150, "DU/2018/646"⟩, ⟨154, "DU/2022/974"⟩, ⟨177, "DU/1997/152"⟩, ⟨208, "DU/2015/1994"⟩, ⟨209, "DU/2015/1994"⟩, ⟨224, "DU/2022/2280"⟩, ⟨234, "DU/2003/873"⟩, ⟨235, "DU/2003/873"⟩, ⟨275, "DU/2009/417"⟩, ⟨277, "DU/1959/62"⟩, ⟨299, "DU/1974/141"⟩, ⟨302, "DU/2019/2019"⟩, ⟨305, "DU/2004/2135"⟩, ⟨306, "DU/2019/2019"⟩, ⟨307, "DU/2019/2019"⟩, ⟨357, "DU/2004/2135"⟩, ⟨362, "DU/1959/62"⟩, ⟨370, "DU/1959/62"⟩, ⟨371, "DU/1959/62"⟩, ⟨377, "DU/1990/179"⟩, ⟨386, "DU/2009/417"⟩, ⟨430, "DU/1997/926"⟩, ⟨448, "DU/1997/593"⟩, ⟨448, "DU/2010/523"⟩, ⟨449, "DU/1997/557"⟩, ⟨449, "DU/2010/523"⟩, ⟨452, "DU/2022/655"⟩, ⟨453, "DU/2022/655"⟩, ⟨466, "DU/2022/655"⟩, ⟨475, "DU/2016/2259"⟩, ⟨501, "DU/2022/655"⟩, ⟨615, "DU/2009/100"⟩, ⟨628, "DU/2015/1844"⟩, ⟨650, "DU/1994/591"⟩, ⟨650, "DU/2004/2135"⟩, ⟨654, "DU/1994/591"⟩, ⟨655, "DU/2004/2135"⟩, ⟨672, "DU/2004/2135"⟩, ⟨743, "DU/1974/141"⟩, ⟨824, "DU/2000/1037"⟩, ⟨829, "DU/2005/684"⟩, ⟨836, "DU/1994/591"⟩, ⟨853, "DU/2009/1240"⟩, ⟨922, "DU/2006/1410"⟩, ⟨927, "DU/1974/141"⟩, ⟨928, "DU/1974/141"⟩, ⟨929, "DU/1974/141"⟩, ⟨931, "DU/1974/141"⟩, ⟨937, "DU/1974/141"⟩, ⟨952, "DU/2006/1410"⟩, ⟨953, "DU/1998/1117"⟩, ⟨955, "DU/2006/1410"⟩, ⟨956, "DU/2006/1410"⟩, ⟨982, "DU/1997/152"⟩, ⟨983, "DU/1997/152"⟩, ⟨1072, "DU/2005/565"⟩, ⟨1073, "DU/2005/565"⟩, ⟨1125, "DU/1960/168"⟩, ⟨1130, "DU/1997/926"⟩, ⟨1141, "DU/2001/1381"⟩, ⟨1149, "DU/2009/1708"⟩, ⟨1149, "DU/2011/1039"⟩, ⟨1149, "DU/2022/2280"⟩, ⟨1162, "DU/1960/168"⟩, ⟨1180, "DU/2009/419"⟩, ⟨1183, "DU/2001/1381"⟩, ⟨1184, "DU/2001/1381"⟩, ⟨1187, "DU/1997/926"⟩, ⟨1209, "DU/2018/646"⟩, ⟨1221, "DU/2004/2135"⟩, ⟨1223, "DU/2004/2135"⟩, ⟨1230, "DU/2006/1658"⟩, ⟨1230, "DU/2014/1146"⟩, ⟨1230, "DU/2022/1079"⟩, ⟨1240, "DU/2004/2135"⟩, ⟨1241, "DU/2004/2135"⟩, ⟨1242, "DU/2019/2019"⟩, ⟨1281, "DU/2009/419"⟩, ⟨1429, "DU/2005/684"⟩, ⟨1470, "DU/2005/684"⟩, ⟨1495, "DU/2002/1674"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨77, "DU/2004/177"⟩, ⟨1514, "DU/2001/1406"⟩, ⟨1539, "DU/1991/408"⟩, ⟨1540, "DU/2001/1406"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_654
