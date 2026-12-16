import PlLaw.Ext

/-! DU/2017/59: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_59
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/195" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/235" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1993/78" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1052" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/2197" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2025/1160" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2026/187" => .obowiazujacy
  | "DU/2026/203" => .obowiazujacy
  | "DU/2026/451" => .obowiazujacy
  | "DU/2026/504" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨45, "DU/2000/1158"⟩, ⟨75, "DU/1991/425"⟩, ⟨105, "DU/1991/235"⟩, ⟨105, "DU/1989/195"⟩, ⟨105, "DU/1989/92"⟩, ⟨105, "DU/1989/104"⟩, ⟨126, "DU/2017/2203"⟩, ⟨128, "DU/1982/19"⟩, ⟨231, "DU/1991/234"⟩, ⟨233, "DU/1982/19"⟩, ⟨249, "DU/1994/591"⟩, ⟨256, "DU/1994/591"⟩, ⟨270, "DU/1995/439"⟩, ⟨310, "DU/1974/141"⟩, ⟨311, "DU/1982/19"⟩, ⟨316, "DU/2026/187"⟩, ⟨318, "DU/1982/19"⟩, ⟨319, "DU/1974/141"⟩, ⟨319, "DU/1982/19"⟩, ⟨446, "DU/2011/814"⟩, ⟨447, "DU/2018/1668"⟩, ⟨456, "DU/2011/814"⟩, ⟨461, "DU/2011/814"⟩, ⟨463, "DU/1989/92"⟩, ⟨494, "DU/1991/24"⟩, ⟨495, "DU/1991/24"⟩, ⟨511, "DU/2010/857"⟩, ⟨514, "DU/2010/857"⟩, ⟨588, "DU/2018/1668"⟩, ⟨589, "DU/2018/1668"⟩, ⟨600, "DU/2016/64"⟩, ⟨616, "DU/1974/141"⟩, ⟨674, "DU/2009/1052"⟩, ⟨682, "DU/1994/535"⟩, ⟨727, "DU/1990/95"⟩, ⟨736, "DU/2001/1371"⟩, ⟨784, "DU/2011/814"⟩, ⟨801, "DU/2011/814"⟩, ⟨806, "DU/2011/814"⟩, ⟨828, "DU/2006/1658"⟩, ⟨842, "DU/2022/1079"⟩, ⟨854, "DU/2011/814"⟩, ⟨855, "DU/2011/814"⟩, ⟨863, "DU/2011/814"⟩, ⟨873, "DU/2011/814"⟩, ⟨888, "DU/2011/814"⟩, ⟨900, "DU/2018/1668"⟩, ⟨912, "DU/2016/64"⟩, ⟨924, "DU/2025/620"⟩, ⟨924, "DU/2026/451"⟩, ⟨948, "DU/2016/64"⟩, ⟨960, "DU/2016/64"⟩, ⟨970, "DU/2015/1240"⟩, ⟨974, "DU/2016/64"⟩, ⟨979, "DU/2016/64"⟩, ⟨983, "DU/2016/64"⟩, ⟨985, "DU/2011/814"⟩, ⟨1068, "DU/1960/168"⟩, ⟨1083, "DU/2006/1658"⟩, ⟨1083, "DU/2022/1079"⟩, ⟨1115, "DU/2022/655"⟩, ⟨1219, "DU/1997/557"⟩, ⟨1219, "DU/2022/1700"⟩, ⟨1239, "DU/1982/19"⟩, ⟨1240, "DU/1960/168"⟩, ⟨1252, "DU/1974/141"⟩, ⟨1265, "DU/2005/114"⟩, ⟨1266, "DU/1974/141"⟩, ⟨1340, "DU/2025/620"⟩, ⟨1340, "DU/2026/451"⟩, ⟨1451, "DU/2018/646"⟩, ⟨1519, "DU/1990/95"⟩, ⟨1519, "DU/1998/576"⟩, ⟨1520, "DU/2009/1240"⟩, ⟨1589, "DU/1990/95"⟩, ⟨1602, "DU/2009/1240"⟩, ⟨1603, "DU/2009/1240"⟩, ⟨1644, "DU/1990/95"⟩, ⟨1761, "DU/2011/654"⟩, ⟨1761, "DU/2004/2135"⟩, ⟨1772, "DU/1997/539"⟩, ⟨1816, "DU/2022/1700"⟩, ⟨1830, "DU/1993/78"⟩, ⟨1840, "DU/1991/234"⟩, ⟨1902, "DU/1991/234"⟩, ⟨1930, "DU/2004/593"⟩, ⟨1956, "DU/1991/234"⟩, ⟨1966, "DU/1997/553"⟩, ⟨1966, "DU/2005/1485"⟩, ⟨1971, "DU/1974/141"⟩, ⟨1984, "DU/2002/1679"⟩, ⟨1986, "DU/1974/141"⟩, ⟨1999, "DU/1974/141"⟩, ⟨2022, "DU/1998/1118"⟩, ⟨2023, "DU/1998/1118"⟩, ⟨2026, "DU/1974/141"⟩, ⟨2028, "DU/1989/92"⟩, ⟨2030, "DU/1974/141"⟩, ⟨2031, "DU/1974/141"⟩, ⟨2032, "DU/1989/92"⟩, ⟨2038, "DU/2004/1291"⟩, ⟨2047, "DU/2004/1291"⟩, ⟨2049, "DU/2016/64"⟩, ⟨2123, "DU/2009/417"⟩, ⟨2141, "DU/2002/1204"⟩, ⟨2157, "DU/2003/2255"⟩, ⟨2161, "DU/2003/2255"⟩, ⟨2177, "DU/1997/593"⟩, ⟨2179, "DU/2011/151"⟩, ⟨2180, "DU/2011/151"⟩, ⟨2181, "DU/2019/2197"⟩, ⟨2383, "DU/1997/776"⟩, ⟨2385, "DU/2011/887"⟩, ⟨2394, "DU/1997/593"⟩, ⟨2394, "DU/2011/151"⟩, ⟨2394, "DU/2015/1569"⟩, ⟨2394, "DU/2019/2197"⟩, ⟨2399, "DU/1960/168"⟩, ⟨2406, "DU/2016/195"⟩, ⟨2408, "DU/2019/1818"⟩, ⟨2485, "DU/1991/400"⟩, ⟨2513, "DU/2013/1650"⟩, ⟨2517, "DU/2006/1043"⟩, ⟨2523, "DU/1999/999"⟩, ⟨2573, "DU/2025/620"⟩, ⟨2573, "DU/2026/451"⟩, ⟨2578, "DU/2022/1700"⟩, ⟨2615, "DU/2018/646"⟩, ⟨2677, "DU/2025/620"⟩, ⟨2677, "DU/2026/451"⟩, ⟨2682, "DU/2016/64"⟩, ⟨2758, "DU/2017/60"⟩, ⟨2759, "DU/2026/504"⟩, ⟨2767, "DU/2026/187"⟩, ⟨2782, "DU/2025/1160"⟩, ⟨2799, "DU/2026/451"⟩, ⟨2878, "DU/2026/203"⟩, ⟨2883, "DU/2017/60"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_59
