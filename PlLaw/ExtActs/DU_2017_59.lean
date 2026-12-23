import PlLaw.Ext

/-! DU/2017/59: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_59
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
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
  | "DU/2011/235" => .obowiazujacy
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
  | "DU/2026/451" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨46, "DU/2000/1158"⟩, ⟨78, "DU/1991/425"⟩, ⟨107, "DU/1991/235"⟩, ⟨107, "DU/1989/195"⟩, ⟨107, "DU/1989/92"⟩, ⟨107, "DU/1989/104"⟩, ⟨128, "DU/2017/2203"⟩, ⟨130, "DU/1982/19"⟩, ⟨235, "DU/1991/234"⟩, ⟨237, "DU/1982/19"⟩, ⟨253, "DU/1994/591"⟩, ⟨260, "DU/1994/591"⟩, ⟨274, "DU/1995/439"⟩, ⟨320, "DU/1974/141"⟩, ⟨321, "DU/1982/19"⟩, ⟨329, "DU/1982/19"⟩, ⟨330, "DU/1974/141"⟩, ⟨330, "DU/1982/19"⟩, ⟨462, "DU/2011/814"⟩, ⟨463, "DU/2018/1668"⟩, ⟨477, "DU/2011/814"⟩, ⟨483, "DU/2011/814"⟩, ⟨485, "DU/1989/92"⟩, ⟨529, "DU/1991/24"⟩, ⟨530, "DU/1991/24"⟩, ⟨553, "DU/2010/857"⟩, ⟨556, "DU/2010/857"⟩, ⟨630, "DU/2018/1668"⟩, ⟨631, "DU/2018/1668"⟩, ⟨645, "DU/2016/64"⟩, ⟨661, "DU/1974/141"⟩, ⟨665, "DU/2011/235"⟩, ⟨721, "DU/2009/1052"⟩, ⟨728, "DU/1994/535"⟩, ⟨779, "DU/1990/95"⟩, ⟨789, "DU/2001/1371"⟩, ⟨837, "DU/2011/814"⟩, ⟨854, "DU/2011/814"⟩, ⟨859, "DU/2011/814"⟩, ⟨881, "DU/2006/1658"⟩, ⟨895, "DU/2022/1079"⟩, ⟨907, "DU/2011/814"⟩, ⟨908, "DU/2011/814"⟩, ⟨916, "DU/2011/814"⟩, ⟨926, "DU/2011/814"⟩, ⟨941, "DU/2011/814"⟩, ⟨953, "DU/2018/1668"⟩, ⟨965, "DU/2016/64"⟩, ⟨978, "DU/2026/451"⟩, ⟨1002, "DU/2016/64"⟩, ⟨1013, "DU/2016/64"⟩, ⟨1023, "DU/2015/1240"⟩, ⟨1027, "DU/2016/64"⟩, ⟨1032, "DU/2016/64"⟩, ⟨1035, "DU/2016/64"⟩, ⟨1038, "DU/2011/814"⟩, ⟨1118, "DU/1960/168"⟩, ⟨1134, "DU/2006/1658"⟩, ⟨1134, "DU/2022/1079"⟩, ⟨1166, "DU/2022/655"⟩, ⟨1270, "DU/1997/557"⟩, ⟨1270, "DU/2022/1700"⟩, ⟨1290, "DU/1982/19"⟩, ⟨1291, "DU/1960/168"⟩, ⟨1304, "DU/1974/141"⟩, ⟨1317, "DU/2005/114"⟩, ⟨1318, "DU/1974/141"⟩, ⟨1396, "DU/2026/451"⟩, ⟨1511, "DU/2018/646"⟩, ⟨1576, "DU/2018/646"⟩, ⟨1578, "DU/1994/591"⟩, ⟨1608, "DU/1982/210"⟩, ⟨1621, "DU/1990/95"⟩, ⟨1621, "DU/1998/576"⟩, ⟨1622, "DU/2009/1240"⟩, ⟨1693, "DU/1990/95"⟩, ⟨1706, "DU/2009/1240"⟩, ⟨1707, "DU/2009/1240"⟩, ⟨1761, "DU/1990/95"⟩, ⟨1903, "DU/2011/654"⟩, ⟨1903, "DU/2004/2135"⟩, ⟨1914, "DU/1997/539"⟩, ⟨1965, "DU/2022/1700"⟩, ⟨1979, "DU/1993/78"⟩, ⟨1989, "DU/1991/234"⟩, ⟨2051, "DU/1991/234"⟩, ⟨2078, "DU/2004/593"⟩, ⟨2104, "DU/1991/234"⟩, ⟨2114, "DU/1997/553"⟩, ⟨2114, "DU/2005/1485"⟩, ⟨2119, "DU/1974/141"⟩, ⟨2132, "DU/2002/1679"⟩, ⟨2134, "DU/1974/141"⟩, ⟨2147, "DU/1974/141"⟩, ⟨2170, "DU/1998/1118"⟩, ⟨2171, "DU/1998/1118"⟩, ⟨2174, "DU/1974/141"⟩, ⟨2176, "DU/1989/92"⟩, ⟨2178, "DU/1974/141"⟩, ⟨2179, "DU/1974/141"⟩, ⟨2180, "DU/1989/92"⟩, ⟨2187, "DU/2004/1291"⟩, ⟨2196, "DU/2004/1291"⟩, ⟨2198, "DU/2016/64"⟩, ⟨2271, "DU/2009/417"⟩, ⟨2289, "DU/2002/1204"⟩, ⟨2305, "DU/2003/2255"⟩, ⟨2309, "DU/2003/2255"⟩, ⟨2325, "DU/1997/593"⟩, ⟨2326, "DU/2015/1569"⟩, ⟨2327, "DU/2011/151"⟩, ⟨2328, "DU/2011/151"⟩, ⟨2329, "DU/2019/2197"⟩, ⟨2377, "DU/2011/151"⟩, ⟨2504, "DU/2011/151"⟩, ⟨2534, "DU/1997/776"⟩, ⟨2536, "DU/2011/887"⟩, ⟨2545, "DU/1997/593"⟩, ⟨2546, "DU/2011/151"⟩, ⟨2547, "DU/2011/151"⟩, ⟨2548, "DU/2015/1569"⟩, ⟨2549, "DU/2019/2197"⟩, ⟨2554, "DU/1960/168"⟩, ⟨2561, "DU/2016/195"⟩, ⟨2563, "DU/2019/1818"⟩, ⟨2642, "DU/1991/400"⟩, ⟨2668, "DU/2013/1650"⟩, ⟨2672, "DU/2006/1043"⟩, ⟨2678, "DU/1999/999"⟩, ⟨2730, "DU/2026/451"⟩, ⟨2735, "DU/2022/1700"⟩, ⟨2771, "DU/2018/646"⟩, ⟨2837, "DU/2026/451"⟩, ⟨2842, "DU/2016/64"⟩, ⟨2917, "DU/2017/60"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_59
