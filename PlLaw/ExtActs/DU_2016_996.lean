import PlLaw.Ext

/-! DU/2016/996: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_996
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2008/525" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/308" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/226" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/173" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2023/1784" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨165, "DU/2000/1252"⟩, ⟨166, "DU/2015/1513"⟩, ⟨167, "DU/2005/1538"⟩, ⟨168, "DU/2001/1351"⟩, ⟨169, "DU/2012/855"⟩, ⟨170, "DU/1997/939"⟩, ⟨171, "DU/2003/535"⟩, ⟨194, "DU/2009/1240"⟩, ⟨200, "DU/2010/226"⟩, ⟨201, "DU/2009/1240"⟩, ⟨202, "DU/2016/2259"⟩, ⟨248, "DU/2017/2486"⟩, ⟨251, "DU/2004/1546"⟩, ⟨374, "DU/2010/226"⟩, ⟨376, "DU/1960/168"⟩, ⟨378, "DU/2002/1270"⟩, ⟨379, "DU/1960/168"⟩, ⟨409, "DU/2021/1177"⟩, ⟨415, "DU/2011/173"⟩, ⟨425, "DU/2011/1175"⟩, ⟨436, "DU/2011/1175"⟩, ⟨451, "DU/2003/873"⟩, ⟨467, "DU/2015/1844"⟩, ⟨468, "DU/2004/1546"⟩, ⟨469, "DU/1997/934"⟩, ⟨482, "DU/1994/414"⟩, ⟨484, "DU/1994/388"⟩, ⟨491, "DU/1974/141"⟩, ⟨492, "DU/1997/555"⟩, ⟨519, "DU/1997/553"⟩, ⟨566, "DU/2004/1205"⟩, ⟨567, "DU/2023/1843"⟩, ⟨583, "DU/2021/1177"⟩, ⟨618, "DU/2003/1152"⟩, ⟨618, "DU/2021/1177"⟩, ⟨640, "DU/1997/926"⟩, ⟨641, "DU/1997/553"⟩, ⟨692, "DU/2010/226"⟩, ⟨726, "DU/2010/226"⟩, ⟨751, "DU/2000/1037"⟩, ⟨764, "DU/1982/210"⟩, ⟨859, "DU/2003/844"⟩, ⟨1118, "DU/2010/226"⟩, ⟨1132, "DU/2010/226"⟩, ⟨1351, "DU/2004/871"⟩, ⟨1419, "DU/2006/1119"⟩, ⟨1540, "DU/2005/1539"⟩, ⟨1559, "DU/1982/210"⟩, ⟨1580, "DU/1997/938"⟩, ⟨1636, "DU/2000/1037"⟩, ⟨1637, "DU/2000/1037"⟩, ⟨1638, "DU/2000/1037"⟩, ⟨1640, "DU/2023/1784"⟩, ⟨1642, "DU/1982/210"⟩, ⟨1649, "DU/2003/592"⟩, ⟨1662, "DU/1974/141"⟩, ⟨1664, "DU/1974/141"⟩, ⟨1665, "DU/1991/234"⟩, ⟨1666, "DU/1974/141"⟩, ⟨1670, "DU/2010/226"⟩, ⟨1779, "DU/1964/296"⟩, ⟨1822, "DU/1994/591"⟩, ⟨1893, "DU/2004/871"⟩, ⟨1914, "DU/2009/308"⟩, ⟨1926, "DU/2004/871"⟩, ⟨1960, "DU/2004/871"⟩, ⟨2028, "DU/2004/871"⟩, ⟨2031, "DU/2004/871"⟩, ⟨2036, "DU/1964/93"⟩, ⟨2055, "DU/1960/168"⟩, ⟨2068, "DU/2007/331"⟩, ⟨2133, "DU/2017/1089"⟩, ⟨2135, "DU/1993/211"⟩, ⟨2164, "DU/2000/1037"⟩, ⟨2164, "DU/1964/296"⟩, ⟨2203, "DU/2003/592"⟩, ⟨2210, "DU/2005/1537"⟩, ⟨2218, "DU/1960/168"⟩, ⟨2219, "DU/1960/168"⟩, ⟨2228, "DU/2000/1037"⟩, ⟨2231, "DU/2000/1037"⟩, ⟨2241, "DU/1960/168"⟩, ⟨2330, "DU/2000/1037"⟩, ⟨2343, "DU/1982/210"⟩, ⟨2443, "DU/1982/147"⟩, ⟨2443, "DU/1996/703"⟩, ⟨2461, "DU/2004/1546"⟩, ⟨2463, "DU/2003/592"⟩, ⟨2471, "DU/2015/238"⟩, ⟨2532, "DU/2000/1037"⟩, ⟨2539, "DU/2000/1037"⟩, ⟨2671, "DU/1974/141"⟩, ⟨2672, "DU/1991/234"⟩, ⟨2673, "DU/1974/141"⟩, ⟨2691, "DU/2000/1037"⟩, ⟨2692, "DU/2000/1037"⟩, ⟨2693, "DU/2000/1037"⟩, ⟨2720, "DU/1964/93"⟩, ⟨2791, "DU/2009/1240"⟩, ⟨2860, "DU/1994/591"⟩, ⟨3165, "DU/1994/591"⟩, ⟨3169, "DU/2017/1089"⟩, ⟨3178, "DU/2004/1546"⟩, ⟨3184, "DU/2009/1240"⟩, ⟨3190, "DU/1964/296"⟩, ⟨3191, "DU/1964/296"⟩, ⟨3197, "DU/1997/484"⟩, ⟨3201, "DU/1994/627"⟩, ⟨3255, "DU/2010/226"⟩, ⟨3258, "DU/2010/226"⟩, ⟨3260, "DU/2010/226"⟩, ⟨3277, "DU/2010/226"⟩, ⟨3283, "DU/2010/226"⟩, ⟨3319, "DU/2010/1228"⟩, ⟨3322, "DU/2006/1119"⟩, ⟨3326, "DU/2005/1537"⟩, ⟨3365, "DU/1982/210"⟩, ⟨3365, "DU/2000/1037"⟩, ⟨3485, "DU/1997/938"⟩, ⟨3518, "DU/1992/86"⟩, ⟨3530, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2695, "DU/2008/525"⟩, ⟨3574, "DU/1995/18"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_996
