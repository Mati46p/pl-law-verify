import PlLaw.Ext

/-! DU/2002/1112: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1112
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1962/153" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2002/1955" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1829" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2022/1715" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/731" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/2002/676"⟩, ⟨26, "DU/2002/676"⟩, ⟨54, "DU/1997/740"⟩, ⟨110, "DU/2003/717"⟩, ⟨111, "DU/2003/717"⟩, ⟨119, "DU/1974/141"⟩, ⟨151, "DU/1974/141"⟩, ⟨155, "DU/1974/141"⟩, ⟨156, "DU/1974/141"⟩, ⟨157, "DU/1974/141"⟩, ⟨162, "DU/1982/214"⟩, ⟨216, "DU/1964/93"⟩, ⟨223, "DU/2022/1715"⟩, ⟨225, "DU/2022/1715"⟩, ⟨257, "DU/2006/1829"⟩, ⟨257, "DU/2022/1715"⟩, ⟨260, "DU/2016/542"⟩, ⟨266, "DU/1960/168"⟩, ⟨269, "DU/2024/731"⟩, ⟨270, "DU/2015/1223"⟩, ⟨276, "DU/2006/1829"⟩, ⟨292, "DU/2022/1715"⟩, ⟨294, "DU/2022/1715"⟩, ⟨442, "DU/1966/151"⟩, ⟨444, "DU/1997/926"⟩, ⟨445, "DU/1960/168"⟩, ⟨514, "DU/2001/1198"⟩, ⟨586, "DU/2007/1170"⟩, ⟨622, "DU/2001/1353"⟩, ⟨673, "DU/2002/676"⟩, ⟨674, "DU/2002/676"⟩, ⟨684, "DU/1960/168"⟩, ⟨808, "DU/1989/104"⟩, ⟨813, "DU/2018/1089"⟩, ⟨821, "DU/2008/1227"⟩, ⟨838, "DU/1989/163"⟩, ⟨847, "DU/2008/1227"⟩, ⟨848, "DU/2008/1227"⟩, ⟨861, "DU/2009/340"⟩, ⟨861, "DU/2018/1089"⟩, ⟨931, "DU/2005/1539"⟩, ⟨936, "DU/2005/1539"⟩, ⟨959, "DU/1966/151"⟩, ⟨960, "DU/2002/1955"⟩, ⟨1009, "DU/2018/646"⟩, ⟨1069, "DU/2018/646"⟩, ⟨1155, "DU/1966/151"⟩, ⟨1218, "DU/1997/741"⟩, ⟨1229, "DU/1990/461"⟩, ⟨1239, "DU/2022/1715"⟩, ⟨1267, "DU/1993/211"⟩, ⟨1342, "DU/1964/93"⟩, ⟨1380, "DU/2004/880"⟩, ⟨1381, "DU/1995/78"⟩, ⟨1381, "DU/1991/444"⟩, ⟨1429, "DU/1991/351"⟩, ⟨1462, "DU/2009/340"⟩, ⟨1481, "DU/1989/163"⟩, ⟨1483, "DU/1991/131"⟩, ⟨1493, "DU/1991/131"⟩, ⟨1513, "DU/1989/163"⟩, ⟨1526, "DU/1989/163"⟩, ⟨1529, "DU/1991/131"⟩, ⟨1532, "DU/1997/741"⟩, ⟨1540, "DU/1989/163"⟩, ⟨1541, "DU/1991/444"⟩, ⟨1545, "DU/1989/163"⟩, ⟨1549, "DU/1994/414"⟩, ⟨1550, "DU/1997/741"⟩, ⟨1552, "DU/1997/741"⟩, ⟨1553, "DU/1991/444"⟩, ⟨1568, "DU/2022/655"⟩, ⟨1741, "DU/2018/646"⟩, ⟨1907, "DU/1974/141"⟩, ⟨1939, "DU/1974/141"⟩, ⟨1992, "DU/1960/168"⟩, ⟨2102, "DU/2013/628"⟩, ⟨2193, "DU/1990/461"⟩, ⟨2202, "DU/2009/504"⟩, ⟨2223, "DU/2024/1221"⟩, ⟨2234, "DU/2006/1829"⟩, ⟨2242, "DU/1994/591"⟩, ⟨2450, "DU/1974/141"⟩, ⟨2590, "DU/1990/461"⟩, ⟨2592, "DU/1990/461"⟩, ⟨2638, "DU/2006/1829"⟩, ⟨2824, "DU/2006/1829"⟩, ⟨2832, "DU/2001/1198"⟩, ⟨2840, "DU/2004/535"⟩, ⟨3032, "DU/2013/628"⟩, ⟨3321, "DU/2007/331"⟩, ⟨3339, "DU/1960/168"⟩, ⟨3390, "DU/2018/646"⟩, ⟨3391, "DU/2000/1037"⟩, ⟨3391, "DU/2018/1629"⟩, ⟨3398, "DU/1974/141"⟩, ⟨3436, "DU/1997/740"⟩, ⟨3439, "DU/1997/740"⟩, ⟨3495, "DU/1997/740"⟩, ⟨3724, "DU/2019/125"⟩, ⟨3731, "DU/1997/939"⟩, ⟨3731, "DU/2001/508"⟩, ⟨3731, "DU/2000/1250"⟩, ⟨3731, "DU/2001/1381"⟩, ⟨3731, "DU/2003/1568"⟩, ⟨3731, "DU/2004/880"⟩, ⟨3731, "DU/2005/1485"⟩, ⟨3731, "DU/2005/1538"⟩, ⟨3731, "DU/2019/1214"⟩, ⟨3777, "DU/2018/646"⟩, ⟨4090, "DU/2016/1823"⟩, ⟨4097, "DU/2016/1823"⟩, ⟨4108, "DU/2016/1823"⟩, ⟨4131, "DU/2016/1823"⟩, ⟨4133, "DU/2016/1823"⟩, ⟨4157, "DU/1964/93"⟩, ⟨4158, "DU/1964/93"⟩, ⟨4275, "DU/1974/141"⟩, ⟨4397, "DU/2024/1221"⟩, ⟨4402, "DU/1997/553"⟩, ⟨4432, "DU/1974/141"⟩, ⟨4436, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4443, "DU/1962/153"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1112
