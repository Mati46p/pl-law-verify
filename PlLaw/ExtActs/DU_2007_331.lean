import PlLaw.Ext

/-! DU/2007/331: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_331
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2010/44" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2017/1132" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2018/646"⟩, ⟨14, "DU/2018/646"⟩, ⟨16, "DU/2018/646"⟩, ⟨45, "DU/1964/93"⟩, ⟨47, "DU/2010/44"⟩, ⟨52, "DU/1994/591"⟩, ⟨53, "DU/1993/211"⟩, ⟨183, "DU/2001/1198"⟩, ⟨204, "DU/1964/93"⟩, ⟨270, "DU/2006/1592"⟩, ⟨295, "DU/1964/93"⟩, ⟨304, "DU/1997/679"⟩, ⟨327, "DU/2016/1823"⟩, ⟨332, "DU/2019/2019"⟩, ⟨332, "DU/2016/1920"⟩, ⟨375, "DU/2010/44"⟩, ⟨401, "DU/2008/1458"⟩, ⟨411, "DU/2001/1148"⟩, ⟨413, "DU/1964/296"⟩, ⟨442, "DU/2010/44"⟩, ⟨449, "DU/2015/1348"⟩, ⟨450, "DU/2015/1513"⟩, ⟨472, "DU/2010/44"⟩, ⟨488, "DU/2010/44"⟩, ⟨504, "DU/2010/44"⟩, ⟨505, "DU/2003/873"⟩, ⟨515, "DU/2003/535"⟩, ⟨529, "DU/2003/535"⟩, ⟨549, "DU/1960/168"⟩, ⟨558, "DU/2010/44"⟩, ⟨567, "DU/2010/44"⟩, ⟨585, "DU/1960/168"⟩, ⟨638, "DU/2018/1668"⟩, ⟨645, "DU/1964/296"⟩, ⟨683, "DU/2001/1198"⟩, ⟨703, "DU/2017/1132"⟩, ⟨705, "DU/2006/1119"⟩, ⟨730, "DU/2018/1668"⟩, ⟨744, "DU/1960/168"⟩, ⟨746, "DU/1960/168"⟩, ⟨747, "DU/1964/296"⟩, ⟨758, "DU/1960/168"⟩, ⟨781, "DU/1960/168"⟩, ⟨803, "DU/2017/1132"⟩, ⟨817, "DU/1997/555"⟩, ⟨819, "DU/1960/168"⟩, ⟨876, "DU/2000/1037"⟩, ⟨889, "DU/2010/44"⟩, ⟨899, "DU/1960/168"⟩, ⟨908, "DU/2010/44"⟩, ⟨910, "DU/1960/168"⟩, ⟨917, "DU/1960/168"⟩, ⟨938, "DU/1964/93"⟩, ⟨969, "DU/2002/1069"⟩, ⟨1035, "DU/2018/646"⟩, ⟨1036, "DU/1997/555"⟩, ⟨1078, "DU/2018/646"⟩, ⟨1079, "DU/1997/555"⟩, ⟨1102, "DU/1964/93"⟩, ⟨1139, "DU/2006/1119"⟩, ⟨1144, "DU/1964/93"⟩, ⟨1228, "DU/2006/1119"⟩, ⟨1237, "DU/1997/926"⟩, ⟨1337, "DU/1997/553"⟩, ⟨1338, "DU/1997/553"⟩, ⟨1339, "DU/1997/555"⟩, ⟨1354, "DU/1960/168"⟩, ⟨1355, "DU/1960/168"⟩, ⟨1444, "DU/1966/151"⟩, ⟨1451, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1467, "DU/2000/1319"⟩, ⟨1469, "DU/2000/1319"⟩, ⟨1470, "DU/2000/1319"⟩, ⟨1471, "DU/2000/1319"⟩, ⟨1473, "DU/2000/1319"⟩, ⟨1483, "DU/2000/1319"⟩, ⟨1484, "DU/2000/1319"⟩, ⟨1485, "DU/2000/1319"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_331
