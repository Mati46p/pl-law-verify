import PlLaw.Ext

/-! DU/2018/1000: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1000
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/922" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1270" => .uchylony
  | "DU/2018/1302" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1600" => .uchylony
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1914" => .obowiazujacy
  | "DU/2018/2096" => .uchylony
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2387" => .uchylony
  | "DU/2018/2399" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1040" => .uchylony
  | "DU/2019/1043" => .obowiazujacy
  | "DU/2019/1091" => .obowiazujacy
  | "DU/2019/1120" => .uchylony
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1145" => .uchylony
  | "DU/2019/1238" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1460" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1469" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1556" => .obowiazujacy
  | "DU/2019/1590" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2019/544" => .uchylony
  | "DU/2019/576" => .uchylony
  | "DU/2019/577" => .obowiazujacy
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/700" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/821" => .uchylony
  | "DU/2019/848" => .obowiazujacy
  | "DU/2019/869" => .uchylony
  | "DU/2019/900" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2018/1000"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2018/1669"⟩, ⟨2, "DU/2019/730"⟩, ⟨4, "DU/2018/1000"⟩, ⟨5, "DU/2018/1669"⟩, ⟨6, "DU/2019/730"⟩, ⟨21, "DU/2018/1914"⟩, ⟨21, "DU/1984/24"⟩, ⟨39, "DU/2019/60"⟩, ⟨39, "DU/2019/730"⟩, ⟨39, "DU/2019/1133"⟩, ⟨39, "DU/1960/168"⟩, ⟨53, "DU/2019/1622"⟩, ⟨53, "DU/2009/1240"⟩, ⟨54, "DU/2018/2245"⟩, ⟨54, "DU/2018/2399"⟩, ⟨54, "DU/2019/53"⟩, ⟨54, "DU/2019/125"⟩, ⟨54, "DU/2019/1091"⟩, ⟨54, "DU/2002/676"⟩, ⟨59, "DU/1960/168"⟩, ⟨61, "DU/1960/168"⟩, ⟨89, "DU/2016/542"⟩, ⟨161, "DU/1998/1118"⟩, ⟨170, "DU/1960/168"⟩, ⟨239, "DU/2019/1238"⟩, ⟨239, "DU/2019/1123"⟩, ⟨239, "DU/2019/1556"⟩, ⟨239, "DU/1971/114"⟩, ⟨239, "DU/2001/1148"⟩, ⟨307, "DU/2018/1668"⟩, ⟨330, "DU/1998/1118"⟩, ⟨332, "DU/2019/1043"⟩, ⟨332, "DU/2019/1495"⟩, ⟨332, "DU/1974/141"⟩, ⟨360, "DU/1960/168"⟩, ⟨361, "DU/1960/168"⟩, ⟨368, "DU/1960/168"⟩, ⟨369, "DU/1960/168"⟩, ⟨377, "DU/1960/168"⟩, ⟨378, "DU/1960/168"⟩, ⟨381, "DU/1960/168"⟩, ⟨383, "DU/1960/168"⟩, ⟨394, "DU/2002/1270"⟩, ⟨459, "DU/2019/1495"⟩, ⟨459, "DU/1964/93"⟩, ⟨460, "DU/1997/553"⟩, ⟨470, "DU/2019/730"⟩, ⟨470, "DU/2019/848"⟩, ⟨470, "DU/2019/1590"⟩, ⟨470, "DU/2005/565"⟩, ⟨478, "DU/2019/577"⟩, ⟨478, "DU/2019/1490"⟩, ⟨478, "DU/2019/1590"⟩, ⟨478, "DU/2011/1039"⟩, ⟨482, "DU/1960/168"⟩, ⟨510, "DU/1964/93"⟩, ⟨516, "DU/2002/1270"⟩, ⟨517, "DU/2002/1270"⟩, ⟨521, "DU/2019/1469"⟩, ⟨521, "DU/2019/1495"⟩, ⟨521, "DU/1964/296"⟩, ⟨523, "DU/1964/296"⟩, ⟨534, "DU/2009/1240"⟩, ⟨537, "DU/2009/1240"⟩, ⟨545, "DU/1997/926"⟩, ⟨554, "DU/1960/168"⟩, ⟨575, "DU/2019/60"⟩, ⟨575, "DU/2019/730"⟩, ⟨575, "DU/2019/1133"⟩, ⟨575, "DU/1960/168"⟩, ⟨591, "DU/2019/1043"⟩, ⟨591, "DU/2019/1495"⟩, ⟨591, "DU/1974/141"⟩, ⟨616, "DU/2018/138"⟩, ⟨616, "DU/2018/723"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨39, "DU/2018/2096"⟩, ⟨53, "DU/2019/869"⟩, ⟨54, "DU/2018/2387"⟩, ⟨89, "DU/2019/544"⟩, ⟨161, "DU/2018/1270"⟩, ⟨239, "DU/2019/821"⟩, ⟨239, "DU/2019/1120"⟩, ⟨332, "DU/2019/1040"⟩, ⟨394, "DU/2018/1302"⟩, ⟨459, "DU/2019/1145"⟩, ⟨460, "DU/2018/1600"⟩, ⟨470, "DU/2019/700"⟩, ⟨478, "DU/2019/576"⟩, ⟨521, "DU/2019/1460"⟩, ⟨545, "DU/2019/900"⟩, ⟨575, "DU/2018/2096"⟩, ⟨591, "DU/2019/1040"⟩, ⟨616, "DU/2016/922"⟩, ⟨616, "DU/1997/883"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1000
