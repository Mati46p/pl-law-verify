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
  | "DU/2003/2275" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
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
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1871" => .obowiazujacy
  | "DU/2025/1168" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | "DU/2025/622" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2002/1679"⟩, ⟨12, "DU/2018/649"⟩, ⟨17, "DU/2022/24"⟩, ⟨18, "DU/1991/350"⟩, ⟨19, "DU/2018/2212"⟩, ⟨19, "DU/2018/649"⟩, ⟨59, "DU/1991/24"⟩, ⟨63, "DU/2011/1175"⟩, ⟨64, "DU/2004/535"⟩, ⟨118, "DU/1960/168"⟩, ⟨125, "DU/1997/769"⟩, ⟨137, "DU/2018/1629"⟩, ⟨146, "DU/1960/168"⟩, ⟨181, "DU/1960/168"⟩, ⟨182, "DU/1960/168"⟩, ⟨185, "DU/1960/168"⟩, ⟨186, "DU/1997/926"⟩, ⟨204, "DU/2015/1272"⟩, ⟨254, "DU/2006/1119"⟩, ⟨256, "DU/2001/1371"⟩, ⟨277, "DU/2006/1200"⟩, ⟨279, "DU/2007/331"⟩, ⟨280, "DU/2005/1485"⟩, ⟨281, "DU/1997/348"⟩, ⟨282, "DU/1991/335"⟩, ⟨284, "DU/1997/926"⟩, ⟨285, "DU/2006/1199"⟩, ⟨286, "DU/2020/424"⟩, ⟨287, "DU/2024/1221"⟩, ⟨287, "DU/1990/462"⟩, ⟨287, "DU/2007/589"⟩, ⟨295, "DU/1960/168"⟩, ⟨309, "DU/1964/93"⟩, ⟨315, "DU/2007/331"⟩, ⟨315, "DU/2024/1221"⟩, ⟨319, "DU/1964/93"⟩, ⟨324, "DU/2012/1529"⟩, ⟨324, "DU/2002/1204"⟩, ⟨334, "DU/2007/331"⟩, ⟨335, "DU/1997/348"⟩, ⟨340, "DU/2015/1712"⟩, ⟨341, "DU/2020/424"⟩, ⟨343, "DU/2013/455"⟩, ⟨343, "DU/1990/462"⟩, ⟨343, "DU/2007/589"⟩, ⟨357, "DU/2007/331"⟩, ⟨358, "DU/1997/348"⟩, ⟨364, "DU/2015/1712"⟩, ⟨378, "DU/2006/1200"⟩, ⟨413, "DU/2004/535"⟩, ⟨414, "DU/2006/1119"⟩, ⟨436, "DU/2002/1270"⟩, ⟨437, "DU/1960/168"⟩, ⟨445, "DU/2006/1119"⟩, ⟨446, "DU/1985/49"⟩, ⟨446, "DU/2006/1225"⟩, ⟨447, "DU/2022/974"⟩, ⟨449, "DU/2007/343"⟩, ⟨452, "DU/2020/424"⟩, ⟨453, "DU/2013/455"⟩, ⟨455, "DU/2001/43"⟩, ⟨456, "DU/2001/1371"⟩, ⟨457, "DU/2002/1112"⟩, ⟨458, "DU/2003/789"⟩, ⟨459, "DU/2020/424"⟩, ⟨460, "DU/2016/1947"⟩, ⟨461, "DU/2013/455"⟩, ⟨462, "DU/2001/25"⟩, ⟨463, "DU/1991/31"⟩, ⟨465, "DU/2004/287"⟩, ⟨466, "DU/1997/724"⟩, ⟨467, "DU/2001/1381"⟩, ⟨470, "DU/2004/625"⟩, ⟨471, "DU/2006/127"⟩, ⟨472, "DU/2006/1045"⟩, ⟨473, "DU/2015/266"⟩, ⟨482, "DU/2014/1146"⟩, ⟨485, "DU/2001/18"⟩, ⟨486, "DU/2016/1947"⟩, ⟨487, "DU/1991/335"⟩, ⟨523, "DU/2015/1240"⟩, ⟨524, "DU/1996/492"⟩, ⟨525, "DU/2003/873"⟩, ⟨542, "DU/2006/1658"⟩, ⟨543, "DU/2018/650"⟩, ⟨546, "DU/2025/1168"⟩, ⟨549, "DU/2025/622"⟩, ⟨552, "DU/2024/1871"⟩, ⟨553, "DU/2021/2105"⟩, ⟨555, "DU/2025/769"⟩, ⟨568, "DU/2024/1222"⟩, ⟨569, "DU/2025/621"⟩, ⟨590, "DU/2018/650"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨75, "DU/2003/2275"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_646
