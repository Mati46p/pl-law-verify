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
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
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
  | "DU/2007/589" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2014/1585" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2016/1860" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/416" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1666" => .obowiazujacy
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
  | "DU/2025/1302" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2026/1003" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨17, "DU/2001/1070"⟩, ⟨46, "DU/2002/1204"⟩, ⟨69, "DU/1964/93"⟩, ⟨98, "DU/1964/93"⟩, ⟨99, "DU/1964/93"⟩, ⟨232, "DU/1964/93"⟩, ⟨360, "DU/2015/1255"⟩, ⟨361, "DU/1997/553"⟩, ⟨362, "DU/1964/93"⟩, ⟨364, "DU/1997/555"⟩, ⟨365, "DU/1964/93"⟩, ⟨366, "DU/1964/93"⟩, ⟨512, "DU/2012/1529"⟩, ⟨512, "DU/2018/771"⟩, ⟨547, "DU/1997/769"⟩, ⟨554, "DU/2012/1529"⟩, ⟨568, "DU/2012/1529"⟩, ⟨569, "DU/2012/1529"⟩, ⟨713, "DU/1964/93"⟩, ⟨724, "DU/2016/996"⟩, ⟨750, "DU/2003/535"⟩, ⟨1145, "DU/1964/93"⟩, ⟨1549, "DU/2018/5"⟩, ⟨1650, "DU/2007/589"⟩, ⟨1898, "DU/2000/1037"⟩, ⟨1946, "DU/1964/93"⟩, ⟨1969, "DU/2007/589"⟩, ⟨1970, "DU/2007/589"⟩, ⟨1974, "DU/2007/589"⟩, ⟨1975, "DU/2007/589"⟩, ⟨2013, "DU/2007/589"⟩, ⟨2014, "DU/2007/589"⟩, ⟨2042, "DU/1974/141"⟩, ⟨2044, "DU/1974/141"⟩, ⟨2064, "DU/2016/996"⟩, ⟨2066, "DU/2007/589"⟩, ⟨2068, "DU/2007/589"⟩, ⟨2073, "DU/2007/589"⟩, ⟨2079, "DU/2007/589"⟩, ⟨2081, "DU/2007/589"⟩, ⟨2091, "DU/2007/589"⟩, ⟨2100, "DU/1998/887"⟩, ⟨2115, "DU/1960/168"⟩, ⟨2144, "DU/2018/646"⟩, ⟨2147, "DU/2007/331"⟩, ⟨2148, "DU/2021/2262"⟩, ⟨2149, "DU/2007/331"⟩, ⟨2150, "DU/2007/331"⟩, ⟨2168, "DU/2007/331"⟩, ⟨2191, "DU/2007/331"⟩, ⟨2201, "DU/2007/331"⟩, ⟨2215, "DU/1997/348"⟩, ⟨2242, "DU/2024/1221"⟩, ⟨2242, "DU/2012/1529"⟩, ⟨2270, "DU/2003/789"⟩, ⟨2297, "DU/2001/747"⟩, ⟨2320, "DU/2026/1003"⟩, ⟨2326, "DU/2026/1003"⟩, ⟨2451, "DU/2001/508"⟩, ⟨2459, "DU/2001/508"⟩, ⟨2505, "DU/2013/403"⟩, ⟨2797, "DU/1964/93"⟩, ⟨2888, "DU/2005/1493"⟩, ⟨2901, "DU/1990/179"⟩, ⟨2901, "DU/2001/1353"⟩, ⟨2922, "DU/2005/1493"⟩, ⟨2937, "DU/1964/59"⟩, ⟨2938, "DU/1964/59"⟩, ⟨2939, "DU/1964/59"⟩, ⟨2970, "DU/2018/416"⟩, ⟨3017, "DU/2005/1493"⟩, ⟨3020, "DU/2011/887"⟩, ⟨3021, "DU/2011/887"⟩, ⟨3024, "DU/2011/887"⟩, ⟨3026, "DU/2011/887"⟩, ⟨3027, "DU/2011/887"⟩, ⟨3028, "DU/2011/887"⟩, ⟨3067, "DU/1964/59"⟩, ⟨3068, "DU/1964/59"⟩, ⟨3074, "DU/2011/887"⟩, ⟨3076, "DU/2011/887"⟩, ⟨3080, "DU/1964/59"⟩, ⟨3102, "DU/2011/887"⟩, ⟨3130, "DU/2018/416"⟩, ⟨3209, "DU/1964/93"⟩, ⟨3210, "DU/2014/1585"⟩, ⟨3251, "DU/1964/93"⟩, ⟨3260, "DU/1964/93"⟩, ⟨3267, "DU/1964/93"⟩, ⟨3336, "DU/2018/5"⟩, ⟨3337, "DU/2018/5"⟩, ⟨3514, "DU/2014/1585"⟩, ⟨3557, "DU/1991/91"⟩, ⟨3563, "DU/1964/93"⟩, ⟨3600, "DU/1974/141"⟩, ⟨3689, "DU/1997/769"⟩, ⟨3693, "DU/1997/769"⟩, ⟨3702, "DU/1997/769"⟩, ⟨3742, "DU/2013/403"⟩, ⟨3754, "DU/2013/403"⟩, ⟨3827, "DU/2005/1538"⟩, ⟨3870, "DU/1964/93"⟩, ⟨3873, "DU/1998/1118"⟩, ⟨3874, "DU/1998/1118"⟩, ⟨3874, "DU/1964/93"⟩, ⟨3875, "DU/1964/59"⟩, ⟨3894, "DU/1990/179"⟩, ⟨3895, "DU/1990/179"⟩, ⟨3898, "DU/2005/1493"⟩, ⟨3903, "DU/1990/179"⟩, ⟨3907, "DU/1974/141"⟩, ⟨3948, "DU/2005/565"⟩, ⟨3948, "DU/1966/151"⟩, ⟨3968, "DU/2005/1538"⟩, ⟨4064, "DU/2013/1289"⟩, ⟨4069, "DU/2013/1289"⟩, ⟨4073, "DU/1966/151"⟩, ⟨4121, "DU/1964/93"⟩, ⟨4125, "DU/2009/100"⟩, ⟨4316, "DU/1997/939"⟩, ⟨4316, "DU/2012/855"⟩, ⟨4459, "DU/2001/1381"⟩, ⟨4495, "DU/2021/36"⟩, ⟨4504, "DU/2009/1240"⟩, ⟨4508, "DU/2004/593"⟩, ⟨4510, "DU/2004/2135"⟩, ⟨4512, "DU/2003/1143"⟩, ⟨4513, "DU/2001/27"⟩, ⟨4514, "DU/2009/1240"⟩, ⟨4520, "DU/2025/620"⟩, ⟨4526, "DU/2016/1860"⟩, ⟨4526, "DU/2022/1"⟩, ⟨4526, "DU/2022/1692"⟩, ⟨4526, "DU/2022/1967"⟩, ⟨4526, "DU/2022/2127"⟩, ⟨4526, "DU/2022/2687"⟩, ⟨4526, "DU/2024/859"⟩, ⟨4526, "DU/2023/1429"⟩, ⟨4526, "DU/2024/858"⟩, ⟨4526, "DU/2025/1302"⟩, ⟨4527, "DU/2011/887"⟩, ⟨4528, "DU/2001/734"⟩, ⟨4528, "DU/1997/348"⟩, ⟨4529, "DU/2021/1666"⟩, ⟨4774, "DU/2011/887"⟩, ⟨4777, "DU/1998/1118"⟩, ⟨4783, "DU/1997/926"⟩, ⟨4784, "DU/2002/1679"⟩, ⟨4785, "DU/1997/926"⟩, ⟨4800, "DU/2012/1529"⟩, ⟨4806, "DU/2012/1529"⟩, ⟨4847, "DU/2004/871"⟩, ⟨4856, "DU/1966/151"⟩, ⟨4911, "DU/2000/1037"⟩, ⟨4913, "DU/2005/1538"⟩, ⟨4925, "DU/2005/1539"⟩, ⟨4925, "DU/2005/1538"⟩, ⟨4938, "DU/2005/1538"⟩, ⟨4943, "DU/2002/1679"⟩, ⟨4948, "DU/1997/769"⟩, ⟨5076, "DU/1997/741"⟩, ⟨5335, "DU/1997/926"⟩, ⟨5341, "DU/2013/1289"⟩, ⟨5345, "DU/2021/1177"⟩, ⟨5346, "DU/2021/1177"⟩, ⟨5347, "DU/2021/1177"⟩, ⟨5554, "DU/1964/93"⟩, ⟨5631, "DU/2016/868"⟩, ⟨5870, "DU/1991/91"⟩, ⟨5889, "DU/1997/939"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1964_296
