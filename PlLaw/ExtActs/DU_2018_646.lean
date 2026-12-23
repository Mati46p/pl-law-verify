import PlLaw.Ext

/-! DU/2018/646: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_646
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/1712" => .obowiazujacy
  | "DU/2015/266" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/2212" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2020/424" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2025/1795" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2002/1679"⟩, ⟨14, "DU/2018/649"⟩, ⟨19, "DU/2022/24"⟩, ⟨20, "DU/1991/350"⟩, ⟨21, "DU/2018/2212"⟩, ⟨22, "DU/2018/649"⟩, ⟨64, "DU/1991/24"⟩, ⟨69, "DU/2011/1175"⟩, ⟨70, "DU/2004/535"⟩, ⟨123, "DU/1960/168"⟩, ⟨130, "DU/1997/769"⟩, ⟨142, "DU/2018/1629"⟩, ⟨149, "DU/1960/168"⟩, ⟨185, "DU/1960/168"⟩, ⟨186, "DU/1960/168"⟩, ⟨189, "DU/1960/168"⟩, ⟨190, "DU/1997/926"⟩, ⟨208, "DU/2015/1272"⟩, ⟨259, "DU/2006/1119"⟩, ⟨265, "DU/2001/1371"⟩, ⟨288, "DU/2006/1200"⟩, ⟨290, "DU/2007/331"⟩, ⟨291, "DU/2005/1485"⟩, ⟨292, "DU/1997/348"⟩, ⟨293, "DU/1991/335"⟩, ⟨295, "DU/1997/926"⟩, ⟨296, "DU/2006/1199"⟩, ⟨297, "DU/2020/424"⟩, ⟨299, "DU/2024/1221"⟩, ⟨300, "DU/1990/462"⟩, ⟨301, "DU/2007/589"⟩, ⟨310, "DU/1960/168"⟩, ⟨324, "DU/1964/93"⟩, ⟨330, "DU/2007/331"⟩, ⟨331, "DU/2024/1221"⟩, ⟨335, "DU/1964/93"⟩, ⟨340, "DU/2012/1529"⟩, ⟨340, "DU/2002/1204"⟩, ⟨350, "DU/2007/331"⟩, ⟨351, "DU/1997/348"⟩, ⟨356, "DU/2015/1712"⟩, ⟨357, "DU/2020/424"⟩, ⟨359, "DU/2013/455"⟩, ⟨360, "DU/1990/462"⟩, ⟨361, "DU/2007/589"⟩, ⟨376, "DU/2007/331"⟩, ⟨377, "DU/1997/348"⟩, ⟨383, "DU/2015/1712"⟩, ⟨398, "DU/2006/1200"⟩, ⟨433, "DU/2004/535"⟩, ⟨434, "DU/2006/1119"⟩, ⟨457, "DU/2002/1270"⟩, ⟨458, "DU/1960/168"⟩, ⟨466, "DU/2006/1119"⟩, ⟨467, "DU/1985/49"⟩, ⟨467, "DU/2006/1225"⟩, ⟨468, "DU/2022/974"⟩, ⟨469, "DU/2004/2135"⟩, ⟨470, "DU/2007/343"⟩, ⟨473, "DU/2020/424"⟩, ⟨474, "DU/2013/455"⟩, ⟨476, "DU/2001/43"⟩, ⟨477, "DU/2001/1371"⟩, ⟨478, "DU/2002/1112"⟩, ⟨479, "DU/2003/789"⟩, ⟨480, "DU/2020/424"⟩, ⟨481, "DU/2016/1947"⟩, ⟨482, "DU/2013/455"⟩, ⟨483, "DU/2001/25"⟩, ⟨484, "DU/1991/31"⟩, ⟨486, "DU/2004/287"⟩, ⟨487, "DU/1997/724"⟩, ⟨488, "DU/2001/1381"⟩, ⟨491, "DU/2025/1795"⟩, ⟨492, "DU/2006/127"⟩, ⟨493, "DU/2006/1045"⟩, ⟨494, "DU/2015/266"⟩, ⟨503, "DU/2014/1146"⟩, ⟨506, "DU/2001/18"⟩, ⟨507, "DU/2016/1947"⟩, ⟨508, "DU/1991/335"⟩, ⟨547, "DU/2015/1240"⟩, ⟨548, "DU/1996/492"⟩, ⟨549, "DU/2003/873"⟩, ⟨565, "DU/2006/1658"⟩, ⟨566, "DU/2018/650"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_646
