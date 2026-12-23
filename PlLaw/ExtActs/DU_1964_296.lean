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
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨17, "DU/2001/1070"⟩, ⟨46, "DU/2002/1204"⟩, ⟨69, "DU/1964/93"⟩, ⟨98, "DU/1964/93"⟩, ⟨99, "DU/1964/93"⟩, ⟨232, "DU/1964/93"⟩, ⟨360, "DU/2015/1255"⟩, ⟨361, "DU/1997/553"⟩, ⟨362, "DU/1964/93"⟩, ⟨364, "DU/1997/555"⟩, ⟨365, "DU/1964/93"⟩, ⟨366, "DU/1964/93"⟩, ⟨512, "DU/2012/1529"⟩, ⟨512, "DU/2018/771"⟩, ⟨547, "DU/1997/769"⟩, ⟨554, "DU/2012/1529"⟩, ⟨568, "DU/2012/1529"⟩, ⟨569, "DU/2012/1529"⟩, ⟨713, "DU/1964/93"⟩, ⟨724, "DU/2016/996"⟩, ⟨750, "DU/2003/535"⟩, ⟨1145, "DU/1964/93"⟩, ⟨1549, "DU/2018/5"⟩, ⟨1650, "DU/2007/589"⟩, ⟨1898, "DU/2000/1037"⟩, ⟨1946, "DU/1964/93"⟩, ⟨1969, "DU/2007/589"⟩, ⟨1970, "DU/2007/589"⟩, ⟨1974, "DU/2007/589"⟩, ⟨1975, "DU/2007/589"⟩, ⟨2013, "DU/2007/589"⟩, ⟨2014, "DU/2007/589"⟩, ⟨2042, "DU/1974/141"⟩, ⟨2044, "DU/1974/141"⟩, ⟨2064, "DU/2016/996"⟩, ⟨2066, "DU/2007/589"⟩, ⟨2068, "DU/2007/589"⟩, ⟨2073, "DU/2007/589"⟩, ⟨2079, "DU/2007/589"⟩, ⟨2081, "DU/2007/589"⟩, ⟨2091, "DU/2007/589"⟩, ⟨2100, "DU/1998/887"⟩, ⟨2115, "DU/1960/168"⟩, ⟨2144, "DU/2018/646"⟩, ⟨2147, "DU/2007/331"⟩, ⟨2148, "DU/2021/2262"⟩, ⟨2149, "DU/2007/331"⟩, ⟨2150, "DU/2007/331"⟩, ⟨2168, "DU/2007/331"⟩, ⟨2191, "DU/2007/331"⟩, ⟨2201, "DU/2007/331"⟩, ⟨2215, "DU/1997/348"⟩, ⟨2242, "DU/2024/1221"⟩, ⟨2242, "DU/2012/1529"⟩, ⟨2270, "DU/2003/789"⟩, ⟨2297, "DU/2001/747"⟩, ⟨2320, "DU/2026/1003"⟩, ⟨2326, "DU/2026/1003"⟩, ⟨2451, "DU/2001/508"⟩, ⟨2459, "DU/2001/508"⟩, ⟨2505, "DU/2013/403"⟩, ⟨2797, "DU/1964/93"⟩, ⟨2888, "DU/2005/1493"⟩, ⟨2901, "DU/1990/179"⟩, ⟨2901, "DU/2001/1353"⟩, ⟨2922, "DU/2005/1493"⟩, ⟨2937, "DU/1964/59"⟩, ⟨2938, "DU/1964/59"⟩, ⟨2939, "DU/1964/59"⟩, ⟨2970, "DU/2018/416"⟩, ⟨3016, "DU/2005/1493"⟩, ⟨3019, "DU/2011/887"⟩, ⟨3020, "DU/2011/887"⟩, ⟨3023, "DU/2011/887"⟩, ⟨3025, "DU/2011/887"⟩, ⟨3026, "DU/2011/887"⟩, ⟨3027, "DU/2011/887"⟩, ⟨3066, "DU/1964/59"⟩, ⟨3067, "DU/1964/59"⟩, ⟨3073, "DU/2011/887"⟩, ⟨3075, "DU/2011/887"⟩, ⟨3079, "DU/1964/59"⟩, ⟨3101, "DU/2011/887"⟩, ⟨3129, "DU/2018/416"⟩, ⟨3208, "DU/1964/93"⟩, ⟨3209, "DU/2014/1585"⟩, ⟨3250, "DU/1964/93"⟩, ⟨3259, "DU/1964/93"⟩, ⟨3266, "DU/1964/93"⟩, ⟨3335, "DU/2018/5"⟩, ⟨3336, "DU/2018/5"⟩, ⟨3513, "DU/2014/1585"⟩, ⟨3556, "DU/1991/91"⟩, ⟨3562, "DU/1964/93"⟩, ⟨3599, "DU/1974/141"⟩, ⟨3688, "DU/1997/769"⟩, ⟨3692, "DU/1997/769"⟩, ⟨3701, "DU/1997/769"⟩, ⟨3741, "DU/2013/403"⟩, ⟨3753, "DU/2013/403"⟩, ⟨3826, "DU/2005/1538"⟩, ⟨3869, "DU/1964/93"⟩, ⟨3872, "DU/1998/1118"⟩, ⟨3873, "DU/1998/1118"⟩, ⟨3873, "DU/1964/93"⟩, ⟨3874, "DU/1964/59"⟩, ⟨3893, "DU/1990/179"⟩, ⟨3894, "DU/1990/179"⟩, ⟨3897, "DU/2005/1493"⟩, ⟨3902, "DU/1990/179"⟩, ⟨3906, "DU/1974/141"⟩, ⟨3947, "DU/2005/565"⟩, ⟨3947, "DU/1966/151"⟩, ⟨3967, "DU/2005/1538"⟩, ⟨4063, "DU/2013/1289"⟩, ⟨4068, "DU/2013/1289"⟩, ⟨4072, "DU/1966/151"⟩, ⟨4120, "DU/1964/93"⟩, ⟨4124, "DU/2009/100"⟩, ⟨4315, "DU/1997/939"⟩, ⟨4315, "DU/2012/855"⟩, ⟨4458, "DU/2001/1381"⟩, ⟨4494, "DU/2021/36"⟩, ⟨4503, "DU/2009/1240"⟩, ⟨4507, "DU/2004/593"⟩, ⟨4509, "DU/2004/2135"⟩, ⟨4511, "DU/2003/1143"⟩, ⟨4512, "DU/2001/27"⟩, ⟨4513, "DU/2009/1240"⟩, ⟨4519, "DU/2025/620"⟩, ⟨4525, "DU/2016/1860"⟩, ⟨4525, "DU/2022/1"⟩, ⟨4525, "DU/2022/1692"⟩, ⟨4525, "DU/2022/1967"⟩, ⟨4525, "DU/2022/2127"⟩, ⟨4525, "DU/2022/2687"⟩, ⟨4525, "DU/2024/859"⟩, ⟨4525, "DU/2023/1429"⟩, ⟨4525, "DU/2024/858"⟩, ⟨4525, "DU/2025/1302"⟩, ⟨4526, "DU/2011/887"⟩, ⟨4527, "DU/2001/734"⟩, ⟨4527, "DU/1997/348"⟩, ⟨4528, "DU/2021/1666"⟩, ⟨4772, "DU/2011/887"⟩, ⟨4775, "DU/1998/1118"⟩, ⟨4781, "DU/1997/926"⟩, ⟨4782, "DU/2002/1679"⟩, ⟨4783, "DU/1997/926"⟩, ⟨4798, "DU/2012/1529"⟩, ⟨4804, "DU/2012/1529"⟩, ⟨4845, "DU/2004/871"⟩, ⟨4854, "DU/1966/151"⟩, ⟨4909, "DU/2000/1037"⟩, ⟨4911, "DU/2005/1538"⟩, ⟨4923, "DU/2005/1539"⟩, ⟨4923, "DU/2005/1538"⟩, ⟨4936, "DU/2005/1538"⟩, ⟨4941, "DU/2002/1679"⟩, ⟨5074, "DU/1997/741"⟩, ⟨5333, "DU/1997/926"⟩, ⟨5339, "DU/2013/1289"⟩, ⟨5343, "DU/2021/1177"⟩, ⟨5344, "DU/2021/1177"⟩, ⟨5345, "DU/2021/1177"⟩, ⟨5552, "DU/1964/93"⟩, ⟨5629, "DU/2016/868"⟩, ⟨5868, "DU/1991/91"⟩, ⟨5887, "DU/1997/939"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1964_296
