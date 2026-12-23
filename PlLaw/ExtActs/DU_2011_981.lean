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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1997/348"⟩, ⟨67, "DU/1994/414"⟩, ⟨83, "DU/2015/1223"⟩, ⟨84, "DU/2002/1007"⟩, ⟨117, "DU/1964/93"⟩, ⟨151, "DU/1964/93"⟩, ⟨178, "DU/2018/646"⟩, ⟨221, "DU/2017/1566"⟩, ⟨256, "DU/2008/1227"⟩, ⟨324, "DU/2007/493"⟩, ⟨325, "DU/2007/493"⟩, ⟨342, "DU/2007/493"⟩, ⟨346, "DU/2007/493"⟩, ⟨361, "DU/2007/493"⟩, ⟨417, "DU/2015/1272"⟩, ⟨424, "DU/2002/1270"⟩, ⟨474, "DU/2008/1227"⟩, ⟨475, "DU/2008/1227"⟩, ⟨478, "DU/1960/168"⟩, ⟨510, "DU/2003/535"⟩, ⟨514, "DU/2000/1037"⟩, ⟨515, "DU/1964/93"⟩, ⟨533, "DU/2012/1529"⟩, ⟨535, "DU/1960/168"⟩, ⟨538, "DU/1960/168"⟩, ⟨559, "DU/2015/1272"⟩, ⟨837, "DU/2017/1566"⟩, ⟨927, "DU/2000/1158"⟩, ⟨983, "DU/1960/168"⟩, ⟨1065, "DU/1997/939"⟩, ⟨1092, "DU/1964/93"⟩, ⟨1234, "DU/2002/1007"⟩, ⟨1445, "DU/1974/141"⟩, ⟨1544, "DU/2021/234"⟩, ⟨1569, "DU/2008/1227"⟩, ⟨1571, "DU/2008/1227"⟩, ⟨1572, "DU/2008/1227"⟩, ⟨1732, "DU/2021/234"⟩, ⟨1816, "DU/2003/717"⟩, ⟨1846, "DU/1990/95"⟩, ⟨2028, "DU/2008/1227"⟩, ⟨2046, "DU/2008/1227"⟩, ⟨2049, "DU/1993/211"⟩, ⟨2050, "DU/2001/1198"⟩, ⟨2051, "DU/2008/1227"⟩, ⟨2053, "DU/2008/1227"⟩, ⟨2054, "DU/2008/1227"⟩, ⟨2105, "DU/2002/1360"⟩, ⟨2118, "DU/2002/1360"⟩, ⟨2174, "DU/2002/1007"⟩, ⟨2282, "DU/1995/243"⟩, ⟨2290, "DU/1995/243"⟩, ⟨2291, "DU/1995/243"⟩, ⟨2338, "DU/2001/18"⟩, ⟨2345, "DU/2013/21"⟩, ⟨2368, "DU/2013/21"⟩, ⟨2369, "DU/2008/865"⟩, ⟨2389, "DU/1997/348"⟩, ⟨2392, "DU/2015/1223"⟩, ⟨2435, "DU/2007/493"⟩, ⟨2437, "DU/2015/1223"⟩, ⟨2523, "DU/1995/78"⟩, ⟨2535, "DU/1983/173"⟩, ⟨2629, "DU/1997/926"⟩, ⟨2631, "DU/1960/168"⟩, ⟨2645, "DU/1964/93"⟩, ⟨2646, "DU/1964/93"⟩, ⟨2664, "DU/1964/296"⟩, ⟨2669, "DU/1964/296"⟩, ⟨2694, "DU/2018/646"⟩, ⟨2702, "DU/2007/493"⟩, ⟨2732, "DU/1960/168"⟩, ⟨2760, "DU/2021/234"⟩, ⟨2813, "DU/2018/646"⟩, ⟨2823, "DU/2010/618"⟩, ⟨2834, "DU/2007/493"⟩, ⟨2835, "DU/2015/1223"⟩, ⟨2903, "DU/1964/93"⟩, ⟨2908, "DU/1974/141"⟩, ⟨2909, "DU/1982/214"⟩, ⟨2912, "DU/1960/168"⟩, ⟨2915, "DU/2002/1360"⟩, ⟨2916, "DU/2016/542"⟩, ⟨2917, "DU/2020/1339"⟩, ⟨2937, "DU/1974/141"⟩, ⟨2938, "DU/1982/214"⟩, ⟨2940, "DU/2008/1505"⟩, ⟨2995, "DU/2012/1068"⟩, ⟨2996, "DU/1995/243"⟩, ⟨3031, "DU/1995/243"⟩, ⟨3032, "DU/1995/243"⟩, ⟨3144, "DU/2001/1148"⟩, ⟨3146, "DU/2001/1148"⟩, ⟨3174, "DU/2000/1037"⟩, ⟨3189, "DU/1990/95"⟩, ⟨3207, "DU/2001/1190"⟩, ⟨3228, "DU/1974/141"⟩, ⟨3230, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3181, "DU/1994/96"⟩, ⟨3233, "DU/1994/96"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_981
