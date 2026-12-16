import PlLaw.Ext

/-! DU/2011/981: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_981
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/243" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/865" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1068" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/1339" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2025/1668" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2025/1023"⟩, ⟨17, "DU/1997/348"⟩, ⟨73, "DU/1994/414"⟩, ⟨89, "DU/2015/1223"⟩, ⟨90, "DU/2002/1007"⟩, ⟨123, "DU/1964/93"⟩, ⟨158, "DU/1964/93"⟩, ⟨187, "DU/2018/646"⟩, ⟨233, "DU/2017/1566"⟩, ⟨269, "DU/2008/1227"⟩, ⟨337, "DU/2007/493"⟩, ⟨338, "DU/2007/493"⟩, ⟨356, "DU/2007/493"⟩, ⟨360, "DU/2007/493"⟩, ⟨375, "DU/2007/493"⟩, ⟨434, "DU/2015/1272"⟩, ⟨441, "DU/2002/1270"⟩, ⟨491, "DU/2008/1227"⟩, ⟨492, "DU/2008/1227"⟩, ⟨495, "DU/1960/168"⟩, ⟨527, "DU/2003/535"⟩, ⟨531, "DU/2000/1037"⟩, ⟨532, "DU/1964/93"⟩, ⟨551, "DU/2012/1529"⟩, ⟨553, "DU/1960/168"⟩, ⟨556, "DU/1960/168"⟩, ⟨578, "DU/2015/1272"⟩, ⟨859, "DU/2017/1566"⟩, ⟨951, "DU/2000/1158"⟩, ⟨1007, "DU/1960/168"⟩, ⟨1089, "DU/1997/939"⟩, ⟨1116, "DU/1964/93"⟩, ⟨1259, "DU/2002/1007"⟩, ⟨1479, "DU/1974/141"⟩, ⟨1579, "DU/2021/234"⟩, ⟨1604, "DU/2008/1227"⟩, ⟨1606, "DU/2008/1227"⟩, ⟨1607, "DU/2008/1227"⟩, ⟨1769, "DU/2021/234"⟩, ⟨1854, "DU/2003/717"⟩, ⟨1884, "DU/1990/95"⟩, ⟨2070, "DU/2008/1227"⟩, ⟨2091, "DU/1993/211"⟩, ⟨2092, "DU/2001/1198"⟩, ⟨2093, "DU/2008/1227"⟩, ⟨2096, "DU/2008/1227"⟩, ⟨2148, "DU/2002/1360"⟩, ⟨2161, "DU/2002/1360"⟩, ⟨2217, "DU/2002/1007"⟩, ⟨2327, "DU/1995/243"⟩, ⟨2335, "DU/1995/243"⟩, ⟨2384, "DU/2001/18"⟩, ⟨2390, "DU/2013/21"⟩, ⟨2413, "DU/2013/21"⟩, ⟨2414, "DU/2008/865"⟩, ⟨2434, "DU/1997/348"⟩, ⟨2437, "DU/2015/1223"⟩, ⟨2483, "DU/2015/1223"⟩, ⟨2570, "DU/1995/78"⟩, ⟨2583, "DU/1983/173"⟩, ⟨2674, "DU/1997/926"⟩, ⟨2676, "DU/1960/168"⟩, ⟨2690, "DU/1964/93"⟩, ⟨2691, "DU/1964/93"⟩, ⟨2709, "DU/1964/296"⟩, ⟨2714, "DU/1964/296"⟩, ⟨2739, "DU/2018/646"⟩, ⟨2747, "DU/2007/493"⟩, ⟨2777, "DU/1960/168"⟩, ⟨2806, "DU/2021/234"⟩, ⟨2859, "DU/2018/646"⟩, ⟨2869, "DU/2010/618"⟩, ⟨2880, "DU/2007/493"⟩, ⟨2881, "DU/2015/1223"⟩, ⟨2948, "DU/1964/93"⟩, ⟨2953, "DU/1974/141"⟩, ⟨2954, "DU/1982/214"⟩, ⟨2957, "DU/1960/168"⟩, ⟨2960, "DU/2002/1360"⟩, ⟨2961, "DU/2016/542"⟩, ⟨2962, "DU/2020/1339"⟩, ⟨2982, "DU/1974/141"⟩, ⟨2983, "DU/1982/214"⟩, ⟨2985, "DU/2008/1505"⟩, ⟨3040, "DU/2012/1068"⟩, ⟨3041, "DU/1995/243"⟩, ⟨3077, "DU/1995/243"⟩, ⟨3189, "DU/2001/1148"⟩, ⟨3191, "DU/2001/1148"⟩, ⟨3208, "DU/2000/1037"⟩, ⟨3223, "DU/1990/95"⟩, ⟨3241, "DU/2001/1190"⟩, ⟨3262, "DU/1974/141"⟩, ⟨3264, "DU/1974/141"⟩, ⟨3268, "DU/2011/981"⟩, ⟨3277, "DU/2025/769"⟩, ⟨3278, "DU/2025/1668"⟩, ⟨3280, "DU/2025/1023"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3215, "DU/1994/96"⟩, ⟨3267, "DU/1994/96"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_981
