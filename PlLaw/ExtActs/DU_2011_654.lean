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
  | "DU/2018/1532" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | "DU/2023/1972" => .obowiazujacy
  | "DU/2025/1211" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2025/637" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2009/417"⟩, ⟨9, "DU/1998/1117"⟩, ⟨11, "DU/2009/417"⟩, ⟨29, "DU/1995/439"⟩, ⟨40, "DU/2018/646"⟩, ⟨42, "DU/2017/2217"⟩, ⟨43, "DU/2010/618"⟩, ⟨50, "DU/2010/618"⟩, ⟨74, "DU/1997/152"⟩, ⟨75, "DU/2011/1039"⟩, ⟨77, "DU/2025/620"⟩, ⟨81, "DU/2016/2259"⟩, ⟨97, "DU/2005/1399"⟩, ⟨97, "DU/2007/331"⟩, ⟨119, "DU/2023/1972"⟩, ⟨140, "DU/2004/2135"⟩, ⟨143, "DU/1997/553"⟩, ⟨145, "DU/2018/646"⟩, ⟨146, "DU/2018/646"⟩, ⟨150, "DU/2003/873"⟩, ⟨152, "DU/2018/646"⟩, ⟨156, "DU/2022/974"⟩, ⟨179, "DU/1997/152"⟩, ⟨210, "DU/2015/1994"⟩, ⟨211, "DU/2015/1994"⟩, ⟨226, "DU/2022/2280"⟩, ⟨236, "DU/2003/873"⟩, ⟨237, "DU/2003/873"⟩, ⟨279, "DU/2009/417"⟩, ⟨281, "DU/1959/62"⟩, ⟨303, "DU/1974/141"⟩, ⟨306, "DU/2019/2019"⟩, ⟨309, "DU/2004/2135"⟩, ⟨310, "DU/2019/2019"⟩, ⟨311, "DU/2019/2019"⟩, ⟨354, "DU/1959/62"⟩, ⟨362, "DU/1959/62"⟩, ⟨363, "DU/1959/62"⟩, ⟨369, "DU/1990/179"⟩, ⟨378, "DU/2009/417"⟩, ⟨424, "DU/1997/926"⟩, ⟨443, "DU/1997/593"⟩, ⟨443, "DU/2010/523"⟩, ⟨444, "DU/1997/557"⟩, ⟨444, "DU/2010/523"⟩, ⟨447, "DU/2022/655"⟩, ⟨448, "DU/2022/655"⟩, ⟨462, "DU/2022/655"⟩, ⟨472, "DU/2016/2259"⟩, ⟨498, "DU/2022/655"⟩, ⟨611, "DU/2009/100"⟩, ⟨624, "DU/2015/1844"⟩, ⟨644, "DU/1994/591"⟩, ⟨644, "DU/2004/2135"⟩, ⟨646, "DU/1994/591"⟩, ⟨661, "DU/2004/2135"⟩, ⟨731, "DU/1974/141"⟩, ⟨814, "DU/2000/1037"⟩, ⟨819, "DU/2005/684"⟩, ⟨825, "DU/1994/591"⟩, ⟨842, "DU/2009/1240"⟩, ⟨913, "DU/2006/1410"⟩, ⟨918, "DU/1974/141"⟩, ⟨919, "DU/1974/141"⟩, ⟨920, "DU/1974/141"⟩, ⟨922, "DU/1974/141"⟩, ⟨928, "DU/1974/141"⟩, ⟨942, "DU/2006/1410"⟩, ⟨943, "DU/1998/1117"⟩, ⟨945, "DU/2006/1410"⟩, ⟨946, "DU/2006/1410"⟩, ⟨961, "DU/1997/553"⟩, ⟨972, "DU/1997/152"⟩, ⟨973, "DU/1997/152"⟩, ⟨1065, "DU/2005/565"⟩, ⟨1066, "DU/2005/565"⟩, ⟨1118, "DU/1960/168"⟩, ⟨1123, "DU/1997/926"⟩, ⟨1134, "DU/2001/1381"⟩, ⟨1142, "DU/2009/1708"⟩, ⟨1142, "DU/2011/1039"⟩, ⟨1142, "DU/2022/2280"⟩, ⟨1155, "DU/1960/168"⟩, ⟨1173, "DU/2009/419"⟩, ⟨1176, "DU/2001/1381"⟩, ⟨1177, "DU/2001/1381"⟩, ⟨1180, "DU/1997/926"⟩, ⟨1202, "DU/2018/646"⟩, ⟨1215, "DU/2004/2135"⟩, ⟨1217, "DU/2004/2135"⟩, ⟨1223, "DU/2006/1658"⟩, ⟨1223, "DU/2014/1146"⟩, ⟨1223, "DU/2022/1079"⟩, ⟨1233, "DU/2004/2135"⟩, ⟨1234, "DU/2004/2135"⟩, ⟨1235, "DU/2019/2019"⟩, ⟨1276, "DU/2009/419"⟩, ⟨1359, "DU/2005/684"⟩, ⟨1400, "DU/2005/684"⟩, ⟨1422, "DU/2002/1674"⟩, ⟨1473, "DU/2025/1211"⟩, ⟨1474, "DU/2025/620"⟩, ⟨1475, "DU/2019/2020"⟩, ⟨1497, "DU/2018/1532"⟩, ⟨1498, "DU/2025/637"⟩, ⟨1501, "DU/1997/152"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨79, "DU/2004/177"⟩, ⟨1442, "DU/2001/1406"⟩, ⟨1467, "DU/1991/408"⟩, ⟨1468, "DU/2001/1406"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_654
