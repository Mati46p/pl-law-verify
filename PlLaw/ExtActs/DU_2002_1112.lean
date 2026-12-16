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
  | "DU/2002/1112" => .obowiazujacy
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
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/731" => .obowiazujacy
  | "DU/2025/179" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/2002/676"⟩, ⟨42, "DU/1997/740"⟩, ⟨95, "DU/2003/717"⟩, ⟨96, "DU/2003/717"⟩, ⟨104, "DU/1974/141"⟩, ⟨136, "DU/1974/141"⟩, ⟨140, "DU/1974/141"⟩, ⟨141, "DU/1974/141"⟩, ⟨142, "DU/1974/141"⟩, ⟨147, "DU/1982/214"⟩, ⟨201, "DU/1964/93"⟩, ⟨208, "DU/2022/1715"⟩, ⟨210, "DU/2022/1715"⟩, ⟨240, "DU/2022/1715"⟩, ⟨241, "DU/2016/542"⟩, ⟨243, "DU/1960/168"⟩, ⟨245, "DU/2024/731"⟩, ⟨247, "DU/2006/1829"⟩, ⟨263, "DU/2022/1715"⟩, ⟨265, "DU/2022/1715"⟩, ⟨410, "DU/1966/151"⟩, ⟨412, "DU/1997/926"⟩, ⟨413, "DU/1960/168"⟩, ⟨477, "DU/2001/1198"⟩, ⟨548, "DU/2007/1170"⟩, ⟨581, "DU/2001/1353"⟩, ⟨588, "DU/2002/676"⟩, ⟨599, "DU/1960/168"⟩, ⟨726, "DU/1989/104"⟩, ⟨731, "DU/2018/1089"⟩, ⟨739, "DU/2008/1227"⟩, ⟨756, "DU/1989/163"⟩, ⟨766, "DU/2008/1227"⟩, ⟨779, "DU/2009/340"⟩, ⟨779, "DU/2018/1089"⟩, ⟨843, "DU/2005/1539"⟩, ⟨848, "DU/2005/1539"⟩, ⟨871, "DU/1966/151"⟩, ⟨872, "DU/2002/1955"⟩, ⟨963, "DU/2018/646"⟩, ⟨1050, "DU/1966/151"⟩, ⟨1113, "DU/1997/741"⟩, ⟨1124, "DU/1990/461"⟩, ⟨1135, "DU/2022/1715"⟩, ⟨1163, "DU/1993/211"⟩, ⟨1242, "DU/1964/93"⟩, ⟨1280, "DU/2004/880"⟩, ⟨1281, "DU/1995/78"⟩, ⟨1281, "DU/1991/444"⟩, ⟨1329, "DU/1991/351"⟩, ⟨1362, "DU/2009/340"⟩, ⟨1382, "DU/1989/163"⟩, ⟨1384, "DU/1991/131"⟩, ⟨1415, "DU/1989/163"⟩, ⟨1428, "DU/1989/163"⟩, ⟨1431, "DU/1991/131"⟩, ⟨1434, "DU/1997/741"⟩, ⟨1442, "DU/1989/163"⟩, ⟨1443, "DU/1991/444"⟩, ⟨1447, "DU/1989/163"⟩, ⟨1451, "DU/1994/414"⟩, ⟨1452, "DU/1997/741"⟩, ⟨1454, "DU/1997/741"⟩, ⟨1455, "DU/1991/444"⟩, ⟨1470, "DU/2022/655"⟩, ⟨1636, "DU/2018/646"⟩, ⟨1805, "DU/1974/141"⟩, ⟨1837, "DU/1974/141"⟩, ⟨1890, "DU/1960/168"⟩, ⟨2001, "DU/2013/628"⟩, ⟨2091, "DU/1990/461"⟩, ⟨2100, "DU/2009/504"⟩, ⟨2121, "DU/2024/1221"⟩, ⟨2132, "DU/2006/1829"⟩, ⟨2140, "DU/1994/591"⟩, ⟨2354, "DU/1974/141"⟩, ⟨2496, "DU/1990/461"⟩, ⟨2544, "DU/2006/1829"⟩, ⟨2734, "DU/2006/1829"⟩, ⟨2742, "DU/2001/1198"⟩, ⟨2751, "DU/2004/535"⟩, ⟨2949, "DU/2013/628"⟩, ⟨3243, "DU/2007/331"⟩, ⟨3261, "DU/1960/168"⟩, ⟨3313, "DU/2018/646"⟩, ⟨3314, "DU/2000/1037"⟩, ⟨3314, "DU/2018/1629"⟩, ⟨3321, "DU/1974/141"⟩, ⟨3359, "DU/1997/740"⟩, ⟨3362, "DU/1997/740"⟩, ⟨3414, "DU/1997/740"⟩, ⟨3648, "DU/2019/125"⟩, ⟨3655, "DU/1997/939"⟩, ⟨3655, "DU/2001/508"⟩, ⟨3655, "DU/2000/1250"⟩, ⟨3655, "DU/2001/1381"⟩, ⟨3655, "DU/2003/1568"⟩, ⟨3655, "DU/2004/880"⟩, ⟨3655, "DU/2005/1485"⟩, ⟨3655, "DU/2005/1538"⟩, ⟨3655, "DU/2019/1214"⟩, ⟨3702, "DU/2018/646"⟩, ⟨4023, "DU/2016/1823"⟩, ⟨4030, "DU/2016/1823"⟩, ⟨4041, "DU/2016/1823"⟩, ⟨4065, "DU/2016/1823"⟩, ⟨4067, "DU/2016/1823"⟩, ⟨4093, "DU/1964/93"⟩, ⟨4094, "DU/1964/93"⟩, ⟨4212, "DU/1974/141"⟩, ⟨4320, "DU/2024/1221"⟩, ⟨4326, "DU/1997/553"⟩, ⟨4346, "DU/1974/141"⟩, ⟨4350, "DU/1974/141"⟩, ⟨4358, "DU/2002/1112"⟩, ⟨4591, "DU/2025/179"⟩, ⟨4591, "DU/2025/374"⟩, ⟨4591, "DU/2024/731"⟩, ⟨4612, "DU/2025/31"⟩, ⟨4631, "DU/2024/1222"⟩, ⟨4637, "DU/2025/769"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4357, "DU/1962/153"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1112
