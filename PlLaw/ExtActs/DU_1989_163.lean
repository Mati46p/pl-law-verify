import PlLaw.Ext

/-! DU/1989/163: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_163
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1963/169" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/229" => .uchylony
  | "DU/1974/230" => .uchylony
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/80" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/1612" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/141" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/489" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨32, "DU/1994/388"⟩, ⟨69, "DU/1991/131"⟩, ⟨72, "DU/2010/489"⟩, ⟨73, "DU/2010/489"⟩, ⟨86, "DU/2010/489"⟩, ⟨101, "DU/1983/173"⟩, ⟨124, "DU/1960/168"⟩, ⟨162, "DU/1964/93"⟩, ⟨190, "DU/1960/168"⟩, ⟨219, "DU/2003/1612"⟩, ⟨237, "DU/1960/168"⟩, ⟨279, "DU/2011/1092"⟩, ⟨280, "DU/2011/1092"⟩, ⟨281, "DU/2018/646"⟩, ⟨310, "DU/2010/1228"⟩, ⟨358, "DU/1960/168"⟩, ⟨373, "DU/2005/565"⟩, ⟨401, "DU/1960/168"⟩, ⟨406, "DU/2005/565"⟩, ⟨476, "DU/1963/169"⟩, ⟨490, "DU/1994/414"⟩, ⟨492, "DU/1966/151"⟩, ⟨493, "DU/1966/151"⟩, ⟨495, "DU/2004/593"⟩, ⟨496, "DU/2011/1385"⟩, ⟨496, "DU/2004/593"⟩, ⟨529, "DU/1994/414"⟩, ⟨556, "DU/1994/414"⟩, ⟨566, "DU/2010/489"⟩, ⟨572, "DU/2010/675"⟩, ⟨573, "DU/1997/348"⟩, ⟨580, "DU/2002/1204"⟩, ⟨594, "DU/1964/296"⟩, ⟨598, "DU/2005/565"⟩, ⟨599, "DU/2010/489"⟩, ⟨656, "DU/2010/675"⟩, ⟨668, "DU/2002/1204"⟩, ⟨671, "DU/1960/168"⟩, ⟨802, "DU/2017/59"⟩, ⟨803, "DU/2018/1668"⟩, ⟨804, "DU/2003/873"⟩, ⟨806, "DU/2018/1668"⟩, ⟨807, "DU/2003/873"⟩, ⟨808, "DU/2002/676"⟩, ⟨810, "DU/1982/80"⟩, ⟨812, "DU/2010/489"⟩, ⟨813, "DU/2005/565"⟩, ⟨835, "DU/2017/1529"⟩, ⟨883, "DU/2021/1641"⟩, ⟨885, "DU/2009/1240"⟩, ⟨1008, "DU/1998/1118"⟩, ⟨1035, "DU/2016/65"⟩, ⟨1067, "DU/1997/553"⟩, ⟨1114, "DU/1964/296"⟩, ⟨1133, "DU/1997/555"⟩, ⟨1142, "DU/2003/1612"⟩, ⟨1152, "DU/2005/141"⟩, ⟨1194, "DU/1989/92"⟩, ⟨1209, "DU/2003/1568"⟩, ⟨1212, "DU/1982/214"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1210, "DU/1974/229"⟩, ⟨1211, "DU/1974/230"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_163
