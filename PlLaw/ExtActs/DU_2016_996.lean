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
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/68" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2017/724" => .obowiazujacy
  | "DU/2018/685" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1784" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2025/1069" => .obowiazujacy
  | "DU/2025/1844" => .obowiazujacy
  | "DU/2026/176" => .obowiazujacy
  | "DU/2026/331" => .obowiazujacy
  | "DU/2026/340" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨158, "DU/2000/1252"⟩, ⟨159, "DU/2015/1513"⟩, ⟨160, "DU/2005/1538"⟩, ⟨161, "DU/2001/1351"⟩, ⟨162, "DU/2012/855"⟩, ⟨163, "DU/1997/939"⟩, ⟨164, "DU/2003/535"⟩, ⟨187, "DU/2009/1240"⟩, ⟨192, "DU/2010/226"⟩, ⟨194, "DU/2009/1240"⟩, ⟨195, "DU/2016/2259"⟩, ⟨241, "DU/2017/2486"⟩, ⟨244, "DU/2004/1546"⟩, ⟨368, "DU/2010/226"⟩, ⟨371, "DU/1960/168"⟩, ⟨373, "DU/2002/1270"⟩, ⟨374, "DU/1960/168"⟩, ⟨404, "DU/2021/1177"⟩, ⟨410, "DU/2011/173"⟩, ⟨416, "DU/2011/1175"⟩, ⟨427, "DU/2011/1175"⟩, ⟨442, "DU/2003/873"⟩, ⟨458, "DU/2015/1844"⟩, ⟨459, "DU/2004/1546"⟩, ⟨460, "DU/1997/934"⟩, ⟨473, "DU/1994/414"⟩, ⟨475, "DU/1994/388"⟩, ⟨483, "DU/1974/141"⟩, ⟨485, "DU/1997/555"⟩, ⟨512, "DU/1997/553"⟩, ⟨560, "DU/2004/1205"⟩, ⟨561, "DU/2023/1843"⟩, ⟨578, "DU/2021/1177"⟩, ⟨613, "DU/2003/1152"⟩, ⟨613, "DU/2021/1177"⟩, ⟨635, "DU/1997/926"⟩, ⟨636, "DU/1997/553"⟩, ⟨689, "DU/2010/226"⟩, ⟨723, "DU/2010/226"⟩, ⟨748, "DU/2000/1037"⟩, ⟨761, "DU/1982/210"⟩, ⟨1105, "DU/2010/226"⟩, ⟨1117, "DU/2010/226"⟩, ⟨1325, "DU/2004/871"⟩, ⟨1392, "DU/2006/1119"⟩, ⟨1517, "DU/2005/1539"⟩, ⟨1536, "DU/1982/210"⟩, ⟨1557, "DU/1997/938"⟩, ⟨1614, "DU/2000/1037"⟩, ⟨1615, "DU/2000/1037"⟩, ⟨1616, "DU/2023/1784"⟩, ⟨1618, "DU/1982/210"⟩, ⟨1625, "DU/2003/592"⟩, ⟨1638, "DU/1974/141"⟩, ⟨1640, "DU/1974/141"⟩, ⟨1641, "DU/1991/234"⟩, ⟨1642, "DU/1974/141"⟩, ⟨1646, "DU/2010/226"⟩, ⟨1756, "DU/1964/296"⟩, ⟨1799, "DU/1994/591"⟩, ⟨1869, "DU/2004/871"⟩, ⟨1890, "DU/2009/308"⟩, ⟨1902, "DU/2004/871"⟩, ⟨1936, "DU/2004/871"⟩, ⟨2002, "DU/2004/871"⟩, ⟨2005, "DU/2004/871"⟩, ⟨2010, "DU/1964/93"⟩, ⟨2029, "DU/1960/168"⟩, ⟨2042, "DU/2007/331"⟩, ⟨2107, "DU/2017/1089"⟩, ⟨2109, "DU/1993/211"⟩, ⟨2138, "DU/2000/1037"⟩, ⟨2138, "DU/1964/296"⟩, ⟨2178, "DU/2003/592"⟩, ⟨2185, "DU/2005/1537"⟩, ⟨2193, "DU/1960/168"⟩, ⟨2194, "DU/1960/168"⟩, ⟨2203, "DU/2000/1037"⟩, ⟨2206, "DU/2000/1037"⟩, ⟨2216, "DU/1960/168"⟩, ⟨2298, "DU/2000/1037"⟩, ⟨2311, "DU/1982/210"⟩, ⟨2409, "DU/1982/147"⟩, ⟨2409, "DU/1996/703"⟩, ⟨2428, "DU/2004/1546"⟩, ⟨2430, "DU/2003/592"⟩, ⟨2438, "DU/2015/238"⟩, ⟨2499, "DU/2000/1037"⟩, ⟨2506, "DU/2000/1037"⟩, ⟨2642, "DU/1974/141"⟩, ⟨2643, "DU/1991/234"⟩, ⟨2644, "DU/1974/141"⟩, ⟨2662, "DU/2000/1037"⟩, ⟨2663, "DU/2000/1037"⟩, ⟨2664, "DU/2000/1037"⟩, ⟨2691, "DU/1964/93"⟩, ⟨2763, "DU/2009/1240"⟩, ⟨3138, "DU/1994/591"⟩, ⟨3142, "DU/2017/1089"⟩, ⟨3151, "DU/2004/1546"⟩, ⟨3157, "DU/2009/1240"⟩, ⟨3163, "DU/1964/296"⟩, ⟨3164, "DU/1964/296"⟩, ⟨3170, "DU/1997/484"⟩, ⟨3174, "DU/1994/627"⟩, ⟨3228, "DU/2010/226"⟩, ⟨3231, "DU/2010/226"⟩, ⟨3233, "DU/2010/226"⟩, ⟨3250, "DU/2010/226"⟩, ⟨3256, "DU/2010/226"⟩, ⟨3292, "DU/2010/1228"⟩, ⟨3295, "DU/2006/1119"⟩, ⟨3299, "DU/2005/1537"⟩, ⟨3338, "DU/1982/210"⟩, ⟨3338, "DU/2000/1037"⟩, ⟨3426, "DU/1997/938"⟩, ⟨3461, "DU/1992/86"⟩, ⟨3473, "DU/1974/141"⟩, ⟨3520, "DU/2026/340"⟩, ⟨3524, "DU/2025/1069"⟩, ⟨3527, "DU/2025/1844"⟩, ⟨3531, "DU/2026/176"⟩, ⟨3549, "DU/2018/685"⟩, ⟨3554, "DU/2026/331"⟩, ⟨3557, "DU/2023/1723"⟩, ⟨3559, "DU/2017/724"⟩, ⟨3576, "DU/2000/1252"⟩, ⟨3577, "DU/1997/939"⟩, ⟨3578, "DU/2012/855"⟩, ⟨3579, "DU/2005/1538"⟩, ⟨3580, "DU/2003/535"⟩, ⟨3581, "DU/2015/978"⟩, ⟨3582, "DU/1982/210"⟩, ⟨3583, "DU/2016/68"⟩, ⟨3584, "DU/2000/1037"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2666, "DU/2008/525"⟩, ⟨3517, "DU/1995/18"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_996
