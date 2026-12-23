import PlLaw.Ext

/-! DU/1991/131: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_131
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1933/311" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1977/162" => .uchylony
  | "DU/1977/164" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/812" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/489" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2022/1250" => .obowiazujacy
  | "DU/2024/731" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/2017/1566"⟩, ⟨28, "DU/2017/1566"⟩, ⟨106, "DU/2021/234"⟩, ⟨115, "DU/2021/234"⟩, ⟨144, "DU/2021/234"⟩, ⟨145, "DU/2021/234"⟩, ⟨150, "DU/2021/234"⟩, ⟨165, "DU/2011/981"⟩, ⟨174, "DU/2011/981"⟩, ⟨176, "DU/2021/234"⟩, ⟨185, "DU/2021/234"⟩, ⟨189, "DU/2021/234"⟩, ⟨192, "DU/2021/234"⟩, ⟨195, "DU/2021/234"⟩, ⟨200, "DU/2021/234"⟩, ⟨206, "DU/2021/234"⟩, ⟨218, "DU/2004/880"⟩, ⟨219, "DU/2021/234"⟩, ⟨221, "DU/1993/211"⟩, ⟨225, "DU/2002/1204"⟩, ⟨225, "DU/2005/565"⟩, ⟨225, "DU/2020/2320"⟩, ⟨231, "DU/2021/234"⟩, ⟨234, "DU/2021/234"⟩, ⟨246, "DU/2000/1037"⟩, ⟨247, "DU/2015/978"⟩, ⟨248, "DU/2003/535"⟩, ⟨249, "DU/1964/93"⟩, ⟨265, "DU/2021/234"⟩, ⟨274, "DU/1960/168"⟩, ⟨285, "DU/1993/211"⟩, ⟨323, "DU/1989/163"⟩, ⟨330, "DU/2021/234"⟩, ⟨346, "DU/2021/234"⟩, ⟨374, "DU/2003/1568"⟩, ⟨375, "DU/2001/812"⟩, ⟨385, "DU/2019/1214"⟩, ⟨386, "DU/2001/812"⟩, ⟨433, "DU/1933/311"⟩, ⟨433, "DU/2003/1568"⟩, ⟨458, "DU/2004/880"⟩, ⟨461, "DU/2005/565"⟩, ⟨466, "DU/1960/168"⟩, ⟨467, "DU/1960/168"⟩, ⟨521, "DU/2008/1227"⟩, ⟨531, "DU/2008/1227"⟩, ⟨532, "DU/2017/1566"⟩, ⟨535, "DU/2004/880"⟩, ⟨538, "DU/2004/880"⟩, ⟨547, "DU/2008/1227"⟩, ⟨549, "DU/2008/1227"⟩, ⟨554, "DU/2008/1227"⟩, ⟨612, "DU/2010/489"⟩, ⟨634, "DU/2010/1228"⟩, ⟨637, "DU/2002/1204"⟩, ⟨698, "DU/2022/1250"⟩, ⟨700, "DU/2011/1368"⟩, ⟨704, "DU/1997/44"⟩, ⟨708, "DU/2016/542"⟩, ⟨710, "DU/2017/1566"⟩, ⟨711, "DU/2017/1566"⟩, ⟨715, "DU/2004/880"⟩, ⟨718, "DU/2008/1227"⟩, ⟨719, "DU/2021/1718"⟩, ⟨720, "DU/2003/1568"⟩, ⟨721, "DU/2011/981"⟩, ⟨722, "DU/2018/317"⟩, ⟨725, "DU/2024/731"⟩, ⟨743, "DU/1960/168"⟩, ⟨749, "DU/1997/44"⟩, ⟨751, "DU/1960/168"⟩, ⟨753, "DU/2019/125"⟩, ⟨774, "DU/2015/222"⟩, ⟨968, "DU/2001/1545"⟩, ⟨968, "DU/2011/1368"⟩, ⟨969, "DU/2001/1545"⟩, ⟨972, "DU/2001/1148"⟩, ⟨983, "DU/2021/234"⟩, ⟨985, "DU/2021/234"⟩, ⟨986, "DU/2021/234"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨998, "DU/1977/162"⟩, ⟨999, "DU/1977/164"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_131
