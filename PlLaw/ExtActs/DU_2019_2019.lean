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
  | "DU/2022/655" => .obowiazujacy
  | "DU/2025/1165" => .obowiazujacy
  | "DU/2025/1173" => .obowiazujacy
  | "DU/2025/1235" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | "DU/2025/794" => .obowiazujacy
  | "DU/2026/252" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2025/794"⟩, ⟨36, "DU/2009/1240"⟩, ⟨84, "DU/2014/915"⟩, ⟨106, "DU/2002/1204"⟩, ⟨107, "DU/2009/1240"⟩, ⟨125, "DU/1964/93"⟩, ⟨156, "DU/2002/1204"⟩, ⟨166, "DU/2009/1240"⟩, ⟨177, "DU/2002/1069"⟩, ⟨178, "DU/2002/1069"⟩, ⟨188, "DU/2005/1538"⟩, ⟨189, "DU/2005/1538"⟩, ⟨195, "DU/2016/1920"⟩, ⟨196, "DU/2018/1668"⟩, ⟨197, "DU/2019/53"⟩, ⟨202, "DU/1991/425"⟩, ⟨203, "DU/2015/1777"⟩, ⟨205, "DU/2015/1777"⟩, ⟨207, "DU/1998/1117"⟩, ⟨209, "DU/1994/600"⟩, ⟨210, "DU/2016/996"⟩, ⟨211, "DU/2016/996"⟩, ⟨212, "DU/2016/996"⟩, ⟨216, "DU/2010/226"⟩, ⟨221, "DU/2009/308"⟩, ⟨222, "DU/1997/938"⟩, ⟨227, "DU/2010/1228"⟩, ⟨281, "DU/1993/211"⟩, ⟨332, "DU/2016/1920"⟩, ⟨333, "DU/2016/1920"⟩, ⟨350, "DU/2016/1920"⟩, ⟨351, "DU/2016/1920"⟩, ⟨381, "DU/1994/414"⟩, ⟨382, "DU/1994/414"⟩, ⟨508, "DU/1997/553"⟩, ⟨533, "DU/2005/565"⟩, ⟨542, "DU/2021/464"⟩, ⟨543, "DU/2012/1529"⟩, ⟨637, "DU/2007/331"⟩, ⟨681, "DU/1997/776"⟩, ⟨681, "DU/2025/620"⟩, ⟨682, "DU/2011/887"⟩, ⟨683, "DU/1997/557"⟩, ⟨684, "DU/1994/535"⟩, ⟨685, "DU/2004/593"⟩, ⟨686, "DU/2003/1176"⟩, ⟨688, "DU/2005/141"⟩, ⟨694, "DU/1974/141"⟩, ⟨703, "DU/2025/620"⟩, ⟨704, "DU/2011/887"⟩, ⟨706, "DU/1997/776"⟩, ⟨707, "DU/2003/1143"⟩, ⟨722, "DU/2000/1158"⟩, ⟨772, "DU/2004/881"⟩, ⟨788, "DU/2016/542"⟩, ⟨800, "DU/1994/414"⟩, ⟨837, "DU/2010/857"⟩, ⟨837, "DU/2011/696"⟩, ⟨840, "DU/2012/769"⟩, ⟨842, "DU/2012/769"⟩, ⟨847, "DU/2007/331"⟩, ⟨848, "DU/2007/331"⟩, ⟨849, "DU/2018/723"⟩, ⟨895, "DU/2025/1235"⟩, ⟨937, "DU/2025/1235"⟩, ⟨951, "DU/2005/565"⟩, ⟨964, "DU/2025/1235"⟩, ⟨965, "DU/2025/1235"⟩, ⟨966, "DU/2025/1235"⟩, ⟨1407, "DU/2000/1099"⟩, ⟨1434, "DU/2009/100"⟩, ⟨1495, "DU/2002/1679"⟩, ⟨1505, "DU/2004/535"⟩, ⟨1522, "DU/1993/211"⟩, ⟨1531, "DU/2018/1560"⟩, ⟨1532, "DU/2018/1560"⟩, ⟨1731, "DU/2005/565"⟩, ⟨1906, "DU/2021/464"⟩, ⟨1907, "DU/1998/1117"⟩, ⟨2024, "DU/1994/414"⟩, ⟨2186, "DU/2022/1812"⟩, ⟨2196, "DU/2015/478"⟩, ⟨2196, "DU/2016/831"⟩, ⟨2201, "DU/1994/591"⟩, ⟨2206, "DU/1994/591"⟩, ⟨2211, "DU/1994/591"⟩, ⟨2429, "DU/2004/881"⟩, ⟨2445, "DU/2016/542"⟩, ⟨2456, "DU/2012/1529"⟩, ⟨2459, "DU/2012/1529"⟩, ⟨2480, "DU/2010/1228"⟩, ⟨2482, "DU/2010/1228"⟩, ⟨2490, "DU/2010/1228"⟩, ⟨2727, "DU/2002/1679"⟩, ⟨2727, "DU/2018/2215"⟩, ⟨2777, "DU/2000/1158"⟩, ⟨2780, "DU/1996/703"⟩, ⟨2833, "DU/2000/1158"⟩, ⟨2837, "DU/1996/703"⟩, ⟨2908, "DU/1964/296"⟩, ⟨2909, "DU/1964/93"⟩, ⟨2957, "DU/1964/93"⟩, ⟨2962, "DU/2011/1092"⟩, ⟨3077, "DU/2010/1228"⟩, ⟨3097, "DU/1997/679"⟩, ⟨3136, "DU/2010/1228"⟩, ⟨3163, "DU/2010/1228"⟩, ⟨3174, "DU/1974/141"⟩, ⟨3176, "DU/1999/1255"⟩, ⟨3314, "DU/1998/1118"⟩, ⟨3315, "DU/1974/141"⟩, ⟨3326, "DU/2012/1529"⟩, ⟨3326, "DU/2020/2320"⟩, ⟨3412, "DU/2025/1235"⟩, ⟨3413, "DU/2025/1235"⟩, ⟨3471, "DU/2005/1398"⟩, ⟨3477, "DU/2018/1668"⟩, ⟨3486, "DU/2005/1398"⟩, ⟨3556, "DU/1964/296"⟩, ⟨3566, "DU/1966/151"⟩, ⟨3577, "DU/2025/1235"⟩, ⟨3584, "DU/1964/296"⟩, ⟨3619, "DU/1964/296"⟩, ⟨3622, "DU/2012/1529"⟩, ⟨3622, "DU/2020/2320"⟩, ⟨3624, "DU/1964/296"⟩, ⟨3640, "DU/1964/296"⟩, ⟨3643, "DU/2025/1235"⟩, ⟨3649, "DU/1964/296"⟩, ⟨3650, "DU/1964/296"⟩, ⟨3661, "DU/1964/296"⟩, ⟨3664, "DU/2016/2261"⟩, ⟨3665, "DU/1964/296"⟩, ⟨3666, "DU/2009/1240"⟩, ⟨3672, "DU/2011/1092"⟩, ⟨3689, "DU/2011/1092"⟩, ⟨3718, "DU/2005/1398"⟩, ⟨3735, "DU/2004/1206"⟩, ⟨3735, "DU/2006/1658"⟩, ⟨3735, "DU/2014/1146"⟩, ⟨3735, "DU/2007/427"⟩, ⟨3735, "DU/2015/349"⟩, ⟨3735, "DU/2004/593"⟩, ⟨3828, "DU/2019/2020"⟩, ⟨3829, "DU/2025/1173"⟩, ⟨3836, "DU/2025/1235"⟩, ⟨3837, "DU/2025/1165"⟩, ⟨3842, "DU/2025/794"⟩, ⟨3845, "DU/2025/620"⟩, ⟨3854, "DU/2026/252"⟩, ⟨3872, "DU/2022/655"⟩, ⟨3876, "DU/2025/769"⟩, ⟨3901, "DU/2019/2020"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2658, "DU/2001/804"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_2019
