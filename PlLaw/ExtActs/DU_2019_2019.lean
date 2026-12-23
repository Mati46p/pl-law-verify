import PlLaw.Ext

/-! DU/2019/2019: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_2019
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/881" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/141" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/308" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/226" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/769" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/915" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2022/1812" => .obowiazujacy
  | "DU/2025/1235" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨32, "DU/2009/1240"⟩, ⟨83, "DU/2014/915"⟩, ⟨105, "DU/2002/1204"⟩, ⟨106, "DU/2009/1240"⟩, ⟨124, "DU/1964/93"⟩, ⟨155, "DU/2002/1204"⟩, ⟨165, "DU/2009/1240"⟩, ⟨175, "DU/2002/1069"⟩, ⟨176, "DU/2002/1069"⟩, ⟨186, "DU/2005/1538"⟩, ⟨187, "DU/2005/1538"⟩, ⟨193, "DU/2016/1920"⟩, ⟨194, "DU/2018/1668"⟩, ⟨196, "DU/2019/53"⟩, ⟨201, "DU/1991/425"⟩, ⟨202, "DU/2015/1777"⟩, ⟨204, "DU/2015/1777"⟩, ⟨206, "DU/1998/1117"⟩, ⟨208, "DU/1994/600"⟩, ⟨209, "DU/2016/996"⟩, ⟨210, "DU/2016/996"⟩, ⟨211, "DU/2016/996"⟩, ⟨216, "DU/2010/226"⟩, ⟨221, "DU/2009/308"⟩, ⟨222, "DU/1997/938"⟩, ⟨227, "DU/2010/1228"⟩, ⟨279, "DU/1993/211"⟩, ⟨330, "DU/2016/1920"⟩, ⟨331, "DU/2016/1920"⟩, ⟨348, "DU/2016/1920"⟩, ⟨349, "DU/2016/1920"⟩, ⟨379, "DU/1994/414"⟩, ⟨380, "DU/1994/414"⟩, ⟨506, "DU/1997/553"⟩, ⟨531, "DU/2005/565"⟩, ⟨540, "DU/2021/464"⟩, ⟨541, "DU/2012/1529"⟩, ⟨636, "DU/2007/331"⟩, ⟨681, "DU/1997/776"⟩, ⟨682, "DU/2025/620"⟩, ⟨683, "DU/2025/620"⟩, ⟨684, "DU/2011/887"⟩, ⟨685, "DU/1997/557"⟩, ⟨686, "DU/1994/535"⟩, ⟨687, "DU/2004/593"⟩, ⟨688, "DU/2003/1176"⟩, ⟨690, "DU/2005/141"⟩, ⟨696, "DU/1974/141"⟩, ⟨706, "DU/2025/620"⟩, ⟨707, "DU/2025/620"⟩, ⟨708, "DU/2011/887"⟩, ⟨710, "DU/1997/776"⟩, ⟨711, "DU/2003/1143"⟩, ⟨726, "DU/2000/1158"⟩, ⟨776, "DU/2004/881"⟩, ⟨792, "DU/2016/542"⟩, ⟨804, "DU/1994/414"⟩, ⟨841, "DU/2010/857"⟩, ⟨841, "DU/2011/696"⟩, ⟨844, "DU/2012/769"⟩, ⟨846, "DU/2012/769"⟩, ⟨850, "DU/2007/331"⟩, ⟨851, "DU/2007/331"⟩, ⟨852, "DU/2018/723"⟩, ⟨899, "DU/2025/1235"⟩, ⟨942, "DU/2025/1235"⟩, ⟨943, "DU/2025/1235"⟩, ⟨958, "DU/2005/565"⟩, ⟨971, "DU/2025/1235"⟩, ⟨972, "DU/2025/1235"⟩, ⟨973, "DU/2025/1235"⟩, ⟨1415, "DU/2000/1099"⟩, ⟨1442, "DU/2009/100"⟩, ⟨1503, "DU/2002/1679"⟩, ⟨1513, "DU/2004/535"⟩, ⟨1531, "DU/1993/211"⟩, ⟨1541, "DU/2018/1560"⟩, ⟨1543, "DU/2018/1560"⟩, ⟨1739, "DU/2005/565"⟩, ⟨1911, "DU/2021/464"⟩, ⟨1912, "DU/1998/1117"⟩, ⟨2029, "DU/1994/414"⟩, ⟨2193, "DU/2022/1812"⟩, ⟨2203, "DU/2015/478"⟩, ⟨2203, "DU/2016/831"⟩, ⟨2208, "DU/1994/591"⟩, ⟨2213, "DU/1994/591"⟩, ⟨2218, "DU/1994/591"⟩, ⟨2439, "DU/2004/881"⟩, ⟨2455, "DU/2016/542"⟩, ⟨2466, "DU/2012/1529"⟩, ⟨2469, "DU/2012/1529"⟩, ⟨2491, "DU/2010/1228"⟩, ⟨2493, "DU/2010/1228"⟩, ⟨2501, "DU/2010/1228"⟩, ⟨2738, "DU/2002/1679"⟩, ⟨2738, "DU/2018/2215"⟩, ⟨2788, "DU/2000/1158"⟩, ⟨2791, "DU/1996/703"⟩, ⟨2843, "DU/2000/1158"⟩, ⟨2847, "DU/1996/703"⟩, ⟨2918, "DU/1964/296"⟩, ⟨2919, "DU/1964/93"⟩, ⟨2967, "DU/1964/93"⟩, ⟨2972, "DU/2011/1092"⟩, ⟨3087, "DU/2010/1228"⟩, ⟨3107, "DU/1997/679"⟩, ⟨3147, "DU/2010/1228"⟩, ⟨3174, "DU/2010/1228"⟩, ⟨3185, "DU/1974/141"⟩, ⟨3187, "DU/1999/1255"⟩, ⟨3325, "DU/1998/1118"⟩, ⟨3326, "DU/1974/141"⟩, ⟨3337, "DU/2012/1529"⟩, ⟨3337, "DU/2020/2320"⟩, ⟨3427, "DU/2025/1235"⟩, ⟨3428, "DU/2025/1235"⟩, ⟨3487, "DU/2005/1398"⟩, ⟨3493, "DU/2018/1668"⟩, ⟨3502, "DU/2005/1398"⟩, ⟨3573, "DU/1964/296"⟩, ⟨3583, "DU/1966/151"⟩, ⟨3593, "DU/2025/1235"⟩, ⟨3600, "DU/1964/296"⟩, ⟨3635, "DU/1964/296"⟩, ⟨3638, "DU/2012/1529"⟩, ⟨3638, "DU/2020/2320"⟩, ⟨3640, "DU/1964/296"⟩, ⟨3656, "DU/1964/296"⟩, ⟨3658, "DU/2025/1235"⟩, ⟨3664, "DU/1964/296"⟩, ⟨3665, "DU/1964/296"⟩, ⟨3676, "DU/1964/296"⟩, ⟨3679, "DU/2016/2261"⟩, ⟨3680, "DU/1964/296"⟩, ⟨3681, "DU/2009/1240"⟩, ⟨3687, "DU/2011/1092"⟩, ⟨3703, "DU/2011/1092"⟩, ⟨3732, "DU/2005/1398"⟩, ⟨3749, "DU/2004/1206"⟩, ⟨3749, "DU/2006/1658"⟩, ⟨3749, "DU/2014/1146"⟩, ⟨3749, "DU/2007/427"⟩, ⟨3749, "DU/2015/349"⟩, ⟨3749, "DU/2004/593"⟩, ⟨3840, "DU/2019/2020"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2669, "DU/2001/804"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_2019
