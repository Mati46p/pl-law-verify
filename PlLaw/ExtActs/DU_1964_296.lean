import PlLaw.Ext

/-! DU/1964/296: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1964_296
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2014/1585" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2015/1634" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/416" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1666" => .obowiazujacy
  | "DU/2021/1981" => .obowiazujacy
  | "DU/2021/2262" => .obowiazujacy
  | "DU/2021/36" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2127" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2025/1172" => .obowiazujacy
  | "DU/2025/1302" => .obowiazujacy
  | "DU/2025/1661" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2026/26" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨17, "DU/2001/1070"⟩, ⟨68, "DU/1964/93"⟩, ⟨97, "DU/1964/93"⟩, ⟨98, "DU/1964/93"⟩, ⟨227, "DU/1964/93"⟩, ⟨353, "DU/2015/1255"⟩, ⟨354, "DU/1997/553"⟩, ⟨355, "DU/1964/93"⟩, ⟨357, "DU/1997/555"⟩, ⟨358, "DU/1964/93"⟩, ⟨359, "DU/1964/93"⟩, ⟨503, "DU/2012/1529"⟩, ⟨503, "DU/2018/771"⟩, ⟨529, "DU/1997/769"⟩, ⟨536, "DU/2012/1529"⟩, ⟨550, "DU/2012/1529"⟩, ⟨551, "DU/2012/1529"⟩, ⟨694, "DU/1964/93"⟩, ⟨705, "DU/2016/996"⟩, ⟨731, "DU/2003/535"⟩, ⟨1120, "DU/1964/93"⟩, ⟨1525, "DU/2018/5"⟩, ⟨1874, "DU/2000/1037"⟩, ⟨1921, "DU/1964/93"⟩, ⟨2004, "DU/1974/141"⟩, ⟨2006, "DU/1974/141"⟩, ⟨2020, "DU/2016/996"⟩, ⟨2029, "DU/1998/887"⟩, ⟨2034, "DU/1998/887"⟩, ⟨2035, "DU/1998/887"⟩, ⟨2041, "DU/1960/168"⟩, ⟨2057, "DU/1998/887"⟩, ⟨2069, "DU/2018/646"⟩, ⟨2072, "DU/2007/331"⟩, ⟨2073, "DU/2021/2262"⟩, ⟨2074, "DU/2007/331"⟩, ⟨2075, "DU/2007/331"⟩, ⟨2093, "DU/2007/331"⟩, ⟨2116, "DU/2007/331"⟩, ⟨2126, "DU/2007/331"⟩, ⟨2143, "DU/1997/348"⟩, ⟨2170, "DU/2024/1221"⟩, ⟨2170, "DU/2012/1529"⟩, ⟨2198, "DU/2003/789"⟩, ⟨2356, "DU/2001/508"⟩, ⟨2364, "DU/2001/508"⟩, ⟨2410, "DU/2013/403"⟩, ⟨2699, "DU/1964/93"⟩, ⟨2790, "DU/2005/1493"⟩, ⟨2803, "DU/1990/179"⟩, ⟨2803, "DU/2001/1353"⟩, ⟨2824, "DU/2005/1493"⟩, ⟨2839, "DU/1964/59"⟩, ⟨2840, "DU/1964/59"⟩, ⟨2841, "DU/1964/59"⟩, ⟨2872, "DU/2018/416"⟩, ⟨2918, "DU/2005/1493"⟩, ⟨2921, "DU/2011/887"⟩, ⟨2922, "DU/2011/887"⟩, ⟨2925, "DU/2011/887"⟩, ⟨2927, "DU/2011/887"⟩, ⟨2929, "DU/2011/887"⟩, ⟨2930, "DU/2011/887"⟩, ⟨2969, "DU/1964/59"⟩, ⟨2970, "DU/1964/59"⟩, ⟨2976, "DU/2011/887"⟩, ⟨2978, "DU/2011/887"⟩, ⟨2982, "DU/1964/59"⟩, ⟨3004, "DU/2011/887"⟩, ⟨3032, "DU/2018/416"⟩, ⟨3109, "DU/1964/93"⟩, ⟨3110, "DU/2014/1585"⟩, ⟨3151, "DU/1964/93"⟩, ⟨3160, "DU/1964/93"⟩, ⟨3167, "DU/1964/93"⟩, ⟨3236, "DU/2018/5"⟩, ⟨3237, "DU/2018/5"⟩, ⟨3415, "DU/2014/1585"⟩, ⟨3458, "DU/1991/91"⟩, ⟨3464, "DU/1964/93"⟩, ⟨3501, "DU/1974/141"⟩, ⟨3588, "DU/1997/769"⟩, ⟨3591, "DU/1997/769"⟩, ⟨3600, "DU/1997/769"⟩, ⟨3640, "DU/2013/403"⟩, ⟨3725, "DU/2005/1538"⟩, ⟨3768, "DU/1964/93"⟩, ⟨3772, "DU/1998/1118"⟩, ⟨3773, "DU/1998/1118"⟩, ⟨3773, "DU/1964/93"⟩, ⟨3774, "DU/1964/59"⟩, ⟨3791, "DU/1990/179"⟩, ⟨3792, "DU/1990/179"⟩, ⟨3795, "DU/2005/1493"⟩, ⟨3800, "DU/1990/179"⟩, ⟨3804, "DU/1974/141"⟩, ⟨3839, "DU/2005/565"⟩, ⟨3839, "DU/1966/151"⟩, ⟨3859, "DU/2005/1538"⟩, ⟨3956, "DU/2013/1289"⟩, ⟨3962, "DU/2013/1289"⟩, ⟨3966, "DU/1966/151"⟩, ⟨4014, "DU/1964/93"⟩, ⟨4018, "DU/2009/100"⟩, ⟨4204, "DU/1997/939"⟩, ⟨4204, "DU/2012/855"⟩, ⟨4347, "DU/2001/1381"⟩, ⟨4383, "DU/2021/36"⟩, ⟨4392, "DU/2009/1240"⟩, ⟨4396, "DU/2004/593"⟩, ⟨4398, "DU/2004/2135"⟩, ⟨4400, "DU/2003/1143"⟩, ⟨4401, "DU/2001/27"⟩, ⟨4402, "DU/2009/1240"⟩, ⟨4407, "DU/2025/620"⟩, ⟨4412, "DU/2016/1860"⟩, ⟨4412, "DU/2022/1"⟩, ⟨4412, "DU/2022/1692"⟩, ⟨4412, "DU/2022/1967"⟩, ⟨4412, "DU/2022/2127"⟩, ⟨4412, "DU/2022/2687"⟩, ⟨4412, "DU/2024/859"⟩, ⟨4412, "DU/2023/1429"⟩, ⟨4412, "DU/2024/858"⟩, ⟨4412, "DU/2025/1302"⟩, ⟨4413, "DU/2011/887"⟩, ⟨4414, "DU/2001/734"⟩, ⟨4414, "DU/1997/348"⟩, ⟨4415, "DU/2021/1666"⟩, ⟨4660, "DU/2011/887"⟩, ⟨4663, "DU/1998/1118"⟩, ⟨4669, "DU/1997/926"⟩, ⟨4670, "DU/2002/1679"⟩, ⟨4671, "DU/1997/926"⟩, ⟨4686, "DU/2012/1529"⟩, ⟨4692, "DU/2012/1529"⟩, ⟨4734, "DU/2004/871"⟩, ⟨4743, "DU/1966/151"⟩, ⟨4799, "DU/2000/1037"⟩, ⟨4801, "DU/2005/1538"⟩, ⟨4813, "DU/2005/1539"⟩, ⟨4813, "DU/2005/1538"⟩, ⟨4826, "DU/2005/1538"⟩, ⟨4831, "DU/2002/1679"⟩, ⟨4836, "DU/1997/769"⟩, ⟨4837, "DU/2018/398"⟩, ⟨4965, "DU/1997/741"⟩, ⟨5220, "DU/1997/926"⟩, ⟨5226, "DU/2013/1289"⟩, ⟨5230, "DU/2021/1177"⟩, ⟨5231, "DU/2021/1177"⟩, ⟨5232, "DU/2021/1177"⟩, ⟨5233, "DU/2021/1177"⟩, ⟨5440, "DU/1964/93"⟩, ⟨5517, "DU/2016/868"⟩, ⟨5756, "DU/1991/91"⟩, ⟨5774, "DU/1997/939"⟩, ⟨6121, "DU/2025/1661"⟩, ⟨6127, "DU/2025/1172"⟩, ⟨6170, "DU/2000/1037"⟩, ⟨6176, "DU/2026/26"⟩, ⟨6186, "DU/2015/1634"⟩, ⟨6208, "DU/1997/943"⟩, ⟨6209, "DU/2025/620"⟩, ⟨6210, "DU/2025/1302"⟩, ⟨6211, "DU/2021/1981"⟩, ⟨6213, "DU/2025/1518"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1964_296
